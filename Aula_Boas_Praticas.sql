USE loja_informatica;

-- Utilizar Alias de forma simples e de fácil compreensão
SELECT pe.id_pedido, c.nome AS nome_cliente, p.nome AS nome_produto, ROUND(COALESCE(pe.quantidade * p.preco, 0), 2) AS valor_total
FROM cliente c 
JOIN pedido pe ON c.id_cliente = pe.id_cliente
JOIN produto p ON pe.id_produto = p.id_produto;

-- Evitar o uso do SELECT * - diferença grande na perfomance em caso de uma tabela muito grande
SELECT nome, email FROM cliente LIMIT 5;

-- Usar o EXPLAIN para otimizar as consultas e Indices

# Consulta 1 - mais pesada pelo SELECT TYPE SUBQUERY e o TYPE ref (referências múltiplas)
EXPLAIN
SELECT c.nome, c.email, 
	(SELECT SUM(pe.quantidade * pr.preco) 
    FROM pedido pe
    JOIN produto pr ON pe.id_produto = pr.id_produto
    WHERE pe.id_cliente = c.id_cliente) AS total_pedido
FROM cliente c
ORDER BY total_pedido DESC;

# Consulta 2 - mais performática por não ter a SUBQUERY e ser TYPE eq_ref (referência única)
EXPLAIN
SELECT c.nome, c.email, SUM(pe.quantidade * pr.preco) AS total_pedido
FROM cliente c
LEFT JOIN pedido pe ON c.id_cliente = pe.id_cliente
LEFT JOIN produto pr ON pe.id_produto = pr.id_produto
GROUP BY c.id_cliente, c.nome, c.email;

-- Criação de Index - Bom para otimizar a consulta - Mas evitar criar muitos
CREATE INDEX idx_pedido_produto ON pedido(id_produto); 

-- Deletando o Index
DROP INDEX idx_pedido_produto ON pedido;

-- Evitar funções em colunas no WHERE 
SELECT * FROM pedido WHERE MONTH(data_pedido) = 1; # Ineficiente - lê 100% dos dados e entrega o resultado

SELECT * FROM pedido WHERE data_pedido BETWEEN '2023-01-01' AND '2023-01-31'; # Eficiente - filtra os dados certo

-- Uso de transações para garantir a integridade e a confiabilidade dos dados
START TRANSACTION; # Iniciando a transação

INSERT INTO cliente (id_cliente, nome, email, cidade) VALUES (101, 'Rodrigo Augusto', 'rodrigo.augusto@email.com', 'Bauru');
INSERT INTO pedido (id_pedido, id_cliente, id_produto, quantidade, data_pedido) VALUES (203, 101, 7, 3, '2025-11-27');
 
-- Confirmar as operações - Não confirmar antes de verificar se a alteração deu certo, o ROLLBACK não funciona mais após isso
COMMIT;

-- Reverter as operações
ROLLBACK;

SELECT * FROM cliente WHERE id_cliente = "101";
SELECT * FROM pedido WHERE id_pedido = "203";
	