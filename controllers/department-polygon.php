<?php
// Direct department polygon editor. G geometry + DA effective assignment save atomically.
permit('work_areas.write');
$form=$r;
if($id!==''){$geometry=q('SELECT area_name,polygon_coordinates FROM geofence_areas WHERE area_id=?',[$r['area_id']])->fetch();$form=array_merge($r,$geometry?:[]);}
$form+=['area_name'=>'','department_id'=>'','polygon_coordinates'=>'[]','is_primary'=>'1','effective_date'=>date('Y-m-d'),'end_date'=>'','status'=>'active'];
if($_SERVER['REQUEST_METHOD']==='POST'){
 check_csrf();
 $form=$_POST+['area_name'=>''];
 $fields=['department_id','polygon_coordinates','is_primary','effective_date','end_date','status'];
 if($id!==''){
  $form['area_name']=$geometry['area_name'];
 }else{
  $fields[]='area_name';
 }
 try{
  $values=[];
  foreach($fields as $field){if(!is_string($form[$field]??null))throw new InvalidArgumentException('ข้อมูลไม่ถูกต้อง');$values[$field]=trim($form[$field]);}
  if($id===''&&($values['area_name']===''||mb_strlen($values['area_name'])>100))throw new InvalidArgumentException('กรุณาระบุชื่อพื้นที่ไม่เกิน 100 ตัวอักษร');
  if(!in_array($values['status'],['active','inactive'],true)||!in_array($values['is_primary'],['0','1'],true))throw new InvalidArgumentException('สถานะหรือประเภทพื้นที่ไม่ถูกต้อง');
  foreach(['effective_date','end_date'] as $field){if($field==='end_date'&&$values[$field]===''){$values[$field]=null;continue;}$date=DateTimeImmutable::createFromFormat('!Y-m-d',$values[$field]);if(!$date||$date->format('Y-m-d')!==$values[$field])throw new InvalidArgumentException('วันที่ไม่ถูกต้อง');}
  $polygon=json_decode($values['polygon_coordinates'],true);
  if(!is_array($polygon)||!array_is_list($polygon)||!polygon_valid($polygon))throw new InvalidArgumentException('กรุณาวาด Polygon 3–200 จุดที่ไม่ตัดกันและมีพื้นที่');
  $polygon=array_map(fn($p)=>['lat'=>(float)$p['lat'],'lng'=>(float)$p['lng']],$polygon);
  db()->beginTransaction();
  q('SELECT department_id FROM departments WHERE department_id=? FOR UPDATE',[$values['department_id']]);
  $old=$id!==''?record('work_areas',$id,true):null;
  if($old&&$old['department_id']!==$values['department_id'])throw new InvalidArgumentException('ไม่สามารถย้ายพื้นที่ไปแผนกอื่น กรุณาสร้างพื้นที่ใหม่');
  if($old){
   $currentArea=q('SELECT area_name FROM geofence_areas WHERE area_id=? FOR UPDATE',[$old['area_id']])->fetch();
   if(!$currentArea)throw new InvalidArgumentException('ไม่พบพื้นที่ปฏิบัติงาน');
   $values['area_name']=$form['area_name']=$currentArea['area_name'];
  }
  // Create a separate G version per save: old attendance geometry and shared areas stay unchanged.
  $areaId=web_id('G');
  q('INSERT INTO geofence_areas(area_id,area_name,polygon_coordinates,center_latitude,center_longitude,status,created_date) VALUES(?,?,?,?,?,?,?)',[$areaId,$values['area_name'],json_encode($polygon),array_sum(array_column($polygon,'lat'))/count($polygon),array_sum(array_column($polygon,'lng'))/count($polygon),$values['status'],date('Y-m-d H:i:s')]);
  $assignment=['department_id'=>$values['department_id'],'area_id'=>$areaId,'is_primary'=>$values['is_primary'],'effective_date'=>$values['effective_date'],'end_date'=>$values['end_date'],'status'=>$values['status']];
  validate_department_area(db(),$assignment,$id);
  if($old){q('UPDATE department_work_areas SET area_id=?,is_primary=?,effective_date=?,end_date=?,status=? WHERE department_area_id=?',[$areaId,$assignment['is_primary'],$assignment['effective_date'],$assignment['end_date'],$assignment['status'],$id]);}
  else{$id=web_id('DA');q('INSERT INTO department_work_areas(department_area_id,department_id,area_id,is_primary,effective_date,end_date,status) VALUES(?,?,?,?,?,?,?)',[$id,...array_values($assignment)]);}
  if($old&&$old['area_id']!==campus_area_id()&&!q('SELECT department_area_id FROM department_work_areas WHERE area_id=? LIMIT 1',[$old['area_id']])->fetch()){q("UPDATE geofence_areas SET status='inactive' WHERE area_id=?",[$old['area_id']]);audit('update','geofences',$old['area_id'],['status']);}
  audit($old?'update':'create','geofences',$areaId,['area_name','polygon_coordinates','status']);audit($old?'update':'create','work_areas',$id,array_keys($assignment));db()->commit();flash('บันทึกพื้นที่แผนกและ Polygon สำเร็จ');redirect('work_areas/?id='.rawurlencode($id));
 }catch(InvalidArgumentException $ex){if(db()->inTransaction())db()->rollBack();$error=$ex->getMessage();http_response_code(422);}
 catch(PDOException $ex){if(db()->inTransaction())db()->rollBack();if($ex->getCode()!=='23000')throw $ex;$error='ข้อมูลอ้างอิงไม่ถูกต้อง กรุณาตรวจสอบแผนก';http_response_code(409);}
}

if(defined('TG_JSON_API'))api_page('department-polygon',get_defined_vars());
require dirname(__DIR__).'/views/department-polygon.html';
