-- $1 search, $2 category_id, $3 agency_id, $4 report_status,
-- $5 district, $6 limit, $7 offset. Nullable filters may be NULL.
SELECT r.id,r.reference,r.title,r.description,r.district,r.place,r.coordinates,
       r.status,r.priority,r.created_at,c.name category_name,a.name agency_name
FROM reports r JOIN categories c ON c.id=r.category_id
JOIN agencies a ON a.id=COALESCE(r.agency_id,c.agency_id)
WHERE (NULLIF($1,'') IS NULL OR r.title ILIKE '%'||$1||'%' OR
       r.description ILIKE '%'||$1||'%' OR r.reference ILIKE '%'||$1||'%' OR
       r.district ILIKE '%'||$1||'%' OR r.place ILIKE '%'||$1||'%')
  AND ($2::int IS NULL OR r.category_id=$2)
  AND ($3::int IS NULL OR COALESCE(r.agency_id,c.agency_id)=$3)
  AND ($4::report_status IS NULL OR r.status=$4)
  AND (NULLIF($5,'') IS NULL OR r.district ILIKE '%'||$5||'%')
ORDER BY r.created_at DESC LIMIT $6 OFFSET $7;
