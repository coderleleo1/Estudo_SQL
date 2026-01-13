USE restaurante;

SELECT * FROM produtos;
SELECT * FROM info_produtos;
SELECT * FROM pedidos;
SELECT * FROM clientes;
SELECT * FROM funcionarios;

SELECT p.id_produto, p.nome, p.descricao, info_p.ingredientes
FROM produtos p
INNER JOIN info_produtos info_p 
ON p.id_produto = info_p.id_produto;

SELECT pe.id_pedido, pe.quantidade, pe.data_pedido, cli.nome, cli.email
FROM pedidos pe
INNER JOIN clientes cli
ON pe.id_cliente = cli.id_cliente;

SELECT pe.id_pedido, pe.quantidade, pe.data_pedido, cli.nome, cli.email, fun.nome
FROM pedidos pe
INNER JOIN clientes cli
ON pe.id_cliente = cli.id_cliente
INNER JOIN funcionarios fun
ON pe.id_funcionario = fun.id_funcionario;

SELECT pe.id_pedido, pe.quantidade, pe.data_pedido, cli.nome AS nome_cliente, cli.email, fun.nome AS funcionario, p.nome AS produto, p.preco
FROM pedidos pe
INNER JOIN clientes cli
ON pe.id_cliente = cli.id_cliente
INNER JOIN funcionarios fun
ON pe.id_funcionario = fun.id_funcionario
INNER JOIN produtos p 
ON pe.id_produto = p.id_produto;

# Clientes com pedidos em status pendente
SELECT cli.nome, pe.status_pedido, pe.id_pedido
FROM pedidos pe
INNER JOIN clientes cli
ON pe.id_cliente = cli.id_cliente
WHERE pe.status_pedido = "Pendente"
ORDER BY pe.id_pedido DESC;

# Clientes sem pedido
SELECT cli.nome, pe.id_pedido
FROM clientes cli
LEFT JOIN pedidos pe ON cli.id_cliente = pe.id_cliente
WHERE pe.id_pedido IS NULL;

# Total de pedidos de cada cliente
SELECT cli.nome, COUNT(pe.id_cliente) AS quantidade_pedidos
FROM clientes cli
INNER JOIN pedidos pe ON cli.id_cliente = pe.id_cliente
GROUP BY cli.nome ORDER BY quantidade_pedidos DESC;

# Preço total de cada pedido
SELECT pe.id_pedido, p.preco, pe.quantidade, SUM(pe.quantidade * p.preco) AS preço_total
FROM pedidos pe
INNER JOIN produtos p ON pe.id_produto = p.id_produto
GROUP BY id_pedido ORDER BY preço_total DESC;

# Gasto por cliente
SELECT MAX(cli.id_cliente) AS id_cliente, cli.nome, SUM(pe.quantidade * p.preco) AS preço_total 
FROM pedidos pe
INNER JOIN clientes cli ON cli.id_cliente = pe.id_cliente
INNER JOIN produtos p ON p.id_produto = pe.id_produto
GROUP BY cli.nome ORDER BY preço_total DESC;