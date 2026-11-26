<?php
require_once (dirname(__DIR__).'/includes').'/bootstrap.php';require_once (dirname(__DIR__).'/includes').'/repository.php';require_once (dirname(__DIR__).'/includes').'/events.php';permit($section);
[$table,$key,$owner,$title]=event_spec($section);$id=input('id');$error='';
if($_SERVER['REQUEST_METHOD']==='POST'){check_csrf();try{review_event($section,$id,input('decision'));flash('บันทึกผลการพิจารณาสำเร็จ');redirect($section.'/?id='.rawurlencode($id));}catch(InvalidArgumentException $ex){$error=$ex->getMessage();http_response_code(409);}}
$r=$id!==''?event_record($section,$id):null;
try{[$where,$args]=event_filters($section);}catch(InvalidArgumentException $ex){abort_page(422,$ex->getMessage());}

if(defined('TG_JSON_API'))api_page('events',get_defined_vars());
require dirname(__DIR__).'/views/events.html';
