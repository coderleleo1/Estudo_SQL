/* 

Funções são parecidas com os procedimentos 

*/

USE loja_informática;

-- Função para retornar o nome de um cliente com base no seu ID
DELIMITER //
CREATE FUNCTION BuscaClienteNome(idCliente INT)
RETURNS VARCHAR(200) # É obrigatório digitar o tipo do retorno da função
READS SQL DATA  # O que a função irá fazer, nesse caso será uma leitura de dados mas poderia ser uma atualização
BEGIN 
	DECLARE nomeCliente VARCHAR (200); # Declarando uma variável
    SELECT nome INTO nomeCliente # Armazena o nome do cliente na variável nomeCliente
    FROM cliente 
    WHERE id_cliente = idCliente; # Filtra a consulta de forma que o id_cliente seja o mesmo id declarado no argumento da função
	RETURN nomeCliente; # Comando obrigatório para funcionar, declarar a variável que será retornada pela função
END //
DELIMITER ;

-- Usar a função para consultar
SELECT BuscaClienteNome(76);

-- Função para calcular o total de vendas de um produto
DELIMITER //
CREATE FUNCTION TotalVendas(produtoID INT)
RETURNS DECIMAL(10, 2)
READS SQL DATA
BEGIN
	DECLARE total DECIMAL(10,2); # declarando a variável total
    SELECT SUM(p.preco * pe.quantidade) INTO total # inserindo o valor do SELECT dentro da variável total
    FROM pedido pe
    INNER JOIN produto p ON produto.id_produto = pedido.id_produto # Não é necessário ficar criando um ALIAS sempre
    WHERE produto.id_produto = produtoID;
    RETURN total; 
END //
DELIMITER ;

SELECT nome, TotalVendas(id_produto) AS total_vendas FROM produto;

-- Função COMPLETA para classificar o desempenho de vendas
DELIMITER //
CREATE FUNCTION ClassificaDesempenhoDeVendas(produtoID INT)
RETURNS VARCHAR(200)
READS SQL DATA
BEGIN
	DECLARE totalVendas DECIMAL(10, 2);
    DECLARE desempenho VARCHAR(100);
    
    SELECT COALESCE(SUM(p.preco * pe.quantidade), 0) INTO totalVendas # Coalesce é para retornar determinado valor em caso de nulo
    FROM pedido pe
    INNER JOIN produto p ON pe.id_produto = p.id_produto
    WHERE p.id_produto = produtoID;
    
    SET desempenho = # determinando o valor da variável
    CASE # Tipo uma função SE
		WHEN totalVendas = 0 THEN 'Sem Vendas'
        WHEN totalVendas <= 1000 THEN 'Baixo'
        WHEN totalVendas <= 5000 THEN 'Médio'
        ELSE 'Alto'
    END;
    
    RETURN desempenho;
END //
DELIMITER ;

SELECT nome, ClassificaDesempenhoDeVendas(id_produto) AS desempenho_vendas FROM produto;

-- Função para calcular o valor em cima de um produto
DELIMITER //
CREATE FUNCTION CalculaDesconto(valor DECIMAL(10, 2), percentualDesconto DECIMAL(5, 2))
RETURNS DECIMAL(10, 2)
NO SQL # Não utiliza comandos do SQL, apenas cálculos ou texto
BEGIN 
	DECLARE resultado DECIMAL (10, 2);
    SET resultado = valor - (valor * (percentualDesconto / 100));
    RETURN resultado;
END //
DELIMITER ;

SELECT CalculaDesconto(150.00, 5) AS ValorComDesconto;

-- Mostrar todas as funções
SHOW FUNCTION STATUS;

-- Deletar as funções 
DROP FUNCTION CalculaDesconto;

/* 

Boas práticas - funções e procedimento 
	1. Utilizar funções apenas utilizar quando existe necessidade do retorno de valores
		- Utilizar funções para a tarefa envolver leitura de dados
        - Utilizar os procedimentos quando é necessário várias instruções do SQL - manipulação, controles transacionais
    2. Evitar lógicas repetitivas e evitar funções aninhadas
    3. Documentar sempre as funções e os procedimentos

*/