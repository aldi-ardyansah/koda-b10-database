SELECT s.id, s.category_id, c.name AS category_name,
       s.priority, s.response_hours, s.resolution_hours,
       s.created_at, s.updated_at
FROM sla_benchmarks s
JOIN report_categories c ON c.id = s.category_id
WHERE (:category_id IS NULL OR s.category_id = :category_id)
  AND (:priority IS NULL OR s.priority = :priority)
ORDER BY c.name, s.priority;
