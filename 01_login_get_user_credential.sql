SELECT id, name, email, password_hash, role, is_active
FROM users
WHERE LOWER(email) = LOWER(:email)
  AND is_active = TRUE
LIMIT 1;
