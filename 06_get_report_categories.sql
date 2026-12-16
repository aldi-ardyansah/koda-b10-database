-- $1 agency_id; NULL returns all.
SELECT c.id,c.name,c.description,c.agency_id,a.name agency_name
FROM categories c JOIN agencies a ON a.id=c.agency_id
WHERE $1::int IS NULL OR c.agency_id=$1
ORDER BY a.name,c.name;
