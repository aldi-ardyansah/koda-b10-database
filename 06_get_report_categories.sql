SELECT id, name, slug, description, icon
FROM report_categories
WHERE is_active = TRUE
ORDER BY name;
