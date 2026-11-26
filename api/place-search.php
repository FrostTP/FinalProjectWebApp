<?php
declare(strict_types=1);
define('TG_JSON_API',true);
function api_send(mixed $data=null,string $message='',int $status=200):never {
 http_response_code($status);header('Content-Type: application/json; charset=utf-8');
 echo json_encode(['success'=>$status<400,'message'=>$message,'data'=>$data],JSON_UNESCAPED_UNICODE|JSON_INVALID_UTF8_SUBSTITUTE);exit;
}
require_once __DIR__.'/../includes/bootstrap.php';
permit('geofences.write');
if($_SERVER['REQUEST_METHOD']!=='GET')api_send(null,'ต้องใช้ GET',405);
$query=$_GET['q']??null;
if(!is_string($query)||!mb_check_encoding($query,'UTF-8'))api_send(null,'ชื่อสถานที่ไม่ถูกต้อง',422);
$query=trim($query);
if(mb_strlen($query)<2||mb_strlen($query)>160)api_send(null,'ระบุชื่อสถานที่ 2–160 ตัวอักษร',422);
session_write_close();
$config=require __DIR__.'/../config/map_search.php';
$endpoint=$config['endpoint'];
if(parse_url($endpoint,PHP_URL_SCHEME)!=='https')api_send(null,'การตั้งค่าบริการค้นหาไม่ถูกต้อง',503);
$directory=__DIR__.'/../config/geocoding-cache';
$cache=$directory.'/'.hash('sha256',$endpoint.'|th,en|'.$query).'.json';
$lock=fopen($directory.'/requests.lock','c+');
if(!$lock||!flock($lock,LOCK_EX))api_send(null,'บริการค้นหาไม่พร้อมใช้งาน',503);
if(is_file($cache)&&filemtime($cache)>time()-86400){
 $data=json_decode((string)file_get_contents($cache),true);
 if(is_array($data)){flock($lock,LOCK_UN);fclose($lock);api_send($data);}
}
$last=(float)stream_get_contents($lock);
if(microtime(true)-$last<1.05){flock($lock,LOCK_UN);fclose($lock);header('Retry-After: 2');api_send(null,'กรุณารอ 2 วินาทีแล้วค้นหาอีกครั้ง',429);}
rewind($lock);ftruncate($lock,0);fwrite($lock,(string)microtime(true));fflush($lock);
$curl=curl_init($endpoint.'?'.http_build_query(['format'=>'jsonv2','q'=>$query,'limit'=>5,'accept-language'=>'th,en']));
curl_setopt_array($curl,[CURLOPT_RETURNTRANSFER=>true,CURLOPT_CONNECTTIMEOUT=>5,CURLOPT_TIMEOUT=>12,CURLOPT_FOLLOWLOCATION=>false,CURLOPT_PROTOCOLS=>CURLPROTO_HTTPS,CURLOPT_USERAGENT=>'TimeGuardBackoffice/1.0 (university attendance project; interactive HR place search)',CURLOPT_HTTPHEADER=>['Accept: application/json']]);
$raw=curl_exec($curl);$code=curl_getinfo($curl,CURLINFO_HTTP_CODE);curl_close($curl);
$items=is_string($raw)?json_decode($raw,true):null;
if($code!==200||!is_array($items)){flock($lock,LOCK_UN);fclose($lock);api_send(null,'บริการค้นหาสถานที่ไม่พร้อมใช้งาน กรุณาลองใหม่ภายหลัง',502);}
$results=[];
foreach(array_slice($items,0,5) as $item){
 if(!is_array($item)||!is_numeric($item['lat']??null)||!is_numeric($item['lon']??null)||!is_string($item['display_name']??null))continue;
 $lat=(float)$item['lat'];$lng=(float)$item['lon'];
 if(!is_finite($lat)||!is_finite($lng)||abs($lat)>90||abs($lng)>180)continue;
 $results[]=['name'=>$item['display_name'],'lat'=>$lat,'lng'=>$lng];
}
file_put_contents($cache,json_encode($results,JSON_UNESCAPED_UNICODE|JSON_INVALID_UTF8_SUBSTITUTE),LOCK_EX);
flock($lock,LOCK_UN);fclose($lock);api_send($results);
