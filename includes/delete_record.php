<?php
declare(strict_types=1);

function delete_record(string $section, string $id): void {
    if (!in_array($section, ['employees', 'departments', 'geofences', 'work_areas'], true)) {
        abort_page(404, 'ไม่พบหน้า');
    }
    permit($section . '.delete');
    if (!preg_match('/^[A-Za-z0-9_-]{1,10}$/D', $id)) {
        abort_page(400, 'รหัสไม่ถูกต้อง');
    }

    [$table, $key] = entities()[$section];
    db()->beginTransaction();
    try {
        if ($section === 'work_areas') {
            $assignment = record($section, $id);
            if ($table === 'department_work_areas') {
                q('SELECT department_id FROM departments WHERE department_id=? FOR UPDATE', [$assignment['department_id']]);
            } else {
                q('SELECT employee_id FROM employees WHERE employee_id=? FOR UPDATE', [$assignment['employee_id']]);
            }
        }
        record($section, $id, true);

        if ($section === 'geofences') {
            if ($id === campus_area_id()) {
                throw new InvalidArgumentException('พื้นที่นี้เป็นขอบเขตส่วนกลาง กรุณาเลือกขอบเขตอื่นก่อนลบ');
            }
            [$assignments] = entities()['work_areas'];
            if (q("SELECT 1 FROM `$assignments` WHERE area_id=? LIMIT 1", [$id])->fetchColumn()) {
                throw new InvalidArgumentException('พื้นที่นี้ยังถูกกำหนดให้ใช้งาน กรุณาลบการกำหนดพื้นที่ก่อน หรือปิดใช้งานพื้นที่แทน');
            }
        }

        q("DELETE FROM `$table` WHERE `$key`=?", [$id]);
        audit('delete', $section, $id);
        db()->commit();
    } catch (Throwable $ex) {
        if (db()->inTransaction()) {
            db()->rollBack();
        }
        if ($ex instanceof PDOException && ($ex->errorInfo[1] ?? null) === 1451) {
            throw new InvalidArgumentException('รายการนี้ยังมีข้อมูลอ้างอิง จึงลบไม่ได้ กรุณาปิดใช้งานหรือย้ายข้อมูลที่เกี่ยวข้องก่อน', 0, $ex);
        }
        throw $ex;
    }
}
