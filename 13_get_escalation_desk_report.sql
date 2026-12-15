SELECT r.id, r.tracking_code, r.title, r.description, r.status, r.priority,
       r.due_at, r.created_at, r.updated_at,
       c.name AS category_name, a.name AS agency_name,
       officer.name AS assigned_officer_name,
       citizen.name AS reporter_name
FROM reports r
JOIN report_categories c ON c.id = r.category_id
LEFT JOIN agencies a ON a.id = r.agency_id
LEFT JOIN users officer ON officer.id = r.assigned_officer_id
JOIN users citizen ON citizen.id = r.user_id
WHERE (:status IS NULL OR r.status = :status)
  AND (:agency_id IS NULL OR r.agency_id = :agency_id)
  AND (:priority IS NULL OR r.priority = :priority)
ORDER BY CASE WHEN r.due_at IS NOT NULL AND r.due_at < NOW() THEN 0 ELSE 1 END,
         r.due_at ASC NULLS LAST, r.created_at DESC
LIMIT :limit OFFSET :offset;
