-- $1 email, $2 password hash, $3 name, $4 phone, $5 NIK.
-- Hash the password in the application before execution.
WITH cred AS (
 INSERT INTO credentials(email,password,role) VALUES($1,$2,'citizen') RETURNING id
)
INSERT INTO users(credential_id,name,phone,nik)
SELECT id,$3,$4,$5 FROM cred
RETURNING id,credential_id,name,phone,nik,created_at;
