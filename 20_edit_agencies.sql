UPDATE agencies
SET name = :name,
    code = :code,
    description = :description,
    email = :email,
    phone = :phone,
    address = :address,
    is_active = :is_active
WHERE id = :agency_id
RETURNING *;
