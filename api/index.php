<?php
declare(strict_types=1);
define('TG_JSON_API',true);
function api_send(mixed $data=null,string $message='',int $status=200):never{
 http_response_code($status);header('Content-Type: application/json; charset=utf-8');header('Cache-Control: no-store');echo json_encode(['success'=>$status<400,'message'=>$message,'data'=>$data],JSON_UNESCAPED_UNICODE|JSON_INVALID_UTF8_SUBSTITUTE);exit;
}
require_once __DIR__.'/../includes/bootstrap.php';
require_once __DIR__.'/../includes/repository.php';
require_once __DIR__.'/../includes/events.php';
require_once __DIR__.'/models.php';
$action=input('action','page');$section=input('section','dashboard');
if(!in_array($_SERVER['REQUEST_METHOD'],['GET','POST'],true))api_send(null,'ไม่รองรับวิธีเรียกนี้',405);
if($action==='session'){
 if($_SERVER['REQUEST_METHOD']!=='GET')api_send(null,'ต้องใช้ GET',405);
 $u=current_user();api_send(['user'=>$u?['user_id'=>$u['user_id'],'full_name'=>$u['full_name'],'role'=>$u['role']]:null,'csrf'=>csrf(),'permissions'=>api_permissions()]);
}
$writes=['login','logout','save','review','delete','campus','link'];
if(in_array($action,$writes,true)&&$_SERVER['REQUEST_METHOD']!=='POST')api_send(null,'ต้องใช้ POST',405);
if(!in_array($action,$writes,true)&&$_SERVER['REQUEST_METHOD']!=='GET')api_send(null,'ต้องใช้ GET',405);
if($action==='login'){require __DIR__.'/../controllers/login.php';exit;}
if($action==='logout'){require __DIR__.'/../auth/logout.php';exit;}
require_login();
if($action==='campus'){require __DIR__.'/../geofences/campus.php';exit;}
if($action==='link'){require __DIR__.'/../employees/link.php';exit;}
if($action==='delete'){
 if(!in_array($section,['employees','departments','geofences','work_areas'],true))api_send(null,'ไม่พบรายการ',404);
 require __DIR__.'/../controllers/delete-area.php';exit;
}
if($action==='save'){
 if(!array_key_exists($section,entities()))api_send(null,'ไม่พบหน้า',404);
 require __DIR__.'/../controllers/records.php';exit;
}
if($action==='review'){
 if(!in_array($section,['attendance','offsite','biometrics'],true))api_send(null,'ไม่พบหน้า',404);
 require __DIR__.'/../controllers/events.php';exit;
}
if(!in_array($action,['page','export'],true))api_send(null,'ไม่พบ API',404);
if($section==='dashboard'){require __DIR__.'/../controllers/dashboard.php';exit;}
if($section==='reports'){if($action==='export')$_GET['export']='csv';require __DIR__.'/../controllers/reports.php';exit;}
if($action==='export')api_send(null,'ไม่พบรายงาน',404);
if(in_array($section,['attendance','offsite','biometrics'],true)){require __DIR__.'/../controllers/events.php';exit;}
if(array_key_exists($section,entities())){require __DIR__.'/../controllers/records.php';exit;}
api_send(null,'ไม่พบหน้า',404);
