UPDATE users
SET name = :name,
    email = LOWER(:email),
    phone = :phone,
    nik = :nik,
    profile_image = :profile_image
WHERE id = :user_id
RETURNING id, name, email, phone, nik, profile_image, role, updated_at;
