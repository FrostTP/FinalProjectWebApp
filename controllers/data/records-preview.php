<?php
$areas=q('SELECT area_id,polygon_coordinates FROM geofence_areas')->fetchAll(PDO::FETCH_KEY_PAIR);
