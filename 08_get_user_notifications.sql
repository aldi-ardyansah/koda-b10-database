-- $1 credentials.id, $2 limit, $3 offset.
SELECT n.id,n.type,n.is_read,n.created_at,n.report_id,r.reference,r.title,
       r.status report_status
FROM notifications n LEFT JOIN reports r ON r.id=n.report_id
WHERE n.recipient_id=$1 ORDER BY n.created_at DESC LIMIT $2 OFFSET $3;
