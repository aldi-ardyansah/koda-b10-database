UPDATE report_categories
SET name = :name,
    slug = :slug,
    description = :description,
    icon = :icon,
    is_active = :is_active
WHERE id = :category_id
RETURNING *;
