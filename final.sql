drop database if exists deliveryManagement;
create database deliveryManagement;
use deliveryManagement;

create table Shippers(
shipper_id int primary key,
full_name varchar(255) not null,
phone_number int unique,
license_type varchar(20) not null,
rating decimal(10,2)
);

create table vehicle_details (
vehicle_id int primary key,
shipper_id int ,
license_plate varchar(255) unique,
vehicle_type varchar(255) not null,
max_payload int check (max_payload >0 ),
foreign key (shipper_id) references Shippers
);

create table shipements(
shipment_id int  primary key,
product_name varchar(255) not null,
weight decimal(5,2) check(weight >0),
goods_value int check(good_values >0), 
status varchar(20)
);

create table delivery_order(
order_id int primary key,
shipment_id int,
shipper_id int,
order_date datetime default current_timestamp,
delivery_fee int,
status varchar(20) ,
foreign key (shipment_id) references shipements,
foreign key (shipper_id) references Shippers
);

create table delivery_log(
log_id int primary key,
order_id int,
current_location varchar(255) not null,
log_time datetime not null,
note text
);

-- phan 2 
-- cau 1
insert into Shippers(shipper_id	,full_name	,phone_number	,license_type	,rating) values 
(1,'Nguyen Van Anh' , 901234567,'C',4.8),
(2,'Tran Thi Binh' , 912345678 ,'A2',5),
(3,'Le Hoang Nam' , 983456789 ,'FC',4.2),
(4,'Pham Minh Duc' , 354567890 ,'B2',4.9),
(5,'Hoang Quoc Viet' , 775678901 ,'C',4.7);

insert into Vehicle_details(vehicle_id	,shipper_id	,license_plate	,vehicle_type	,max_payload) values 
(101 ,1 , '29C-123.45' , 'Truck'	,3500),
(102, 2 ,' 59A-888.88' , 'Motorbike',500),
(103, 3 , '15R-999.99',	'Container',	32000),
(104, 4 , '30F-111.22',	'Truck',	1500),
(105, 5 ,'43C-444.55',	'Truck',	5000);

insert into shipements (shipment_id,	product_name,	weight,	goods_value,status) values
(5001, 'Smart TV Samsung 55 inch',	25.5,	15000000,	'In Transit'),
(5002, 'XPS Laptop',	2	,35000000	,'Delivered'),
(5003, 'Industrial Air Compressor',	450	,12000000 ,'In Transit'),
(5004, 'Imported Fruit Boxes',	15	,2500000	,'Returned'),
(5005, 'LG Inverter Washing Machine	',70	,9500000	,'In Transit');


insert into delivery_order (order_id	,shipment_id,shipper_id	,order_date	,delivery_fee	,status) values 
 (9001,5001,1,'5/20/2024 8:00',	2000000,	'Processing'),
 (9002,5002,2,'5/20/2024 9:30',	3500000,	'Finished'),
(9003,5003,3,'5/20/2024 10:15',	2500000,    'Processing'),
 (9004,5004,5,'5/21/2024 7:00',	1500000,	'Finished'),
 (9005,5005,4,'5/21/2024 8:45',	2500000,'Pending');

 insert into delivery_log (log_id,	order_id,	current_location,	log_time,	note)values
(1, 9001, 'Main Warehouse - Hanoi',	'5/15/2024 8:15	', 'Departed'),
 (2, 9001, 'Phu Ly Toll Station',	'5/17/2024 10:00',	'In transit'),
 (3, 9002, 'District 1 - HCM',	'5/19/2024 10:30',	'Arrived'),
 (4, 9003, 'Pong Port',	'5/20/2024 11:00',	'Departed'),
(5, 9004, 'Return Warehouse - Da Nang',	'5/21/2024 14:00'	,'Returned');

-- cau 2
update deliver_order set delivery_fee =delivery_fee * '0.9%' where status = 'Finished ' and weight >100;

delete from delivery_log where date_format(log_time) > ' 17/05/2024';

-- phan 3 
-- cau 1 Liệt kê các thông tin phương tiện gồm license_plate, vehicle_type và max_payload của những phương tiện có trọng tải lớn hơn 5000 hoặc thuộc loại Container.
select license_plate, vehicle_type , max_payload from vehicle_details where max_payload > 5000 or vehicle_type = 'Container';

--   Câu 2 Liệt kê các thông tin tài xế gồm full_name và phone_number của những tài xế có điểm đánh giá nằm trong khoảng từ 4.5 đến 5.0 và số điện thoại bắt đầu bằng “090”.
select full_name , phone_number from Shippers where rating between 4.5 and 5.0 and phone_number like '90%';

--   Câu 3 Liệt kê các thông tin vận đơn gồm shipment_id, product_name và goods_value, trong đó danh sách được sắp xếp theo giá trị hàng hóa từ cao xuống thấp và chỉ hiển thị hai vận đơn ở trang thứ hai.
select shipment_id, product_name, goods_value from shipements where  goods_value desc and limit 2;

-- phan 4
-- cau 3  Liệt kê các thông tin tài xế gồm shipper_id, full_name và rating của những tài xế có điểm đánh giá bằng với điểm đánh giá cao nhất trong toàn bộ hệ thống.
select shipper_id, full_name,rating from shipements where rating > (select avg(rating) from shipements);