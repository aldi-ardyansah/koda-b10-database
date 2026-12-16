-- $1 report_id, $2 category_id, $3 agency_id, $4 officer_id,
-- $5 title, $6 description, $7 district, $8 place, $9 address,
-- $10 point text '(x,y)', $11 priority, $12 sla_hours, $13 due_at,
-- $14 report_status. Insert activity_history in same transaction.
UPDATE reports SET category_id=$2,agency_id=$3,officer_id=$4,title=$5,
 description=$6,district=$7,place=$8,address=$9,coordinates=$10::point,
 priority=$11,sla_hours=$12,due_at=$13,status=$14,updated_at=CURRENT_TIMESTAMP
WHERE id=$1 RETURNING id,reference,status,updated_at;
