CREATE TABLE users (
    user_id VARCHAR(20) PRIMARY KEY,
    name VARCHAR(100),
    phone_number VARCHAR(20),
    mail_id VARCHAR(100),
    billing_address VARCHAR(200)
);

INSERT INTO users VALUES
('U01', 'Sravan', '9000554321', 'sravan@gmail.com', 'Hyderabad'),
('U02', 'Manoj', '9000523421', 'manoj@gmail.com', 'Hyderabad'),
('U03', 'Kiran', '9000123456', 'kiran@gmail.com', 'Chennai'),
('U04', 'Vimal', '9000654321', 'vimal@gmail.com', 'Bangalore');

INSERT INTO users VALUES
('U05', 'Rahul', '9000456123', 'rahul@gmail.com', 'Delhi'),
('U06', 'Arjun', '9000789123', 'arjun@gmail.com', 'Mumbai'),
('U07', 'Suresh', '9000876543', 'suresh@gmail.com', 'Chennai'),
('U08', 'Mahesh', '9000345678', 'mahesh@gmail.com', 'Hyderabad'),
('U09', 'Rohit', '9000123987', 'rohit@gmail.com', 'Pune'),
('U10', 'Lokesh', '9000765432', 'lokesh@gmail.com', 'Bangalore'),
('U11', 'Pawan', '9000567812', 'pawan@gmail.com', 'Delhi'),
('U12', 'Tarun', '9000967456', 'tarun@gmail.com', 'Mumbai'),
('U13', 'Rakesh', '9000123345', 'rakesh@gmail.com', 'Chennai'),
('U14', 'Sanjay', '9000789456', 'sanjay@gmail.com', 'Bangalore'),
('U15', 'Venkat', '9000654987', 'venkat@gmail.com', 'Hyderabad');

select * from users;


CREATE TABLE bookings (
    booking_id VARCHAR(20) PRIMARY KEY,
    booking_date TIMESTAMP,
    room_no VARCHAR(20),
    user_id VARCHAR(20),
    FOREIGN KEY (user_id) REFERENCES users(user_id)
);


INSERT INTO bookings VALUES
('B01', '2021-09-23 07:36:48', '101', 'U01'),
('B02', '2021-09-25 10:22:31', '102', 'U02'),
('B03', '2021-10-02 14:15:20', '103', 'U01'),
('B04', '2021-10-15 09:11:45', '104', 'U03'),
('B05', '2021-11-05 18:45:03', '105', 'U04'),
('B06', '2021-08-12 16:25:18', '106', 'U05'),
('B07', '2021-09-18 11:05:22', '107', 'U06'),
('B08', '2021-10-20 08:40:12', '108', 'U07'),
('B09', '2021-11-25 12:55:30', '109', 'U08'),
('B10', '2021-12-05 15:20:55', '110', 'U09'),
('B11', '2021-08-29 17:30:00', '201', 'U10'),
('B12', '2021-09-10 19:10:50', '202', 'U11'),
('B13', '2021-10-28 09:09:09', '203', 'U12'),
('B14', '2021-11-14 20:33:33', '204', 'U13'),
('B15', '2021-12-22 14:44:44', '205', 'U14');

select * from bookings;


CREATE TABLE items (
    item_id VARCHAR(20) PRIMARY KEY,
    item_name VARCHAR(200),
    item_rate DECIMAL(10,2)
);

INSERT INTO items VALUES
('I01', 'Water Bottle', 20),
('I02', 'Chips', 30),
('I03', 'Cold Drink', 40),
('I04', 'Chocolate', 25),
('I05', 'Sandwich', 80),
('I06', 'Coffee', 50),
('I07', 'Tea', 30),
('I08', 'Biscuits', 20),
('I09', 'Fruit Bowl', 60),
('I10', 'Cake Slice', 90),
('I11', 'Noodles', 120),
('I12', 'Pasta', 150),
('I13', 'Soda', 35),
('I14', 'Juice', 45),
('I15', 'Ice Cream', 70),
('I16', 'Salad', 110),
('I17', 'Omelette', 55),
('I18', 'Milkshake', 85),
('I19', 'Burger', 180),
('I20', 'Pizza Slice', 200);


select * from items;

CREATE TABLE booking_commercials (
    id VARCHAR(20) PRIMARY KEY,
    booking_id VARCHAR(20),
    bill_id VARCHAR(20),
    bill_date TIMESTAMP,
    item_id VARCHAR(20),
    item_quantity DECIMAL(10,3),
    FOREIGN KEY (booking_id) REFERENCES bookings(booking_id),
    FOREIGN KEY (item_id) REFERENCES items(item_id)
);


INSERT INTO booking_commercials VALUES
('BC01','B01','BL01','2021-09-23 08:00:00','I01',2),
('BC02','B01','BL01','2021-09-23 08:00:00','I02',1),
('BC03','B02','BL02','2021-09-25 10:45:00','I03',3),
('BC04','B03','BL03','2021-10-02 15:00:00','I04',4),
('BC05','B04','BL04','2021-10-15 10:25:00','I01',5),
('BC06','B05','BL05','2021-11-05 19:00:00','I03',2),
('BC07','B05','BL05','2021-11-05 19:00:00','I04',3),
('BC08','B06','BL06','2021-08-12 16:40:00','I05',1),
('BC09','B06','BL06','2021-08-12 16:40:00','I06',2),
('BC10','B07','BL07','2021-09-18 11:30:00','I07',3),
('BC11','B07','BL07','2021-09-18 11:30:00','I02',1),
('BC12','B08','BL08','2021-10-20 09:00:00','I08',4),
('BC13','B08','BL08','2021-10-20 09:00:00','I09',1),
('BC14','B09','BL09','2021-11-25 13:10:00','I10',2),
('BC15','B09','BL09','2021-11-25 13:10:00','I11',1),
('BC16','B10','BL10','2021-12-05 16:00:00','I12',1),
('BC17','B10','BL10','2021-12-05 16:00:00','I14',2),
('BC18','B11','BL11','2021-08-29 18:00:00','I13',3),
('BC19','B11','BL11','2021-08-29 18:00:00','I15',1),
('BC20','B12','BL12','2021-09-10 19:30:00','I16',2),
('BC21','B12','BL12','2021-09-10 19:30:00','I01',1),
('BC22','B13','BL13','2021-10-28 09:30:00','I17',2),
('BC23','B13','BL13','2021-10-28 09:30:00','I03',1),
('BC24','B14','BL14','2021-11-14 21:00:00','I18',1),
('BC25','B14','BL14','2021-11-14 21:00:00','I19',1),
('BC26','B15','BL15','2021-12-22 15:00:00','I20',1),
('BC27','B15','BL15','2021-12-22 15:00:00','I06',2),
('BC28','B01','BL01','2021-09-23 08:00:00','I07',1),
('BC29','B02','BL02','2021-09-25 10:45:00','I02',2),
('BC30','B03','BL03','2021-10-02 15:00:00','I06',1),
('BC31','B04','BL04','2021-10-15 10:25:00','I10',1),
('BC32','B05','BL05','2021-11-05 19:00:00','I05',1),
('BC33','B06','BL06','2021-08-12 16:40:00','I11',1),
('BC34','B07','BL07','2021-09-18 11:30:00','I14',2),
('BC35','B08','BL08','2021-10-20 09:00:00','I01',3),
('BC36','B09','BL09','2021-11-25 13:10:00','I12',1),
('BC37','B10','BL10','2021-12-05 16:00:00','I05',2),
('BC38','B11','BL11','2021-08-29 18:00:00','I20',1),
('BC39','B12','BL12','2021-09-10 19:30:00','I03',2),
('BC40','B13','BL13','2021-10-28 09:30:00','I06',1);
('BC41','B03','BL03','2021-10-02 15:00:00','I20',4),  
('BC42','B03','BL03','2021-10-02 15:00:00','I19',3), 
('BC43','B04','BL04','2021-10-15 10:25:00','I12',5), 
('BC44','B04','BL04','2021-10-15 10:25:00','I20',3); 


select * from booking_commercials;

