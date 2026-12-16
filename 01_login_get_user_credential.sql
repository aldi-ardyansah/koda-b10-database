-- $1 email. Verify the returned password hash in the application.
SELECT c.id credential_id, c.email, c.password password_hash, c.role,
       u.id user_id, u.name user_name, o.id officer_id, o.name officer_name,
       o.agency_id, o.division, ad.id admin_id, ad.name admin_name
FROM credentials c
LEFT JOIN users u ON u.credential_id=c.id
LEFT JOIN officers o ON o.credential_id=c.id
LEFT JOIN admins ad ON ad.credential_id=c.id
WHERE lower(c.email)=lower($1);
