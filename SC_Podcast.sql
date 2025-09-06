-- CREAR BBDD Y TABLAS

create database if not exists podcast;
use podcast;

create table user_podcast(
id int not null auto_increment primary key,
name varchar(100) not null,
email varchar(150) not null
)

create table podcast(
id int not null auto_increment primary key,
title varchar(150) not null,
author varchar (150) not null
)

alter table podcast
add duration int not null;

create table donwloads(
id int not null auto_increment primary key,
user_id int not null,
podcast_id int not null,
donwload_date datetime default CURRENT_TIMESTAMP(),
foreign key (user_id) references user_podcast(id),
foreign key (podcast_id) references podcast(id)
)


-- DATOS

insert into user_podcast (name, email) values 
("Jose Antonio Gómez", "josan@mail.com"),
("Mari Carmen Sánchez", "mari@mail.com"),
("Pedro López", "pelo@mail.com"),
("Ana María Ruiz", "maru@mail.com")

insert into user_podcast (name, email) values
("Marta Gil", "gil@mail.com"),
("Josefa Pérez", "jope@mail.com"),
("Alonso de las Heras", "alhe@gmail.com")


insert into podcast (title, author, duration) values
("La Órbita de Endor", "Antonio Runa", 4),
("Terrores Nocturnos", "Emma Entrena y Silvia Ortiz", 1),
("Ladies of the Lore", "India", 1)


insert into donwloads (podcast_id,user_id) values
(2,5),
(3,4),
(1,7),
(3,1),
(2,3),
(1,2),
(3,6),
(3,5),
(1,4)


-- CONSULTAS


select u.name, p.title, p.author, d.donwload_date
from donwloads d
join user_podcast u on d.user_id = u.id
join podcast p on d.podcast_id = p.id
where u.email = 'mari@mail.com'
order by d.donwload_date desc;


select u.name, u.email, p.title, p.author, p.duration, d.donwload_date
from donwloads d
join user_podcast u on d.user_id = u.id
join podcast p on d.podcast_id = p.id
order by d.donwload_date desc, u.name;

select p.title, count(*) as total
from donwloads d
join podcast p on p.id = d.podcast_id
group by p.id
order by total desc, p.title;


select p.title, u.name, u.email, d.donwload_date
from donwloads d
join user_podcast u on d.user_id = u.id
join podcast p on p.id = d.podcast_id
where p.title = 'La Órbita de Endor'
order by d.donwload_date desc;





