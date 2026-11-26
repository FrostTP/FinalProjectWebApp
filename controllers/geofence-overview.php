<?php $geoCampusId=campus_area_id();$geoChoices=q("SELECT area_id,area_name FROM geofence_areas WHERE status='active' ORDER BY area_name")->fetchAll(PDO::FETCH_KEY_PAIR); 
require dirname(__DIR__).'/views/geofence-overview.html';
