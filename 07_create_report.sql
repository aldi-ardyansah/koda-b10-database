INSERT INTO reports (
    tracking_code, user_id, category_id, title, description, status, priority,
    address, place, district, city, province, latitude, longitude
)
VALUES (
    :tracking_code, :user_id, :category_id, :title, :description, 'Submitted',
    COALESCE(:priority, 'normal'), :address, :place, :district, :city,
    :province, :latitude, :longitude
)
RETURNING id, tracking_code, status, created_at;

-- Gunakan id hasil INSERT laporan sebagai :report_id.
INSERT INTO report_status_history (report_id, changed_by, old_status, new_status, note)
VALUES (:report_id, :user_id, NULL, 'Submitted', 'Report submitted by citizen.');
