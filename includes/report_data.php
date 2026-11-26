<?php
// Shared data for the reports page, CSV export and print view.
$mode=input('report','summary');
$modes=['summary'=>'สรุปการลงเวลา','late'=>'พนักงานมาสาย','department'=>'แยกตามแผนก','employee'=>'แยกตามพนักงาน','area'=>'แยกตามพื้นที่','offsite'=>'ปฏิบัติงานนอกสถานที่','abnormal'=>'นอกพื้นที่ / รอพิจารณา'];
if(!isset($modes[$mode]))abort_page(422,'ประเภทรายงานไม่ถูกต้อง');

$from=input('from');$to=input('to');
$directory=in_array($mode,['employee','department'],true)&&$from===''&&$to==='';
foreach(['approval','area','check_type','late','zone'] as $filter){
    if(input($filter)!=='')$directory=false;
}
$adminRoster=$directory&&current_user()['role']==='admin';
$departmentRoster=$adminRoster&&$mode==='department';
$rosterSql="SELECT employee_id person_id,full_name,department_id,status,'employee' department_role FROM employees
    UNION ALL SELECT supervisor_id,full_name,department_id,status,'supervisor' FROM supervisors";
$reportLabel=$directory?($mode==='employee'?'รายชื่อพนักงาน':'รายชื่อแผนก'):$modes[$mode];
$rangeLabel=match(true){
    $directory=>'',
    $from!==''&&$to!==''=>$from.' – '.$to,
    $from!==''=>'ตั้งแต่ '.$from,
    $to!==''=>'ถึง '.$to,
    default=>'ทุกช่วงวันที่',
};

if($directory){
    [$scope,$args]=scope($mode==='employee'?'e':'d');
    $where=' WHERE 1=1'.$scope;
    if(($department=input('department'))!==''){
        $where.=' AND d.department_id=?';$args[]=$department;
    }
    if(($employee=input('employee'))!==''){
        $where.=$mode==='employee'
            ?($adminRoster?" AND e.department_role='employee' AND e.person_id=?":' AND e.employee_id=?')
            :' AND EXISTS (SELECT 1 FROM employees e WHERE e.department_id=d.department_id AND e.employee_id=?)';
        $args[]=$employee;
    }
    if($mode==='employee'&&$adminRoster){
        $sql="SELECT e.person_id,e.full_name,d.department_name,e.status,
            CASE e.department_role WHEN 'supervisor' THEN 'หัวหน้างาน' ELSE 'พนักงาน' END department_role
            FROM ($rosterSql) e JOIN departments d ON d.department_id=e.department_id".$where.
            " ORDER BY d.department_name,d.department_id,e.department_role DESC,e.full_name,e.person_id";
        $cols=['person_id'=>'รหัสบุคลากร','full_name'=>'ชื่อ–นามสกุล','department_name'=>'แผนก','department_role'=>'บทบาท','status'=>'สถานะ'];
    }elseif($mode==='employee'){
        $sql='SELECT e.employee_id,e.full_name,d.department_name,e.status FROM employees e JOIN departments d ON d.department_id=e.department_id'.$where.' ORDER BY e.full_name,e.employee_id';
        $cols=['employee_id'=>'รหัสพนักงาน','full_name'=>'ชื่อพนักงาน','department_name'=>'แผนก','status'=>'สถานะ'];
    }else{
        $sql='SELECT d.department_id,d.department_name,d.department_code,d.status FROM departments d'.$where.' ORDER BY d.department_name,d.department_id';
        $cols=['department_id'=>'รหัสแผนก','department_name'=>'ชื่อแผนก','department_code'=>'รหัสย่อ','status'=>'สถานะ'];
        if($departmentRoster)$cols+=['member_count'=>'สมาชิกรวม (คน)','supervisor_names'=>'หัวหน้างาน'];
    }
}else{
    try{[$where,$args]=event_filters('attendance',true);}catch(InvalidArgumentException $ex){abort_page(422,$ex->getMessage());}
    $join=' FROM attendance_logs r JOIN employees e ON e.employee_id=r.user_id JOIN departments d ON d.department_id=e.department_id LEFT JOIN geofence_areas g ON g.area_id=r.area_id';
    if($mode==='late')$where.=' AND r.is_late=1';
    if($mode==='offsite')$where.=' AND r.offsite_request_id IS NOT NULL';
    if($mode==='abnormal')$where.=" AND (r.zone_status='outside' OR r.approval_status<>'อนุมัติ')";
    $group=match($mode){'department'=>'d.department_id,d.department_name','employee'=>'e.employee_id,e.full_name','area'=>'g.area_id,g.area_name',default=>null};
    if($group){
        $label=match($mode){'department'=>'d.department_name','employee'=>'e.full_name','area'=>'g.area_name'};
        $sql="SELECT $label label,COUNT(*) events,COUNT(DISTINCT r.user_id) employees,SUM(r.check_type='เข้างาน') checkins,SUM(r.check_type='ออกงาน') checkouts,SUM(r.is_late=1) late,SUM(r.zone_status='outside') outside".$join.$where.' GROUP BY '.$group.' ORDER BY label,'.$group;
        $cols=['label'=>'กลุ่ม','events'=>'เหตุการณ์','employees'=>'พนักงาน','checkins'=>'เข้างาน','checkouts'=>'ออกงาน','late'=>'มาสาย','outside'=>'นอกพื้นที่'];
    }else{
        $sql='SELECT r.attendance_id,e.full_name employee_name,d.department_name,r.check_datetime,r.check_type,g.area_name,r.zone_status,r.is_late,r.approval_status,r.offsite_request_id'.$join.$where.' ORDER BY r.check_datetime DESC,r.attendance_id DESC';
        $cols=['attendance_id'=>'รหัส','employee_name'=>'พนักงาน','department_name'=>'แผนก','check_datetime'=>'วัน / เวลา','check_type'=>'ประเภท','area_name'=>'พื้นที่','zone_status'=>'สถานะพื้นที่','is_late'=>'มาสาย','approval_status'=>'การอนุมัติ','offsite_request_id'=>'คำขอนอกสถานที่'];
    }
}
function with_department_roster(array $rows,string $rosterSql):array {
    if(!$rows)return $rows;
    $ids=array_column($rows,'department_id');
    $marks=implode(',',array_fill(0,count($ids),'?'));
    $people=q("SELECT people.* FROM ($rosterSql) people WHERE people.department_id IN ($marks)
        ORDER BY people.full_name,people.person_id",$ids);
    $members=[];
    while($person=$people->fetch()){
        $id=$person['department_id'];
        $members[$id]['count']=($members[$id]['count']??0)+1;
        if($person['department_role']==='supervisor'){
            $members[$id]['supervisor'][]=$person['full_name'].($person['status']==='inactive'?' (ปิดใช้งาน)':'');
        }
    }
    foreach($rows as &$row){
        $department=$members[$row['department_id']]??[];
        $row['supervisor_names']=$department['supervisor']??[];
        $row['member_count']=$department['count']??0;
    }
    unset($row);
    return $rows;
}

if(input('export')==='csv'){
    header('Content-Type: text/csv; charset=utf-8');
    header('Content-Disposition: attachment; filename="timeguard-'.date('Ymd').'.csv"');
    $out=fopen('php://output','w');
    fwrite($out,"\xEF\xBB\xBF");
    fputcsv($out,array_values($cols));
    // Department lists need a second query to load the names for each batch.
    if(!$departmentRoster)db()->setAttribute(PDO::MYSQL_ATTR_USE_BUFFERED_QUERY,false);
    $statement=q($sql,$args);
    $writeRow=static function(array $row)use($out,$cols):void{
        $values=[];
        foreach($cols as $key=>$label){
            $cell=$row[$key]??'';
            $v=is_array($cell)?implode(' | ',$cell):(string)$cell;
            if(preg_match('/^[\s]*[=+@\-]/u',$v))$v="'".$v;
            $values[]=$v;
        }
        fputcsv($out,$values);
    };
    if($departmentRoster){
        $batch=[];
        while($row=$statement->fetch()){
            $batch[]=$row;
            if(count($batch)<100)continue;
            foreach(with_department_roster($batch,$rosterSql) as $item)$writeRow($item);
            $batch=[];
        }
        foreach(with_department_roster($batch,$rosterSql) as $item)$writeRow($item);
    }else{
        while($row=$statement->fetch())$writeRow($row);
    }
    fclose($out);exit;
}
$summary=$directory?null:q("SELECT COUNT(*) events,COUNT(DISTINCT r.user_id) employees,COALESCE(SUM(r.is_late=1),0) late,COALESCE(SUM(r.zone_status='outside'),0) outside".$join.$where,$args)->fetch();
$count=($directory||$group)?(int)scalar('SELECT COUNT(*) FROM ('.$sql.') report_rows',$args):(int)$summary['events'];
$printing=input('print')==='1';
if($printing&&$count>5000)abort_page(422,'รายงานพิมพ์ได้ไม่เกิน 5,000 แถว กรุณาลดจำนวนรายการด้วยตัวกรองหรือส่งออก CSV');
$pages=max(1,(int)ceil($count/50));$page=min($pages,max(1,(int)input('page','1')));$offset=($page-1)*50;
$rows=q($sql.($printing?'':" LIMIT 50 OFFSET $offset"),$args)->fetchAll();
if($departmentRoster)$rows=with_department_roster($rows,$rosterSql);
