INSERT INTO users (name, email, phone, nik, password_hash, role)
VALUES (:name, LOWER(:email), :phone, :nik, :password_hash, 'user')
RETURNING id, name, email, phone, role, created_at;
