SELECT n.id, n.title, n.message, n.type, n.read_at, n.created_at,
       r.tracking_code, r.title AS report_title
FROM notifications n
LEFT JOIN reports r ON r.id = n.report_id
WHERE n.user_id = :user_id
ORDER BY n.created_at DESC
LIMIT :limit OFFSET :offset;
