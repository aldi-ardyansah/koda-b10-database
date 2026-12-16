-- $1 category_id, $2 agency_id, $3 name, $4 description.
UPDATE categories SET agency_id=$2,name=$3,description=$4,updated_at=CURRENT_TIMESTAMP
WHERE id=$1 RETURNING id,agency_id,name,description,updated_at;
