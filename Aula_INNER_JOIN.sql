/* 

INNER JOIN - Busca apartir de uma coluna com correspondência igual em duas tabelas diferentes

*/

USE loja_informatica;

DESC cliente;
DESC pedido;

-- INNER JOIN entre cliente e pedido
SELECT cliente.nome, cliente.email, pedido.id_pedido
FROM cliente
INNER JOIN pedido # Não é necessário escrever o INNER mas é uma boa prática
ON cliente.id_cliente = pedido.id_cliente; # Parte onde identifica a correspondência 

-- Entre pedido e produto
SELECT pedido.id_pedido, produto.nome, produto.preco, pedido.quantidade
FROM pedido
INNER JOIN produto
ON pedido.id_produto = produto.id_produto;

-- Entre cliente, pedido e produto
# Usando o ALIAS (AS) para melhorar a visualização
SELECT cliente.nome AS cliente, produto.nome AS produto, produto.preco, pedido.quantidade, pedido.data_pedido
FROM cliente
INNER JOIN pedido ON cliente.id_cliente = pedido.id_cliente
INNER JOIN produto ON pedido.id_produto = produto.id_produto;


-- ALIAS (AS) para tabelas
SELECT c.nome AS cliente, p.nome AS produto, p.preco, pe.quantidade, pe.data_pedido
FROM cliente c
INNER JOIN pedido pe ON c.id_cliente = pe.id_cliente
INNER JOIN produto p ON pe.id_produto = p.id_produto;

# Exemplo de um comando completo
SELECT c.nome AS cliente, p.nome AS produto, p.preco, pe.quantidade, pe.data_pedido
FROM cliente c
INNER JOIN pedido pe ON c.id_cliente = pe.id_cliente
INNER JOIN produto p ON pe.id_produto = p.id_produto
WHERE p.preco > 1000
GROUP BY c.nome, p.nome, p.preco, pe.quantidade, pe.data_pedido
ORDER BY pe.quantidade DESC;

/* 

Boas práticas

1. Evitar usar o ON em colunas que não utilizam a FOREIGN KEY
2. Utilizar o ALIAS para facilitar a leitura do JOIN

*/