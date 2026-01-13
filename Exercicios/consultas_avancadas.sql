USE restaurante;

SELECT * FROM pedidos LIMIT 5;
SELECT * FROM clientes LIMIT 5;
SELECT * FROM info_produtos LIMIT 5;
SELECT * FROM produtos LIMIT 5;

# Criando a view solicitada
CREATE OR REPLACE VIEW resumo_pedido AS
SELECT pe.id_pedido, pe.quantidade, pe.data_pedido, c.nome AS nome_cliente, c.email, fun.nome AS nome_funcionario, pr.nome AS produto, pr.preco
FROM pedidos pe 
JOIN clientes c ON pe.id_cliente = c.id_cliente
JOIN funcionarios fun ON pe.id_funcionario = fun.id_funcionario
JOIN produtos pr ON pe.id_produto = pr.id_produto
ORDER BY id_pedido ASC;

# Visualizando a VIEW criada
SELECT * FROM resumo_pedido;

# Consultando o total de cada pedido
SELECT id_pedido, nome_cliente, (quantidade * preco) AS total_pedido 
FROM resumo_pedido;

# Atualizando a VIEW
CREATE OR REPLACE VIEW resumo_pedido AS
SELECT pe.id_pedido, pe.quantidade, pe.data_pedido, c.nome AS nome_cliente, c.email, fun.nome AS nome_funcionario, pr.nome AS produto, pr.preco, (pe.quantidade * pr.preco) AS total_pedido 
FROM pedidos pe 
JOIN clientes c ON pe.id_cliente = c.id_cliente
JOIN funcionarios fun ON pe.id_funcionario = fun.id_funcionario
JOIN produtos pr ON pe.id_produto = pr.id_produto
ORDER BY id_pedido ASC;

# Visualizando a VIEW atualizada
SELECT id_pedido, nome_cliente, total_pedido FROM resumo_pedido;

# Utilizando o comando EXPLAIN na consulta acima
EXPLAIN
SELECT id_pedido, nome_cliente, total_pedido FROM resumo_pedido;

# Criando a função que retorna os ingredientes com base na id do produto
DELIMITER //
CREATE FUNCTION BuscaIngredientesProduto (idProduto INT)
RETURNS VARCHAR(200)
READS SQL DATA
BEGIN 
	DECLARE ingredientesProduto VARCHAR(200);
    
    SELECT ingredientes INTO ingredientesProduto 
    FROM info_produtos
    WHERE id_produto = idProduto;
    RETURN ingredientesProduto;
    
END //
DELIMITER ;

# Testando a função
SELECT BuscaIngredientesProduto(10);

# Criando a função que retorna se o total do pedido é acima, abaixo ou igual a média de todos os pedidos com base na ID do pedido
DELIMITER //
CREATE FUNCTION mediaPedido(idPedido INT)
RETURNS VARCHAR(200)
READS SQL DATA
BEGIN
	DECLARE media_Pedidos DECIMAL(10, 2);
    DECLARE total_pedido DECIMAL (10,2);
	DECLARE resultado VARCHAR(200);
    
    # Descobrindo a média entre todos os pedidos
	SELECT ROUND(AVG(pe.quantidade * pr.preco), 2) INTO media_Pedidos
	FROM pedidos pe
	JOIN produtos pr ON pe.id_produto = pr.id_produto;
    
	SELECT (pe.quantidade * pr.preco) INTO total_pedido # Descobrindo o valor total do pedido consultado
    FROM pedidos pe	
	JOIN produtos pr ON pe.id_produto = pr.id_produto
    WHERE pe.id_pedido = idPedido; # Garantindo que o pedido seja o mesmo que o solicitado pelo usuário
    
    SET resultado =  # Comparando o valor do pedido com a média e retornando se é acima ou abaixo
    CASE 
		WHEN total_pedido > media_Pedidos THEN "Acima"
        WHEN total_pedido < media_Pedidos THEN "Abaixo"
        ELSE "Igual"
	END;
    
    RETURN resultado;
    
END //
DELIMITER ;

# Testando a função
SELECT mediaPedido(5);
SELECT mediaPedido(6);





