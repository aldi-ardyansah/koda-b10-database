-- $1 users.id.
SELECT u.id,u.name,c.email,u.phone,u.nik,u.profile_image,u.created_at,u.updated_at
FROM users u JOIN credentials c ON c.id=u.credential_id WHERE u.id=$1;
