
-- 1. Find active clients on the Business plan, newest first
SELECT c.id, c.name, c.email, c.city, c.created_at
FROM clients c
JOIN plans p ON c.plan_id = p.id
WHERE c.status = 'active'
AND p.plan_name = 'Business'
ORDER BY c.created_at DESC;


-- 2. Find all clients whose email ends with .in
SELECT id, name, email
FROM clients
WHERE email LIKE '%.in';


-- 3. Check client 3 before changing the email
SELECT id, name, email
FROM clients
WHERE id = 3;


-- 4. Update the email of client 3
UPDATE clients
SET email = 'accounts@priyastores.in'
WHERE id = 3;


-- 5. Check client 5 before soft-deleting
SELECT id, name, status
FROM clients
WHERE id = 5;


-- 6. Soft-delete client 5 by changing its status
UPDATE clients
SET status = 'inactive'
WHERE id = 5;
