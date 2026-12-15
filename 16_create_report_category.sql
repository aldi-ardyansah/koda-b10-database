INSERT INTO report_categories (name, slug, description, icon)
VALUES (:name, :slug, :description, :icon)
RETURNING *;
