-- $1 users.id, $2 limit, $3 offset.
SELECT r.id,r.reference,r.title,r.status,r.priority,r.created_at,r.updated_at,
       c.name category_name,a.name agency_name
FROM reports r JOIN categories c ON c.id=r.category_id
LEFT JOIN agencies a ON a.id=COALESCE(r.agency_id,c.agency_id)
WHERE r.user_id=$1 ORDER BY r.created_at DESC LIMIT $2 OFFSET $3;
