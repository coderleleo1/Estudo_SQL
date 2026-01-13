CREATE DATABASE informatica;
USE informatica;
CREATE TABLE clientes(
	id int,
    nome varchar(50)
);
SHOW TABLES;

ALTER TABLE clientes ADD data_nascimento date;

DROP TABLE clientes;