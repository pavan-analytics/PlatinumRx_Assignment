CREATE TABLE clinics (
  cid VARCHAR(20) PRIMARY KEY,
  clinic_name VARCHAR(150) NOT NULL,
  city VARCHAR(100),
  state VARCHAR(100),
  country VARCHAR(100)
);

INSERT INTO clinics (cid, clinic_name, city, state, country) VALUES
('C001','Wellness Hyderabad','Hyderabad','Telangana','India'),
('C002','LifeCare Chennai','Chennai','Tamil Nadu','India'),
('C003','HealthPoint Bangalore','Bangalore','Karnataka','India'),
('C004','Metro Clinic Mumbai','Mumbai','Maharashtra','India'),
('C005','Central Clinic Delhi','Delhi','Delhi','India'),
('C006','City Health Kolkata','Kolkata','West Bengal','India'),
('C007','Pune Care Center','Pune','Maharashtra','India');

select * from clinics;

CREATE TABLE customer (
  uid VARCHAR(20) PRIMARY KEY,
  name VARCHAR(150),
  mobile VARCHAR(20)
);

INSERT INTO customer (uid, name, mobile) VALUES
('U001','Jon Doe','9700000001'),
('U002','Jane Smith','9700000002'),
('U003','Rahul Gupta','9700000003'),
('U004','Priya Sharma','9700000004'),
('U005','Arun Kumar','9700000005'),
('U006','Anita Desai','9700000006'),
('U007','Vikram Rao','9700000007'),
('U008','Sneha Patel','9700000008'),
('U009','Amit Singh','9700000009'),
('U010','Kavita Mehra','9700000010'),
('U011','Rakesh Jain','9700000011'),
('U012','Meena Iyer','9700000012'),
('U013','Suresh B','9700000013'),
('U014','Nisha K','9700000014'),
('U015','Devansh P','9700000015');

select * from customer;

CREATE TABLE clinic_sales (
  oid VARCHAR(30) PRIMARY KEY,
  uid VARCHAR(20) REFERENCES customer(uid),
  cid VARCHAR(20) REFERENCES clinics(cid),
  amount NUMERIC(12,2),
  datetime TIMESTAMP,
  sales_channel VARCHAR(50)
);

INSERT INTO clinic_sales (oid, uid, cid, amount, datetime, sales_channel) VALUES
('O100','U001','C001',24999,'2021-09-23 12:03:22','online'),
('O101','U002','C001',1500,'2021-09-05 10:15:00','offline'),
('O102','U003','C002',3000,'2021-10-10 12:30:00','online'),
('O103','U004','C003',900,'2021-10-12 09:00:00','walk-in'),
('O104','U005','C004',12000,'2021-11-03 15:40:00','online'),
('O105','U006','C004',500,'2021-10-20 11:20:00','offline'),
('O106','U007','C005',700,'2021-09-11 16:00:00','walk-in'),
('O107','U008','C006',1300,'2021-09-18 09:30:00','online'),
('O108','U009','C007',2200,'2021-11-14 10:00:00','online'),
('O109','U010','C003',4500,'2021-10-28 14:15:00','referral'),
('O110','U011','C002',600,'2021-08-22 08:20:00','offline'),
('O111','U012','C001',250,'2021-09-12 19:10:00','walk-in'),
('O112','U013','C007',1800,'2021-09-30 10:00:00','online'),
('O113','U014','C005',4000,'2021-10-05 13:50:00','online'),
('O114','U015','C006',350,'2021-11-02 09:00:00','offline'),
('O115','U001','C001',3200,'2021-11-20 18:30:00','online'),
('O116','U004','C003',1200,'2021-11-25 12:00:00','walk-in'),
('O117','U002','C007',760,'2021-12-05 15:20:55','offline'),
('O118','U005','C004',980,'2021-08-29 17:30:00','online'),
('O119','U006','C002',1500,'2021-09-10 19:30:00','referral'),
('O120','U007','C005',2400,'2021-10-22 11:00:00','online'),
('O121','U008','C006',1100,'2021-10-18 09:45:00','online'),
('O122','U009','C004',5000,'2021-09-25 10:00:00','corporate'),
('O123','U010','C003',220,'2021-08-12 16:40:00','walk-in'),
('O124','U011','C002',1900,'2021-11-08 10:10:00','online'),
('O125','U012','C001',800,'2021-10-30 09:30:00','offline'),
('O126','U013','C007',3000,'2021-11-28 14:00:00','corporate'),
('O127','U014','C005',450,'2021-12-22 15:00:00','walk-in'),
('O128','U015','C004',220,'2021-10-02 15:00:00','online'),
('O129','U001','C001',1300,'2021-09-10 11:00:00','referral'),
('O130','U003','C002',2700,'2021-09-28 17:45:00','online');

select * from clinic_sales;

CREATE TABLE expenses (
  eid VARCHAR(30) PRIMARY KEY,
  cid VARCHAR(20) REFERENCES clinics(cid),
  description TEXT,
  amount NUMERIC(12,2),
  datetime TIMESTAMP
);

INSERT INTO expenses (eid, cid, description, amount, datetime) VALUES
('E200','C001','first-aid supplies',557,'2021-09-23 07:36:48'),
('E201','C002','staff salary',1200,'2021-09-05 09:00:00'),
('E202','C003','equipment maintenance',400,'2021-10-13 08:00:00'),
('E203','C004','utility bills',800,'2021-10-15 10:25:00'),
('E204','C005','cleaning and sanitation',250,'2021-09-12 14:00:00'),
('E205','C006','medical supplies',600,'2021-11-01 12:00:00'),
('E206','C007','rent',1500,'2021-09-20 09:00:00'),
('E207','C001','marketing',300,'2021-10-02 10:00:00'),
('E208','C002','consumables',150,'2021-11-05 10:00:00'),
('E209','C003','staff training',500,'2021-09-30 16:00:00'),
('E210','C004','repair',900,'2021-11-14 13:00:00'),
('E211','C005','utilities',200,'2021-10-22 12:30:00'),
('E212','C006','equipment',450,'2021-10-18 09:00:00'),
('E213','C007','advertising',120,'2021-11-28 09:00:00'),
('E214','C001','misc',100,'2021-12-01 08:00:00');

select * from expenses;