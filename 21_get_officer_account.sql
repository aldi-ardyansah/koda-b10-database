-- $1 officer_id; NULL returns all officers.
SELECT o.id,o.name,o.badge_number,o.division,o.status,o.agency_id,
 a.name agency_name,c.id credential_id,c.email,c.role,o.created_at,o.updated_at
FROM officers o JOIN credentials c ON c.id=o.credential_id
JOIN agencies a ON a.id=o.agency_id
WHERE $1::int IS NULL OR o.id=$1 ORDER BY o.name;
