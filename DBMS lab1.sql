show databases;
create database insurance;
use insurance;
create table person(
	driver_id varchar(30),
    name varchar(30),
    address varchar(30),
    PRIMARY KEY (driver_id));
create table car(
	reg_num varchar(20),
    model varchar(20),
    year int,
    PRIMARY KEY(reg_num));
create table accident(
	 report_num int,
	 accident_date date,
	 location varchar(20),
     PRIMARY KEY (report_num));
create table owns(
	driver_id varchar(30),
    reg_num varchar(30),
    primary key(driver_id,reg_num),
	foreign key (driver_id) references person(driver_id), 
    foreign key (reg_num) references car(reg_num));
  create table participated(
	driver_id varchar(30),
    report_num int,
    amount int,
    primary key(driver_id,report_num),
    foreign key (driver_id) references person(driver_id),
    foreign key (report_num) references accident(report_num));
insert into person
values
('B01','Ram','Ram nagar'),
('B02','Raghu','srinivas nagar'),
('B03','Karthik','KR nagar'),
('B04','Madhu','krishna nagar'),
('B05','gopal','giri nagar');
insert into car
values
('KA001','Lancer',2001),
('KA002','indica',1998),
('KA003','Toyota',2004),
('KA004','Audi',2005),
('KA005','KIA',2002);
insert into accident
values
(11,'2003-01-01','Banglore'),
(12,'2004-02-02','Hyderabad'),
(13,'2005-08-09','Odhisha'),
(14,'2008-09-09','Banglore'),
(15,'2010-09-09','Bombay');
insert into owns
values
('B01','KA001'),
('B02','KA002'),
('B03','KA003'),
('B04','KA004'),
('B05','KA005');
insert into participated
values
('B01',11,20000),
('B02',12,22000),
('B03',13,34000),
('B04',14,90000),
('B05',15,25000);