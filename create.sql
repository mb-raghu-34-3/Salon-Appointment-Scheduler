create database salon;

\c salon;

create table customers (
  customer_id serial primary key,
  phone varchar unique,
  name varchar
);

create table services (
  service_id serial primary key,
  name varchar
);

create table appointments (
  appointment_id serial primary key,
  customer_id int references customers(customer_id),
  service_id int references services(service_id),
  time varchar
);


insert into services(name)
values
('Hair Cut'),
('Hair Wash'),
('Head Oiling');


-- drop database salon;