-- $1 user_id, $2 category_id, $3 agency_id, $4 officer_id,
-- $5 reference, $6 title, $7 description, $8 district, $9 place,
-- $10 address, $11 point text '(x,y)', $12 anonymous,
-- $13 notification_email, $14 notification_sms, $15 priority,
-- $16 sla_hours, $17 due_at. Attachments are inserted separately.
INSERT INTO reports(user_id,category_id,agency_id,officer_id,reference,title,
 description,district,place,address,coordinates,anonymous,notification_email,
 notification_sms,status,priority,sla_hours,due_at)
VALUES($1,$2,$3,$4,$5,$6,$7,$8,$9,$10,$11::point,$12,$13,$14,
 'submitted',$15,$16,$17)
RETURNING id,reference,status,created_at;
