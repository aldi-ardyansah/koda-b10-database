UPDATE reports
SET title = COALESCE(:title, title),
    description = COALESCE(:description, description),
    category_id = COALESCE(:category_id, category_id),
    agency_id = :agency_id,
    assigned_officer_id = :assigned_officer_id,
    status = COALESCE(:status, status),
    priority = COALESCE(:priority, priority),
    due_at = :due_at,
    resolved_at = CASE
        WHEN COALESCE(:status, status) = 'Resolved'
        THEN COALESCE(resolved_at, NOW())
        ELSE resolved_at
    END
WHERE id = :report_id
RETURNING *;

-- Jalankan jika status berubah, dalam transaksi yang sama.
INSERT INTO report_status_history (report_id, changed_by, old_status, new_status, note)
VALUES (:report_id, :admin_user_id, :old_status, :new_status, :note);
