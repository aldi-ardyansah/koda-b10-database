-- ERD has no escalation table: show overdue unresolved reports.
-- $1 limit, $2 offset.
SELECT r.id,r.reference,r.title,r.status,r.priority,r.sla_hours,r.due_at,
       r.created_at,CURRENT_TIMESTAMP-r.due_at overdue_duration,
       c.name category_name,a.name agency_name,o.name officer_name
FROM reports r JOIN categories c ON c.id=r.category_id
LEFT JOIN agencies a ON a.id=COALESCE(r.agency_id,c.agency_id)
LEFT JOIN officers o ON o.id=r.officer_id
WHERE r.due_at IS NOT NULL AND r.due_at<CURRENT_TIMESTAMP
  AND r.status NOT IN ('resolved','closed')
ORDER BY r.due_at ASC LIMIT $1 OFFSET $2;
