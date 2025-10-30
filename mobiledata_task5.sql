CREATE TABLE Cell_Phones (
    imei_id VARCHAR(20) PRIMARY KEY,
    model_name VARCHAR(100) NOT NULL,
    storage_gb INT
);


INSERT INTO Cell_Phones VALUES
('100000001000001', 'Nova X Pro', 256),
('100000001000002', 'Mini Z Fold', 512),
('100000001000003', 'Pixelate 9', 128),
('100000001000004', 'Flip Pro Max', 512),
('100000001000005', 'Budget Lite', 64),
('100000001000006', 'Unsold Model', 128); 

SELECT * FROM Cell_Phones;


CREATE TABLE Service_Plans (
    plan_id INT PRIMARY KEY,
    customer_name VARCHAR(100) NOT NULL,
    plan_type VARCHAR(50),
    imei_id VARCHAR(20) 
);


INSERT INTO Service_Plans VALUES
(5001, 'Alice Smith', 'Unlimited Data', '100000001000001'),
(5002, 'Bob Johnson', 'Family Share', '100000001000002'),
(5003, 'Charlie Brown', 'Basic Talk', '100000001000003'),
(5004, 'David Lee', 'Unlimited Data', '100000001000004'),
(5005, 'Eve Taylor', 'Family Share', '100000001000002'), 
(5006, 'Frank White', 'Corporate Plan', '999999999999999'), 
(5007, 'Grace Hall', 'Tablet Only', NULL);                  
SELECT * FROM Service_Plans;



-- INNER JOIN
SELECT
    p.model_name,
    s.customer_name,
    s.plan_type
FROM Cell_Phones AS p
INNER JOIN Service_Plans AS s
ON p.imei_id = s.imei_id;

-- LEFT JOIN
SELECT
    p.model_name,
    p.storage_gb,
    s.customer_name
FROM Cell_Phones AS p
LEFT JOIN Service_Plans AS s
ON p.imei_id = s.imei_id;

-- RIGHT JOIN
SELECT
    p.model_name,
    s.customer_name,
    s.plan_id
FROM Cell_Phones AS p
RIGHT JOIN Service_Plans AS s
ON p.imei_id = s.imei_id;

-- FULL JOIN
SELECT
    p.model_name,
    s.customer_name,
    s.plan_type
FROM Cell_Phones AS p
FULL JOIN Service_Plans AS s
ON p.imei_id = s.imei_id;