<?php
$area=q('SELECT area_name,polygon_coordinates FROM geofence_areas WHERE area_id=?',[$r['area_id']])->fetch();
