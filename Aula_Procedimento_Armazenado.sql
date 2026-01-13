/*

- Procedimentos Armazenados são blocos de código de SQL executáveis - Funções
= Úteis para diminuir a complexidade do código

*/

USE loja_informatica;

-- Procedimento armazenado para listar todos os clientes
CREATE PROCEDURE ListarClientes()
	SELECT * FROM cliente;

-- Chamar o procedimento arcliente_pedido_totalmazenado
CALL ListarClientes();

SELECT * FROM backup_pedidos;

-- Procedimento armazenado para inserir um novo pedido
# Mudando o delimitador do código (;) para (//) - para executar o bloco todo
DELIMITER // 
CREATE PROCEDURE AdicionarPedido(IN pedidoID INT, IN clienteID INT, IN produtoID INT, IN qtd INT, IN dataPedido DATE)
BEGIN
	INSERT INTO pedido(id_pedido, id_cliente, id_produto, quantidade, data_pedido) VALUES (pedidoID, clienteID, produtoID, qtd, dataPedido);
    INSERT INTO backup_pedidos(ï»¿ID_Pedido, ID_Cliente, ID_Produto, Quantidade, Data) VALUES (pedidoID, clienteID, produtoID, qtd, dataPedido);
END //
DELIMITER ; 
# Voltando o delimitador para o original

CALL AdicionarPedido(201, 1, 2, 10, '2024-03-01');

SELECT * FROM pedido WHERE id_pedido = 201;
SELECT * FROM backup_pedidos WHERE ï»¿ID_Pedido = 201;

