<?php
declare(strict_types=1);
require_once dirname(__DIR__).'/includes/bootstrap.php';
require_once dirname(__DIR__).'/includes/repository.php';
require_once dirname(__DIR__).'/includes/delete_record.php';

check_csrf();
$id = input('id');
try {
    delete_record($section ?? '', $id);
    flash('ลบข้อมูลสำเร็จ');
    redirect(entity_path($section));
} catch (InvalidArgumentException $ex) {
    $error = $ex->getMessage();
    $path = entity_path($section);
    http_response_code(409);
    if (defined('TG_JSON_API')) {
        api_page('delete-area', get_defined_vars());
    }
    require dirname(__DIR__).'/views/delete-area.html';
}
