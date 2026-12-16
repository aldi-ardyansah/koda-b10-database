-- $1 limit.
SELECT r.id,r.reference,r.title,r.description,r.district,r.place,r.coordinates,
       r.status,r.priority,r.created_at,c.name category_name,a.name agency_name,
       u.name reporter_name
FROM reports r JOIN categories c ON c.id=r.category_id
JOIN agencies a ON a.id=COALESCE(r.agency_id,c.agency_id)
JOIN users u ON u.id=r.user_id
ORDER BY r.created_at DESC LIMIT $1;
