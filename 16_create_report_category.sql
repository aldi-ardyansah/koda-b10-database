-- $1 agency_id, $2 category name, $3 description.
INSERT INTO categories(agency_id,name,description) VALUES($1,$2,$3)
RETURNING id,agency_id,name,description,created_at;
