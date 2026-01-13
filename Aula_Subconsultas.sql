USE loja_informatica;

SELECT * FROM PRODUTO;

-- Subconsulta WHERE - Funciona como um filtro da consulta

# Clientes que fizeram ao menos 1 pedido
SELECT nome 
FROM cliente
WHERE id_cliente IN (SELECT id_cliente FROM pedido);
# Onde id_cliente "corresponde" aos registros de  id_cliente da tabela pedido

# Forma com INNER JOIN - repete os registros apenas 	| 	JOIN é mais performático do que as Subconsultas
SELECT c.nome
FROM cliente c
JOIN pedido pe ON c.id_cliente = pe.id_cliente;

# Seleciona o nome e e-mail do cliente onde o pedido possui + de 5 unidades compradas
SELECT nome, email
FROM cliente
WHERE id_cliente IN (SELECT id_cliente FROM pedido WHERE quantidade > 5);

-- SUBCONSULTAS COM SELECT - Campo personalizado

# Quantidade de pedidos por cliente
SELECT nome,
	(SELECT COUNT(*) FROM pedido WHERE pedido.id_cliente = cliente.id_cliente) AS total_pedidos
FROM cliente;

SELECT c.nome, c.email,
	(SELECT SUM(pe.quantidade * pr.preco)
    FROM pedido pe
    JOIN produto pr ON pe.id_produto = pr.id_produto
    WHERE pe.id_cliente = c.id_cliente) AS total_pedido
FROM cliente c ORDER BY total_pedido DESC;

-- SUBCONSULTA COM HAVING - Condição para filtrar uma agregação

# Filtrando as categórias que estão acima da média de preço da loja
SELECT categoria, AVG(preco) AS media_preco # tira a média de preço de cada categória 
FROM produto
GROUP BY categoria
HAVING AVG(preco) > (SELECT AVG(preco) FROM produto); # verifica se o produto está acima da média de todos os produtos

-- SUBCONSULTA COM FROM

# Seleciona o total de pedidos e a quantidade de produtos comprados por cliente
SELECT cl.nome, pedidos_agregados.total_pedidos, pedidos_agregados.soma_quantidade
FROM cliente cl
INNER JOIN ( 
	SELECT id_cliente, COUNT(*) AS total_pedidos, SUM(quantidade) AS soma_quantidade # cria uma tabela paralela pro JOIN
    FROM pedido
    GROUP BY id_cliente
) AS pedidos_agregados ON cl.id_cliente = pedidos_agregados.id_cliente;

-- SUBCONSULTA COM ORDER BY - afeta apenas a ordenação da tabela
SELECT c.nome, c.email
FROM cliente c
ORDER BY (
	SELECT SUM(pe.quantidade * pr.preco) # variável que o ORDER BY classifica
    FROM pedido pe INNER JOIN produto pr ON pe.id_produto = pr.id_produto # id_produto corresponde em ambas tabelas
    WHERE pe.id_cliente = c.id_cliente # filtra os dados, selecionando apenas os id_clientes presentes na tabela pedido
) DESC;

/* 

Boas práticas
	1. Usar apenas quando não é possível resolver o problema com apenas uma consulta
	2. É interessante também usar para simplificar a lógica do código e facilitar a leitura
    3. Dar preferência ao JOIN caso seja possível - mais performático do que as subconsultas
    
*/
