-- $1 users.id, $2 name, $3 phone, $4 NIK, $5 profile_image.
UPDATE users SET name=$2,phone=$3,nik=$4,profile_image=$5,
 updated_at=CURRENT_TIMESTAMP
WHERE id=$1 RETURNING id,name,phone,nik,profile_image,updated_at;
