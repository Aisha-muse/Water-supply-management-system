CREATE DATABASE Water_Supply_DB;

USE Water_Supply_DB;
GO


-- Customers Table

create table Customerss
(
    customerId int identity(1,1) primary key,
    fullName varchar(100) not null,
    phone varchar(20) not null,
    address varchar(200) not null
);



--waterUsage
create table WaterUsagee
(
    usageId int identity(1,1) primary key,
    customerId int not null,
    readingDate date not null,
    unitsConsumed decimal(10,2) not null,
    foreign key (customerId) references Customerss(customerId)
);



--payments table

create table Paymentss
(
    paymentId int identity(1,1) primary key,
    customerId int not null,
    amountPaid decimal(10,2) not null,
    paymentDate date not null,
    foreign key (customerId) references Customerss(customerId)
);

--insert to customers
insert into Customerss
values
('Ahmed Ali','0612345678','Mogadishu'),
('Asha Hassan','0619876543','Hodan'),
('Mohamed Yusuf','0611122334','Waberi');


--insrt to waterUsage

insert into WaterUsagee
values
(1,'2026-06-01',120),
(2,'2026-06-01',95),
(3,'2026-06-01',140);

--insert to payments

insert into Paymentss
values
(1,25,'2026-06-06'),
(2,20,'2026-06-06');

select * from Customerss;
select * from WaterUsagee;
select * from Paymentss;