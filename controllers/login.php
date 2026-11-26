<?php
require_once (dirname(__DIR__).'/auth').'/../includes/bootstrap.php';
if(current_user())redirect('dashboard/'); $error='';
if($_SERVER['REQUEST_METHOD']==='POST') {
 check_csrf();
 try {
  $role=input('role'); [$table,$key]=identity($role); $name=input('username'); $password=$_POST['password']??'';
  if(!is_string($password)||strlen($password)>1024||mb_strlen($name)>50)throw new InvalidArgumentException('ข้อมูลไม่ถูกต้อง');
  $attempt=throttle_login($role,$name); $r=q("SELECT * FROM `$table` WHERE username=? AND status='active'",[$name])->fetch();
  if(!$r||!password_verify($password,$r['password_hash']))throw new InvalidArgumentException('ชื่อผู้ใช้หรือรหัสผ่านไม่ถูกต้อง');
  session_regenerate_id(true); $_SESSION=[]; $_SESSION['user']=['user_id'=>$r[$key],'full_name'=>$r['full_name'],'role'=>$role];
  $_SESSION['credential_version']=hash('sha256',$r['password_hash']); $_SESSION['started']=$_SESSION['last_seen']=time();
  q("UPDATE `$table` SET last_login_date=NOW() WHERE `$key`=?",[$r[$key]]); q('DELETE FROM tech_login_attempts WHERE attempt_key=?',[$attempt]); redirect('dashboard/');
 }catch(InvalidArgumentException $ex){$error=$ex->getMessage();}
}

if(defined('TG_JSON_API'))api_page('login',get_defined_vars());
require dirname(__DIR__).'/views/login.html';
