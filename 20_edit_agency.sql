-- $1 agency_id, $2 name, $3 description, $4 email, $5 phone, $6 address.
UPDATE agencies SET name=$2,description=$3,email=$4,phone=$5,address=$6,
 updated_at=CURRENT_TIMESTAMP
WHERE id=$1 RETURNING id,name,description,email,phone,address,updated_at;
