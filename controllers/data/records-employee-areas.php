<?php
$assignments=q('SELECT da.*,g.area_name,g.polygon_coordinates FROM department_work_areas da JOIN geofence_areas g ON g.area_id=da.area_id WHERE da.department_id=? ORDER BY da.is_primary DESC,da.effective_date DESC',[$r['department_id']])->fetchAll();
