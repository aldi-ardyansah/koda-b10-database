SELECT r.id, r.tracking_code, r.title, r.status, r.priority, r.address,
       r.created_at, r.updated_at, c.name AS category_name,
       a.name AS agency_name
FROM reports r
JOIN report_categories c ON c.id = r.category_id
LEFT JOIN agencies a ON a.id = r.agency_id
WHERE r.user_id = :user_id
ORDER BY r.created_at DESC
LIMIT :limit OFFSET :offset;
