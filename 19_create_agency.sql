-- $1 name, $2 description, $3 email, $4 phone, $5 address.
INSERT INTO agencies(name,description,email,phone,address)
VALUES($1,$2,$3,$4,$5)
RETURNING id,name,description,email,phone,address,created_at;
