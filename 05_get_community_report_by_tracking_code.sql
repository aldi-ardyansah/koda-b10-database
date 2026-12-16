-- $1 reports.reference.
SELECT r.reference,r.title,r.description,r.district,r.place,r.address,r.coordinates,
       r.status,r.priority,r.sla_hours,r.due_at,r.created_at,r.updated_at,
       c.name category_name,a.name agency_name,o.name assigned_officer
FROM reports r JOIN categories c ON c.id=r.category_id
LEFT JOIN agencies a ON a.id=COALESCE(r.agency_id,c.agency_id)
LEFT JOIN officers o ON o.id=r.officer_id
WHERE r.reference=$1;
