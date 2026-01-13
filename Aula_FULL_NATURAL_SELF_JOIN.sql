/* 

FULL OUTER JOIN - Juntas as duas tabelas
LEFT e RIGHT JOINs juntos kkk

*/

USE loja_informatica;

SELECT c.nome, pe.id_pedido
FROM cliente c
LEFT JOIN pedido pe ON c.id_cliente = pe.id_cliente
WHERE pe.id_cliente IS NULL # Clientes que não possuem pedido
UNION # Esse comando só funciona se as colunas forem as mesmas
SELECT c.nome, pe.id_pedido
FROM cliente c 
RIGHT JOIN pedido pe ON c.id_cliente = pe.id_cliente
WHERE c.id_cliente IS NULL; # Pedidos que não possuem cliente

# Unindo as tabelas - *operação pesada em desempenho*
SELECT c.nome AS cliente, p.nome AS produto, pe.quantidade
FROM cliente c
LEFT JOIN pedido pe ON c.id_cliente = pe.id_cliente
LEFT JOIN produto p ON pe.id_produto = p.id_produto
UNION 
SELECT c.nome AS cliente, p.nome AS produto, pe.quantidade
FROM cliente c
RIGHT JOIN pedido pe ON c.id_cliente = pe.id_cliente
RIGHT JOIN produto p ON pe.id_produto = p.id_produto;

/* 

NÃO RECOMENDADO - MUITO PESADO E SELECIONA AUTOMATICAMENTE
NATURAL JOIN -  Faz a união de duas tabelas a partir das correspondências das duas 
ÚTIL APENAS PARA EXPLORAR OS DADOS

*/

SELECT * 
FROM pedido
NATURAL JOIN produto;

/* 

SELF JOIN - Faz o JOIN na própria tabela

*/

# Objetivo: Comparar clientes dentro da mesma cidade, excluindo comparações do mesmo cliente

SELECT 
	c1.nome AS cliente1,
    c2.nome AS cliente2,
    c1.cidade AS cidadeComum
FROM
	cliente c1
JOIN
	cliente c2 ON c1.cidade = c2.cidade AND c1.id_cliente != c2.id_cliente
ORDER BY
	c1.cidade, c1.nome, c2.nome;
    
    
/* 

BOAS PRÁTICAS GERAIS
	1. Escolha o tipo do JOIN de acordo com o problema a ser solucionado
    2. Importante entender a estrutura do JOIN para fazer de forma mais performática e simples possível
    3. Evitar utilizar JOINs em tabelas desnecessárias
    4. Sempre verifique e teste as respostas dos JOINs
    5. Prestar atenção em dados duplicados ou nulos nos JOINs

*/