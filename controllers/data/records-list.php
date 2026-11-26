<?php $where=' WHERE 1=1';$args=[];if($section==='employees'){[$s,$a]=scope('t');$where.=$s;$args=$a;}
 $search=input('search');if($search!==''){$col=array_key_first($fields);$where.=" AND (t.`$col` LIKE ? OR t.`$key` LIKE ?)";$args[]='%'.$search.'%';$args[]='%'.$search.'%';}
 if(isset($fields['department_id'])&&input('department')!==''){$where.=' AND t.department_id=?';$args[]=input('department');}
 if(isset($fields['status'])&&input('status')!==''){$where.=' AND t.status=?';$args[]=input('status');}
 $count=(int)scalar("SELECT COUNT(*) FROM `$table` t".$where,$args);$pages=max(1,(int)ceil($count/25));$page=min($pages,max(1,(int)input('page','1')));$offset=($page-1)*25;
 $rows=q("SELECT t.* FROM `$table` t".$where." ORDER BY t.`$key` DESC LIMIT 25 OFFSET $offset",$args)->fetchAll();
 $columns=array_slice(array_keys($fields),0,5);$columns=array_values(array_diff($columns,['password','polygon_coordinates']));
 
