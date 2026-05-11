create database Container;

use Container;
-- cau 1
create table Category(
category_id varchar(10) primary key not null,
category_name varchar(100) not null unique,
description text
);

create table Product(
product_id varchar(10) primary key not null,
product_name varchar(150),
price decimal(50),
status varchar(50),
category_id varchar(10),

constraint fk_product_category
foreign key (category_id)
references category(category_id)
);

create table Orders(
oder_id int primary key not null auto_increment,
oder_date datetime,
total_amount decimal(15,2) not null,
customer_name varchar(100)
);

create table Order_detail(
detail_id int primary key not null auto_increment,
order_id int,
product_id varchar(10) not null,
quantity int not null,
subtotal decimal(12,2),

constraint fk_detail_order
foreign key (order_id)
references orders(order_id),

constraint fk_detail_product
foreign key (product_id)
references Product(product_id)
);
-- cau 2
insert into Category (category_id, category_name, description) values
('C01', 'Coffee', 'All types of coffee beans and brews'),
('C02', 'Tea & Fruit', 'Fresh fruit juices and tea'),
('C03' , 'Bakery', 'cakes and pastries');

insert into Product (product_id, product_name, price, status, category_id) values
('P001', 'Espresso', '35000.00', 'Available', 'C01'),
('P002', 'Matcha Latte', '45000.00', 'Available', 'C02'),
('P003', 'Tiramisu', '55000.00', 'Available', 'C03'),
('P004', 'Cold Brew', '50000.00', 'Out of Stock', 'C01'),
('P005', 'Croissant', '30000.00', 'Available', 'C03');

insert into Oders (oder_id, oder_date, tatol_amount, customer_name) value
('1', '2025-01-01 08:30:00', '80000.00', 'Mr.An'),
('2', '2025-01-01 09:15:00', '45000.00', 'Ms.Hoa'),
('3', '2025-01-02 14:00:00', '140000.00', 'Mr.Binh'),
('4', '2025-01-03 10:00:00', '35000.00', 'anonymous'),
('5', '2025-01-03 11:20:00', '90000.00', 'Ms.Lan');


insert into Oder_detail (detail_id, order_id, product_id, quantity, subtotal) values
('1', '1', 'P001', '1', '35000.00'),
('2', '1', 'P004', '1', '50000.00'),
('3', '3', 'P002', '3', '135000.00'),
('4', '3', 'P001', '2', '700000.00'),
('5', '5', 'P003', '2', '110000.00');
-- cau 3
update Product 
set status = 'Available'
where product_name = 'Cold Brew';
-- cau 4
update Product
set price = price * 1.10
where category_id = 'C03';
-- cau 5
delete from order_detail
where quantity = 0
or total_detail < 50000;
-- cau 6
select product_id, product_name, price
from Product
where price >= 40000
and status = 'Available';
-- cau 7
select order_id, order_date, customer_name
from Orders
where customer_name  like 'M%';
-- cau 8
select product_name, price
from Product
order by price desc;
-- cau 9
select *
from Orders
order by order_date desc
limit 3;
-- 10
select *
from Product
limit 2, 3;
-- cau 11
select p.product_name, p.price, c.category_name
from Product p
join category C
on c.category_id = c.category_id;
-- cau 12
select c.cetegory_name, p.product_name
from Category C
left join Product p
on c.cetegory_id = p.product_id;


