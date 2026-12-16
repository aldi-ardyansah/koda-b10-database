-- $1 credentials.id, $2 new password hash. Hash in application.
UPDATE credentials SET password=$2,updated_at=CURRENT_TIMESTAMP
WHERE id=$1 AND role='citizen'
RETURNING id,email,role,updated_at;
