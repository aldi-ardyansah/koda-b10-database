SELECT id, name, email, phone, nik, profile_image, role, created_at
FROM users
WHERE id = :user_id AND is_active = TRUE;
