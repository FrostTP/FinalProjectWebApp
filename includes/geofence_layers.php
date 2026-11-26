<?php
// Display-layer metadata only. G polygons with department assignments (DA); inactive central polygons are preview only.
function campus_layer_file(): string { return __DIR__.'/../config/campus-layer.local.json'; }
function campus_area_id(): string {
    $file=campus_layer_file();
    if(!is_file($file))return '';
    $data=json_decode((string)file_get_contents($file),true);
    return is_array($data)&&is_string($data['area_id']??null)?$data['area_id']:'';
}
function geofence_layers(string $exclude=''): array {
    $campus=campus_area_id();
    $rows=q("SELECT DISTINCT g.area_id,g.area_name,g.polygon_coordinates,g.status,da.department_id,d.department_name
        FROM geofence_areas g
        LEFT JOIN department_work_areas da ON da.area_id=g.area_id AND g.area_id<>? AND da.status='active'
            AND da.effective_date<=CURDATE() AND (da.end_date IS NULL OR da.end_date>=CURDATE())
        LEFT JOIN departments d ON d.department_id=da.department_id
        WHERE g.status='active' OR g.area_id=?
        ORDER BY d.department_name,g.area_name",[$campus,$campus])->fetchAll();
    $layers=[];
    foreach($rows as $row){
        if($row['area_id']===$exclude)continue;
        $polygon=json_decode($row['polygon_coordinates'],true);
        if(!is_array($polygon)||!polygon_valid($polygon))continue;
        unset($row['polygon_coordinates']);
        $row['polygon']=$polygon;
        $row['kind']=$row['area_id']===$campus?'campus':($row['department_id']===null?'unassigned':'department');
        $row['department_name']??='พื้นที่ยังไม่กำหนดแผนก';
        $layers[]=$row;
    }
    return $layers;
}
