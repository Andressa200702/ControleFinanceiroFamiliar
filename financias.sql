create database horcrux3;
use horcrux3;

CREATE TABLE conta(
   id int auto_increment primary key,
   nome varchar(100) not null,
   email varchar(150) not null unique,
   senha varchar(32) not null,
   perfil varchar(12) not null,
   id_admin int null,
   
   foreign key (id_admin) references conta(id) on delete cascade
);

CREATE TABLE despesa(
   id int auto_increment primary key,
   id_admin int not null,
   descricao varchar(200) not null,
   valor decimal(10,2) not null,
   data date not null,
   tipo varchar(10) not null,
   
   foreign key (id_admin) references conta(id) on delete cascade
   
); 