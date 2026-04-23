create database BookStoreDB;

use BookStoreDB;

create table Categories (
	category_id int primary key auto_increment,
    category_name varchar(100) not null,
    description varchar(255)
);

create table Books (
	book_id int primary key auto_increment,
    title varchar(150) not null,
    book_status int default 1,
    publish_date date,
    price decimal(10,2),
    category_id int not null,
    foreign key (category_id) references Categories(category_id)
);

create table BookOrder (
	order_id int primary key auto_increment,
    customer_name varchar(100) not null,
    book_id int not null,
    foreign key (book_id) references Books(book_id),
    order_date date default (current_date()),
    delivery_date date
);

alter table Books 
add author_name varchar(100) not null;

alter table BookOrder
modify column customer_name varchar(200);

alter table BookOrder
add constraint delivery_date_check 
check (delivery_date >= order_date);

insert into Categories(category_name, description)
values	('IT & Tech', 'Sách lập trình'),
		('Business','Sách kinh doanh'),
        ('Novel','Tiểu thuyết');

insert into Books(title,book_status,publish_date,price,category_id,author_name)
values	('Clean Code',1,'2020-05-10',500000,1,'Robert C.Martin'),
		('Đắc Nhân Tâm',0,'2018-08-20',150000,2,'Dale Carnegie'),
		('JavaScript Nâng cao',1,'2023-01-15',350000,1,'Kyle Simpson'),
		('Nhà Gỉa Kim',0,'2015-11-25',120000,3,'Paulo Coelho');
        
insert into BookOrder(order_id,customer_name,book_id,order_date,delivery_date)
values	(101,'Nguyen Hai Nam',1,'2025-01-10','2025-01-15'),
		(102,'Tran Bao Ngoc',3,'2025-02-05','2025-02-10'),
        (103,'Le Hoang Yen',4,'2025-03-12',NULL);

set sql_safe_updates = 0;
update Books
set price = price + 50000
where category_id = 1;

update BookOrder 
set delivery_date = '2025-12-31'
where delivery_date = NULL;

delete from BookOrder 
where order_date < '2025-02-01';

select 
    title, 
    author_name, 
    case 
        when book_status = 1 then 'Còn hàng' 
        when book_status = 0 then 'Hết hàng' 
        else 'Không xác định' 
    end as status_name
from Books;

select 
	upper(title) as title_upper,
    year(curdate()) - year(publish_date) as years_published
from Books;

select b.title, b.price, c.category_name
from Books b
inner join Categories c 
ON b.category_id = c.category_id;

select title, price
from Books
order by price DESC
limit 2;

select c.category_name, COUNT(b.book_id) as total_books
from Books b
join Categories c 
on b.category_id = c.category_id
group by c.category_name
having COUNT(b.book_id) >= 2;

select title, price
from Books
where price > (
	select avg(price) 
    from Books
);

select *
from Books
where book_id in (
	select distinct book_id 
    from BookOrder
);

select b1.title, b1.price, b1.category_id
from Books b1
where b1.price = (
    select MAX(b2.price)
    from Books b2
    where b2.category_id = b1.category_id
);