-- $1 officers.id, $2 limit, $3 offset.
SELECT r.id,r.reference,r.title,r.description,r.district,r.place,r.status,
 r.priority,r.due_at,r.created_at,c.name category_name,u.name reporter_name
FROM reports r JOIN categories c ON c.id=r.category_id
JOIN users u ON u.id=r.user_id
WHERE r.officer_id=$1 AND r.status NOT IN('resolved','closed')
ORDER BY CASE WHEN r.due_at IS NULL THEN 1 ELSE 0 END,r.due_at,r.created_at
LIMIT $2 OFFSET $3;
