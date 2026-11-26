<?php
function api_permissions():array{
 $caps=['dashboard','employees','employees.write','employees.delete','employees.link','departments','departments.write','departments.delete','geofences','geofences.write','geofences.delete','work_areas','work_areas.write','work_areas.delete','attendance','attendance.write','offsite','offsite.write','biometrics','biometrics.write','reports','settings','settings.write','admins','admins.write','hr','hr.write','supervisors','supervisors.write'];
 return array_values(array_filter($caps,'allowed'));
}
function api_clean(array $row):array{unset($row['password_hash'],$row['face_encoding'],$row['password']);return $row;}
function api_options(array $fields):array{$out=[];foreach($fields as $key=>$spec)if(in_array($spec[1],['select','department','employee','area','department-area'],true))$out[$key]=field_options($spec);return $out;}
function api_filters(string $section):array{
 [$s,$a]=scope();$employees=q('SELECT e.employee_id,e.full_name FROM employees e WHERE 1=1'.$s.' ORDER BY e.full_name',$a)->fetchAll(PDO::FETCH_KEY_PAIR);
 $departments=current_user()['role']==='supervisor'?q('SELECT department_id,department_name FROM departments WHERE department_id=?',[current_user()['department_id']])->fetchAll(PDO::FETCH_KEY_PAIR):field_options(['','department']);
 $f=['employee'=>['พนักงาน',$employees],'department'=>['แผนก',$departments],'approval'=>['การอนุมัติ',$section==='biometrics'?['pending'=>'รออนุมัติ','approved'=>'อนุมัติ','rejected'=>'ปฏิเสธ']:['รออนุมัติ'=>'รออนุมัติ','อนุมัติ'=>'อนุมัติ','ปฏิเสธ'=>'ปฏิเสธ']]];
 if($section==='attendance'){
  $f+=['check_type'=>['ประเภท',['เข้างาน'=>'เข้างาน','ออกงาน'=>'ออกงาน']],'late'=>['มาสาย',['1'=>'มาสาย','0'=>'ไม่สาย']],'zone'=>['พื้นที่',['inside'=>'ในพื้นที่','outside'=>'นอกพื้นที่']]];
  $f['area']=['พื้นที่ปฏิบัติงาน',current_user()['role']==='supervisor'?q('SELECT DISTINCT g.area_id,g.area_name FROM geofence_areas g JOIN department_work_areas da ON da.area_id=g.area_id WHERE da.department_id=?',[current_user()['department_id']])->fetchAll(PDO::FETCH_KEY_PAIR):field_options(['','area'])];
 }
 return $f;
}
function api_page(string $kind,array $v):never{
 extract($v,EXTR_SKIP);
 $user=current_user();$base=['kind'=>$kind,'section'=>$section??'login','title'=>$title??'เข้าสู่ระบบจัดการ','user'=>$user?['user_id'=>$user['user_id'],'full_name'=>$user['full_name'],'role'=>$user['role']]:null,'permissions'=>api_permissions(),'csrf'=>csrf(),'date'=>date('d/m/Y'),'error'=>$error??''];
 if($base['error']!==''&&http_response_code()<400)http_response_code(422);
 $status=http_response_code()?:200;
 if($kind==='login')api_send($base,$error??'',$status);
 $base['flash']=$_SESSION['flash']??'';unset($_SESSION['flash']);
 if($kind==='delete-area')api_send($base,$error,409);
 if($kind==='dashboard')api_send($base+['cards'=>$cards,'recent'=>$recent]);
 if($kind==='records'){
  $base+=['id'=>$id,'edit'=>$edit,'fields'=>$fields,'options'=>api_options($fields),'path'=>$path,'key'=>$key,'campus_id'=>campus_area_id(),'overlays'=>in_array($section,['geofences','work_areas'],true)?geofence_layers($r['area_id']??($section==='geofences'?$id:'')):[]];
  if($edit||$id!==''){
   $base['record']=api_clean($r);
   if($section==='employees'){$base['assignments']=q('SELECT da.*,g.area_name,g.polygon_coordinates FROM department_work_areas da JOIN geofence_areas g ON g.area_id=da.area_id WHERE da.department_id=? ORDER BY da.is_primary DESC,da.effective_date DESC',[$r['department_id']??''])->fetchAll();}
   if($section==='work_areas'){
    if($edit){
     require __DIR__.'/../controllers/data/records-preview.php';
     $base['area_polygons']=array_intersect_key($areas,$base['options']['area_id']);
    }elseif($id!==''){
     $base['area']=q('SELECT area_name,polygon_coordinates FROM geofence_areas WHERE area_id=?',[$r['area_id']])->fetch();
    }
   }
  }else{
   require __DIR__.'/../controllers/data/records-list.php';
   $base+=['rows'=>array_map('api_clean',$rows),'count'=>$count,'page'=>$page,'pages'=>$pages,'columns'=>$columns];
   if($section==='departments')foreach($base['rows'] as &$row){$row['employee_count']=scalar('SELECT COUNT(*) FROM employees WHERE department_id=?',[$row[$key]]);}unset($row);
  }
  if($section==='geofences'||$section==='work_areas')$base['campus_choices']=q("SELECT area_id,area_name FROM geofence_areas WHERE status='active' ORDER BY area_name")->fetchAll(PDO::FETCH_KEY_PAIR);
  api_send($base,$error??'',$status);
 }
 if($kind==='events'){
  $base+=['id'=>$id,'key'=>$key,'filters'=>api_filters($section)];
  if($r){$base['record']=api_clean($r);$base['columns']=event_columns($section);$base['polygon']=$section==='attendance'?scalar('SELECT polygon_coordinates FROM geofence_areas WHERE area_id=?',[$r['area_id']]):null;}
  else{require __DIR__.'/../controllers/data/events-list.php';$base+=['rows'=>array_map('api_clean',$rows),'columns'=>$cols,'count'=>$count,'page'=>$page,'pages'=>$pages];}
  api_send($base,$error??'',$status);
 }
 if($kind==='reports')api_send($base+['rows'=>$rows,'columns'=>$cols,'summary'=>$summary,'count'=>$count,'page'=>$page,'pages'=>$pages,'printing'=>$printing,'modes'=>$modes,'mode'=>$mode,'filters'=>api_filters('attendance'),'from'=>$from,'to'=>$to,'report_label'=>$reportLabel,'range_label'=>$rangeLabel]);
 api_send(null,'ไม่พบข้อมูล',404);
}
