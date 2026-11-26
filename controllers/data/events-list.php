<?php filter_form($section);
 $join=" FROM `$table` r JOIN employees e ON e.employee_id=r.`$owner`";
 if($section==='attendance')$join.=' LEFT JOIN geofence_areas g ON g.area_id=r.area_id';
 $count=(int)scalar('SELECT COUNT(*)'.$join.$where,$args);$pages=max(1,(int)ceil($count/25));$page=min($pages,max(1,(int)input('page','1')));$offset=($page-1)*25;
 $cols=event_columns($section);$select=[];foreach(array_keys($cols) as $col)$select[]=match($col){'employee_name'=>'e.full_name employee_name','area_name'=>'g.area_name',default=>'r.'.$col};
 $rows=q('SELECT r.'.$key.','.implode(',',$select).$join.$where." ORDER BY r.`$key` DESC LIMIT 25 OFFSET $offset",$args)->fetchAll();
 
