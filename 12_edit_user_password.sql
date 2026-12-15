UPDATE users
SET password_hash = :new_password_hash
WHERE id = :user_id
RETURNING id, updated_at;
