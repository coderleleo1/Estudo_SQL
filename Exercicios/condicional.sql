USE restaurante;

SELECT * FROM pedidos LIMIT 5;

# Selecionando todos os pedidos do funcionário 4 com status igual a ‘Pendente’
SELECT * FROM pedidos WHERE id_funcionario = 4 AND status_pedido = 'Pendente';

# Pedidos pendentes
SELECT * FROM pedidos WHERE status_pedido = 'Concluído';

# Pedidos produtos 1, 3, 5, 7 e 8
SELECT * FROM pedidos WHERE id_produto IN (1, 3, 5, 7, 8);

# Selecionando os clientes com inicial C
SELECT * FROM clientes LIMIT 5;
SELECT * FROM clientes WHERE nome LIKE 'C%';

# Produtos com carne ou frango no cardápio 
SELECT * FROM produtos; 
SELECT * FROM produtos WHERE descricao LIKE '%carne%' OR '%frango%';

# Produtos com preço entre R$ 20 e R$ 30
SELECT * FROM produtos WHERE preco BETWEEN 20 AND 30;

# Atualizando o pedido 6 para status nulo
UPDATE pedidos
SET status_pedido = NULL
WHERE id_pedido = 6;

# Selecionando os pedidos com status NULL
SELECT * FROM pedidos WHERE status_pedido IS NULL; 

# Tratando os dados nulos da coluna de status da tabela de pedidos
SELECT id_pedido, IFNULL(status_pedido, 'Cancelado') AS status_pedido FROM pedidos;

# Criando uma coluna onde informa se o salário é acima da média ou abaixo com IF
SELECT nome, cargo, salario, IF (salario > 3000, 'Acima da Média', 'Abaixo da Média') AS media_salario FROM funcionarios;

# Criando uma coluna onde informa se o salário é acima da média ou abaixo com CASE
SELECT nome, cargo, salario, 
	CASE
		WHEN salario > 3000 THEN 'Acima da Média'
        ELSE 'Abaixo da média' 
	END AS media_salario
FROM funcionarios;
        
