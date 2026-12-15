SELECT r.id, r.tracking_code, r.title, r.status, r.priority, r.address,
       r.district, r.city, r.created_at, r.updated_at,
       c.name AS category_name, a.name AS agency_name,
       COUNT(DISTINCT v.id) AS vote_count
FROM reports r
JOIN report_categories c ON c.id = r.category_id
LEFT JOIN agencies a ON a.id = r.agency_id
LEFT JOIN report_votes v ON v.report_id = r.id
WHERE (:search IS NULL OR r.tracking_code ILIKE '%' || :search || '%'
       OR r.title ILIKE '%' || :search || '%'
       OR r.description ILIKE '%' || :search || '%'
       OR r.address ILIKE '%' || :search || '%'
       OR r.district ILIKE '%' || :search || '%')
  AND (:status IS NULL OR r.status = :status)
  AND (:category_id IS NULL OR r.category_id = :category_id)
  AND (:agency_id IS NULL OR r.agency_id = :agency_id)
GROUP BY r.id, c.name, a.name
ORDER BY r.created_at DESC
LIMIT :limit OFFSET :offset;
