USE restaurante; 

SELECT * FROM produtos;
SELECT * FROM pedidos;
SELECT * FROM info_produtos;
SELECT * FROM clientes;

#  Quantidade de pedidos
SELECT COUNT(id_pedido) AS "Qtd Pedidos" FROM pedidos; 

# Quantidade de clientes únicos do restaurante
SELECT COUNT(DISTINCT id_cliente) AS "Clientes Únicos" FROM pedidos;

# Preço médio dos produtos do restaurante 
SELECT AVG(preco) AS "Preço Médio" FROM produtos;

# Produto com maior e o menor preço
SELECT MAX(preco) AS "Maior Preço", MIN(preco) AS "Menor Preço" FROM produtos;

# Rank dos top 5 produtos mais caros
SELECT DENSE_RANK() OVER(ORDER BY preco DESC) AS "Rank", nome, preco FROM produtos LIMIT 6;

# Média de preço por categoria
SELECT categoria, ROUND(AVG(preco),2) AS "Média Preço" FROM produtos GROUP BY categoria;

# Quantidade de produtos por fornecedor
SELECT fornecedor, COUNT(fornecedor) AS "Qtd Produtos" FROM info_produtos GROUP BY fornecedor ORDER BY COUNT(fornecedor) DESC;

# Fornecedores com mais de 1 produto
SELECT fornecedor, COUNT(fornecedor) AS "Qtd Produtos" FROM info_produtos GROUP BY fornecedor HAVING COUNT(fornecedor) > 1 ORDER BY COUNT(fornecedor) DESC;

# Clientes com apenas um pedido
SELECT id_cliente, COUNT(id_cliente) AS "Qtd Pedidos" FROM pedidos GROUP BY id_cliente HAVING COUNT(id_cliente) < 2 ;
