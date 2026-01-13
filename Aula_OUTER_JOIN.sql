/* 
OUTER JOIN ou
LEFT/RIGHT JOIN - Busca todos os registros de uma das tabelas, independente de correspondência

*/

USE loja_informatica;

-- LEFT OUTER JOIN: Coleta todos os dados da tabela A, mesmo sem correspondência exata -- MAIS UTILIZADO
SELECT c.nome, pe.id_pedido
FROM cliente c # Tabela A - Sendo usada
LEFT JOIN pedido pe # Tabela B
	ON c.id_cliente = pe.id_cliente;
    
-- RIGHT OUTER JOIN: Coleta todos os dados da tabela B mesmo sem correspondência exata
SELECT c.nome, pe.id_pedido
FROM cliente c # Tabela A
RIGHT JOIN pedido pe # Tabela B - Sendo usada
	ON c.id_cliente = pe.id_cliente;
    
# Exemplo 2 - LEFT JOIN
# Visualizando apenas clientes que não fizeram nenhum pedido
SELECT c.nome, pe.id_pedido
FROM cliente c # Tabela A - Sendo usada
LEFT JOIN pedido pe # Tabela B  
	ON c.id_cliente = pe.id_cliente
WHERE pe.id_pedido IS NULL;
    
# Selecionando tudo
SELECT c.*, pe.*
FROM cliente c 
LEFT JOIN pedido pe 
	ON c.id_cliente = pe.id_cliente 
WHERE pe.id_cliente IS NULL;

# Verificando se todos os pedidos possuem um cliente associado
SELECT c.*, pe.*
FROM cliente c 
RIGHT JOIN pedido pe # Tabela sendo utilizada
	ON c.id_cliente = pe.id_cliente 
WHERE pe.id_cliente IS NULL;

# Exemplo 3 - LEFT JOIN
# Visualizando todos os clientes, com pedidos e produto, incluindo aqueles clientes que não fizeram nenhum pedido
SELECT c.nome, pe.id_pedido, p.nome AS produto
FROM cliente c 
LEFT JOIN pedido pe ON c.id_cliente = pe.id_cliente
LEFT JOIN produto p ON pe.id_produto = p.id_produto;

-- Exercicio de JOIN
# Objetivo: Calcular o gasto total por cada cliente em seus pedidos
SELECT cliente.nome, SUM(produto.preco * pedido.quantidade) AS total_gasto
FROM cliente
INNER JOIN pedido ON cliente.id_cliente = pedido.id_cliente
INNER JOIN produto ON pedido.id_produto = produto.id_produto
GROUP BY cliente.nome ORDER BY total_gasto DESC;

# Objetivo: Visualizar os clientes que não gastaram nada
SELECT c.nome, SUM(p.preco * pe.quantidade) AS total_gasto
FROM cliente c
LEFT JOIN pedido pe ON c.id_cliente = pe.id_cliente
LEFT JOIN produto p ON pe.id_produto = p.id_produto
WHERE p.preco IS NULL
GROUP BY c.nome ORDER BY total_gasto DESC;


/* 

Boas práticas
	1. Quando você quer todos os registros de uma tabela e as correspondências da outra tabela
    2. Dar preferência por LEFT JOIN pela facilidade na leitura
    3. Pensar em como tratar os dados nulos das tabelas

*/
