<?php
require_once (dirname(__DIR__).'/reports').'/../includes/bootstrap.php';require_once (dirname(__DIR__).'/reports').'/../includes/repository.php';require_once (dirname(__DIR__).'/reports').'/../includes/events.php';permit('reports');$section='reports';$title='รายงานการปฏิบัติงาน';
require dirname(__DIR__).'/includes/report_data.php';
if(defined('TG_JSON_API'))api_page('reports',get_defined_vars());
require dirname(__DIR__).'/views/reports.html';
