/*

- Views são utilizadas para simplificar tabelas e limitar o acesso a informações nas tabelas
- São boas também para diminuir a complexidade das consultas para as pessoas no geral, não sendo necessário escrever muitas linhas de código
- Se comportam igual a uma tabela normal 

*/

USE loja_informatica;

-- View para simplificar a tabela cliente
CREATE VIEW cliente_simples AS
SELECT id_cliente, nome, email
FROM cliente;

-- Consultando a view
SELECT * FROM cliente_simples LIMIT 10;

-- Visualizar a estrutura da view - Diferença entre uma tabela e uma view 	
SHOW CREATE VIEW cliente_simples; # funciona  igual se o comando for SHOW CREATE TABLE
SHOW CREATE TABLE cliente; 

# Não mostra a diferença rea;
DESC cliente_simples;
DESC cliente;

-- Manipulação de dados das views

-- Atualizar a view
CREATE OR REPLACE VIEW cliente_simples AS # Substitui ou cria uma view chamada cliente_simples
SELECT id_cliente, nome, cidade
FROM cliente;

-- Deletar a view
DROP VIEW cliente_simples;

-- View para calcular o total de pedidos feitos por cada cliente
CREATE OR REPLACE VIEW cliente_pedido_total AS 
SELECT c.nome, COUNT(pe.id_pedido) AS total_pedidos
FROM cliente c
LEFT JOIN pedido pe ON c.id_cliente = pe.id_cliente
GROUP BY c.nome ORDER BY total_pedidos DESC; 

SELECT * FROM cliente_pedido_total WHERE total_pedidos > 15;

-- View para listar detalhes do cliente e o total gasto
CREATE OR REPLACE VIEW cliente_gasto_total AS
SELECT c.nome, c.email, pe.id_pedido, SUM(p.preco * pe.quantidade) AS total_gasto
FROM cliente c
INNER JOIN pedido pe ON c.id_cliente = pe.id_cliente
INNER JOIN produto p ON pe.id_produto = p.id_produto
GROUP BY c.nome, c.email, id_pedido ORDER BY total_gasto DESC;

SELECT * FROM cliente_gasto_total;
SELECT * FROM pedido;

-- JOIN em uma view
SELECT cgt.*, data_pedido
FROM cliente_gasto_total cgt
INNER JOIN pedido pe ON cgt.id_pedido = pe.id_pedido;


/*

Boas práticas: 
	1. Utilizar as VIEWs para diminuir a complexidade da consulta 
    2. Útil para aprimorar a segurança dos dados, podendo ser utilizadas para ocultar dados pessoais
	3. Evitar views aninhadas, ou seja, views criadas a partir de outras views. O código pode ficar bagunçado
    4. Utilizar views apenas para consultas de dados
	
*/