CREATE DATABASE IF NOT EXISTS loja_informatica;

USE loja_informatica; 

CREATE TABLE IF NOT EXISTS cliente (
	id_cliente INT PRIMARY KEY, 
    nome VARCHAR (200),
    email VARCHAR (100),
    cidade VARCHAR(100)
);

CREATE TABLE IF NOT EXISTS produto (
	id_produto INT PRIMARY KEY, 
    nome VARCHAR (200),
    categoria VARCHAR (100),
    preco DECIMAL(10, 2)
);

CREATE TABLE IF NOT EXISTS pedido (
	id_pedido INT PRIMARY KEY, 
    id_cliente INT,
    id_produto INT,
    quantidade INT,
    data_pedido DATE,
    FOREIGN KEY (id_produto) REFERENCES produto (id_produto),
    FOREIGN KEY (id_cliente) REFERENCES cliente (id_cliente)
);

DROP TABLE pedido;

# Inserindo os dados importados das tabelas de backup nas tabelas criadas
INSERT INTO cliente SELECT * FROM backup_cliente;
INSERT INTO produto SELECT * FROM backup_produto;
INSERT INTO pedido 
	SELECT ï»¿ID_Pedido, id_cliente, id_produto, quantidade, STR_TO_DATE(data, '%d/%m/%Y') FROM backup_pedidos;

SELECT * FROM backup_pedidos;
SELECT * FROM pedido LIMIT 10;

# Tratando dados estranhoss
SET SQL_SAFE_UPDATES = 0;

SELECT * FROM cliente;
SELECT * FROM produto;
SELECT * FROM pedido;

UPDATE cliente 
SET nome = 'Patricia Nobre'
WHERE nome = 'PatrÃ­cia Nobre';

UPDATE cliente
SET email = 'patricia_nobre@exemplo.com'
WHERE email = 'patrÃ­cia_nobre@exemplo.com';

UPDATE cliente
SET cidade = 'São Paulo'
WHERE cidade = 'SÃ£o Paulo';

UPDATE cliente
SET cidade = 'Brasília'
WHERE cidade = 'BrasÃ­lia';

UPDATE produto 
SET nome = 'Memória RAM 16GB'
WHERE nome = 'MemÃ³ria RAM 16GB';

UPDATE produto 
SET nome = 'Mouse Óptico'
WHERE nome = 'Mouse Ã“ptico';

UPDATE produto 
SET nome = 'Teclado Mecânico'
WHERE nome = 'Teclado MecÃ¢nico';

UPDATE produto 
SET nome = 'Placa de Vídeo RTX 3080'
WHERE nome = 'Placa de VÃ­deo RTX 3080';

UPDATE produto 
SET nome = 'Placa-Mãe B450'
WHERE nome = 'Placa-MÃ£e B450';

UPDATE produto
SET categoria = 'Acessórios'
WHERE categoria = 'AcessÃ³rios';


