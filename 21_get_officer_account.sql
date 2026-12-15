SELECT id, name, email, phone, profile_image, is_active, created_at
FROM users
WHERE role = 'officer'
ORDER BY name;
