<?php
require_once (dirname(__DIR__).'/dashboard').'/../includes/bootstrap.php'; permit('dashboard'); $section='dashboard'; $title='ภาพรวมการปฏิบัติงาน';
[$scope,$args]=scope();
$total=(int)scalar("SELECT COUNT(*) FROM employees e WHERE e.status='active'".$scope,$args);
$checked=(int)scalar("SELECT COUNT(DISTINCT a.user_id) FROM attendance_logs a JOIN employees e ON e.employee_id=a.user_id WHERE e.status='active' AND a.check_type='เข้างาน' AND a.check_datetime>=CURDATE() AND a.check_datetime<DATE_ADD(CURDATE(),INTERVAL 1 DAY)".$scope,$args);
$late=(int)scalar("SELECT COUNT(DISTINCT a.user_id) FROM attendance_logs a JOIN employees e ON e.employee_id=a.user_id WHERE a.is_late=1 AND a.check_datetime>=CURDATE() AND a.check_datetime<DATE_ADD(CURDATE(),INTERVAL 1 DAY)".$scope,$args);
$pending=(int)scalar("SELECT COUNT(*) FROM offsite_work_requests o JOIN employees e ON e.employee_id=o.employee_id WHERE o.approval_status='รออนุมัติ'".$scope,$args);
$pending+=(int)scalar("SELECT COUNT(*) FROM attendance_logs a JOIN employees e ON e.employee_id=a.user_id WHERE a.approval_status='รออนุมัติ'".$scope,$args);
$cards=[['จำนวนพนักงาน',$total,'people'],['เข้างานวันนี้',$checked,'box-arrow-in-right'],['มาสายวันนี้',$late,'alarm'],['ยังไม่ลงเวลา',max(0,$total-$checked),'clock'],['คำขอรออนุมัติ',$pending,'clipboard-check']];
if(allowed('biometrics'))$cards[]=['ใบหน้ารออนุมัติ',scalar("SELECT COUNT(*) FROM face_biometrics WHERE approval_status='pending' AND status='active'"),'person-bounding-box'];
$recent=q('SELECT a.attendance_id,a.check_datetime,a.check_type,a.zone_status,a.is_late,e.full_name FROM attendance_logs a JOIN employees e ON e.employee_id=a.user_id WHERE 1=1'.$scope.' ORDER BY a.check_datetime DESC LIMIT 10',$args)->fetchAll();

if(defined('TG_JSON_API'))api_page('dashboard',get_defined_vars());
require dirname(__DIR__).'/views/dashboard.html';
