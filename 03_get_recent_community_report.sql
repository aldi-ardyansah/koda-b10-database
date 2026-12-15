SELECT r.id, r.tracking_code, r.title, r.description, r.status, r.priority,
       r.address, r.city, r.created_at,
       c.name AS category_name, a.name AS agency_name,
       COUNT(DISTINCT v.id) AS vote_count
FROM reports r
JOIN report_categories c ON c.id = r.category_id
LEFT JOIN agencies a ON a.id = r.agency_id
LEFT JOIN report_votes v ON v.report_id = r.id
GROUP BY r.id, c.name, a.name
ORDER BY r.created_at DESC
LIMIT :limit;
