CREATE DATABASE IF NOT EXISTS wspl_clients;
USE wspl_clients;

CREATE TABLE plans (
    id INT AUTO_INCREMENT PRIMARY KEY,
    plan_name VARCHAR(50) NOT NULL UNIQUE,
    price DECIMAL(10,2) NOT NULL
);

CREATE TABLE clients (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(150) NOT NULL UNIQUE,
    city VARCHAR(60) NOT NULL,
    plan_id INT NOT NULL,
    status VARCHAR(20) NOT NULL DEFAULT 'active',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (plan_id) REFERENCES plans(id)
);

CREATE TABLE domains (
    id INT AUTO_INCREMENT PRIMARY KEY,
    client_id INT NOT NULL,
    domain_name VARCHAR(253) NOT NULL UNIQUE,
    expires_on DATE NOT NULL,
    FOREIGN KEY (client_id) REFERENCES clients(id)
);

INSERT INTO plans (plan_name, price) VALUES
('Starter', 199.00),
('Business', 499.00),
('Pro', 999.00);

INSERT INTO clients (name, email, city, plan_id) VALUES
('Kavya Textiles', 'info@kavyatextiles.in', 'Coimbatore', 2),
('Madurai Sweets', 'orders@maduraisweets.in', 'Madurai', 1),
('Priya Stores', 'contact@priyastores.in', 'Chennai', 1),
('Salem Traders', 'info@salemtraders.in', 'Salem', 3),
('Erode Exports', 'sales@erodeexports.in', 'Erode', 2);

INSERT INTO domains (client_id, domain_name, expires_on) VALUES
(1, 'kavyatextiles.in', '2027-12-31'),
(2, 'maduraisweets.in', '2027-11-30'),
(3, 'priyastores.in', '2027-10-31');