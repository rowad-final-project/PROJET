create table shelf (
shelf_id int primary key,
shelf_number int,
current_product nvarchar(500) ,
date date,
time timestamp,
product_id int foreign key references products(product_id)
) ;


create table shelf_rfid (
shelf_id int foreign key references shelf (shelf_id),
rfid_tags nvarchar(50 )
primary key (shelf_id ,rfid_tags) 

);

create table customer (
user_id int primary key ,
user_name nvarchar(50) ,
user_email nvarchar(100) ,
password_hash nvarchar(200),
time timestamp ,
date date );


create table band (
band_name nvarchar(50) primary key,
band_status nvarchar(50),
band_barcode nvarchar(200)

);
 
 create table cart(
 cart_name nvarchar(50) primary key,
cart_status nvarchar(50),
cart_barcode nvarchar(200)
 
 );

 create table worker (
 worker_id int primary key,
 worker_name nvarchar(50),
 worker_email nvarchar(150),
 worker_password nvarchar(200),
 salary int 
 );


 

 create table shopping_session(
 session_id int primary key ,
 start_time time ,
 end_time  time,
 status nvarchar(50) ,
 user_id int foreign key references customer (user_id)
 
 );


 create table orders (
 order_id int primary key,
 payment_method nvarchar(50),
 date date,
 time time,
 session_id int foreign key references shopping_session (session_id)
 );

 -------------------------------------------------------------
 -------------------------------------------------------------------------
 ------------------------------------------------------------------------



create table user_details (
product_id int foreign key references products (product_id),
user_id int foreign key references customer(user_id) ,
purchase_count int ,
last_purchase_at time,
primary key (product_id , user_id)
);
 
 
 create table order_details (
 product_id int foreign key references products (product_id) ,
 order_id int foreign key references customer (user_id) ,
 quantity int ,
 unit_price float,
 primary key (product_id , order_id)
 );


 create table cart_details(
 session_id int foreign key references shopping_session (session_id) ,
 cart_name nvarchar(50) foreign key references cart (cart_name),
 primary key (session_id , cart_name )
 
 );


 create table band_details(
 session_id int foreign key references shopping_session (session_id) ,
 band_name nvarchar(50) foreign key references band (band_name),
 primary key (session_id , band_name )
 
 );


 create table shelf_details (
 worker_id int foreign key references worker (worker_id),
 shelf_id int foreign key references shelf (shelf_id)
 primary key (worker_id , shelf_id)
 );



 -------------------------------------------------------------------------
 alter table products add barcode nvarchar(50) ;
 alter table products add date date ;
 alter table products add time time ;


 select * from products

 BACKUP DATABASE Cartex
TO DISK = 'D:\Cartex_Backup\Cartex.bak'
WITH FORMAT;