SELECT a.id,a.name,a.description,a.email,a.phone,a.address,
 a.created_at,a.updated_at,COUNT(DISTINCT c.id) category_count,
 COUNT(DISTINCT o.id) officer_count
FROM agencies a LEFT JOIN categories c ON c.agency_id=a.id
LEFT JOIN officers o ON o.agency_id=a.id
GROUP BY a.id ORDER BY a.name;
