<?php
require_once (dirname(__DIR__).'/includes').'/bootstrap.php'; require_once (dirname(__DIR__).'/includes').'/repository.php';require_once (dirname(__DIR__).'/includes').'/geofence_layers.php';
permit($section); [$table,$key,$prefix,$title,$fields]=entities()[$section]; $path=entity_path($section);$error='';$id=input('id');$edit=input('edit')==='1';
if($id!==''&&!preg_match('/^[A-Za-z0-9_-]{1,10}$/D',$id))abort_page(400,'รหัสไม่ถูกต้อง');
$r=$id!==''?record($section,$id):[];
if($_SERVER['REQUEST_METHOD']==='POST') {
 check_csrf();permit($section.'.write');
 try{$id=persist_record($section,$id,$_POST);flash('บันทึกข้อมูลสำเร็จ');redirect($path.'?id='.rawurlencode($id));}
 catch(InvalidArgumentException $ex){$error=$ex->getMessage();http_response_code(422);}
 catch(PDOException $ex){if($ex->getCode()!=='23000')throw $ex;$error='ข้อมูลซ้ำหรือมีข้อมูลที่อ้างอิงไม่ถูกต้อง กรุณาตรวจรหัส อีเมล หรือ Google UID';http_response_code(409);}
 $r=$_POST;$edit=true;
}
if($edit)permit($section.'.write');

$departmentEmployeeCount=static fn(string $departmentId):mixed=>scalar('SELECT COUNT(*) FROM employees WHERE department_id=?',[$departmentId]);
if(defined('TG_JSON_API'))api_page('records',get_defined_vars());
require dirname(__DIR__).'/views/records.html';
