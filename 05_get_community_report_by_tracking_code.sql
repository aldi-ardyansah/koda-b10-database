SELECT r.*, c.name AS category_name, a.name AS agency_name,
       u.name AS reporter_name,
       COUNT(DISTINCT v.id) AS vote_count
FROM reports r
JOIN report_categories c ON c.id = r.category_id
LEFT JOIN agencies a ON a.id = r.agency_id
JOIN users u ON u.id = r.user_id
LEFT JOIN report_votes v ON v.report_id = r.id
WHERE r.tracking_code = :tracking_code
GROUP BY r.id, c.name, a.name, u.name;
