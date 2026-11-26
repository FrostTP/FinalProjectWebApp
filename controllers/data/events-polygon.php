<?php
$polygon=scalar('SELECT polygon_coordinates FROM geofence_areas WHERE area_id=?',[$r['area_id']]);
