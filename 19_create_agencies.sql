INSERT INTO agencies (name, code, description, email, phone, address)
VALUES (:name, :code, :description, :email, :phone, :address)
RETURNING *;
