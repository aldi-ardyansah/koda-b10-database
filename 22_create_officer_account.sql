INSERT INTO users (name, email, phone, password_hash, role)
VALUES (:name, LOWER(:email), :phone, :password_hash, 'officer')
RETURNING id, name, email, phone, role, is_active, created_at;
