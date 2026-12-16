-- $1 email, $2 password hash, $3 agency_id, $4 name,
-- $5 badge_number, $6 division ('lead'/'member'), $7 status.
-- Hash password in application before execution.
WITH cred AS (
 INSERT INTO credentials(email,password,role) VALUES($1,$2,'officer') RETURNING id
)
INSERT INTO officers(credential_id,agency_id,name,badge_number,division,status)
SELECT id,$3,$4,$5,$6::officer_division,$7 FROM cred
RETURNING id,credential_id,agency_id,name,badge_number,division,status;
