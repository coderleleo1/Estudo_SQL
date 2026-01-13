USE loja_informatica; 

SELECT * FROM cliente LIMIT 10;
SELECT * FROM produto LIMIT 10;
SELECT * FROM pedido LIMIT 10;

# Contando a quantidade de registros total da tabela
SELECT COUNT(*) FROM pedido; # Mais perfomático do que contar um campo com registros únicos (exemplo ID) - Impacto baixo

# Contando a quantidade de registros de uma coluna (não inclui campos nulos) 
SELECT COUNT(quantidade) FROM pedido;

# Contando registros distintos de uma tabela
SELECT COUNT(DISTINCT id_cliente) FROM pedido;

# Fazendo a soma total de uma coluna
SELECT SUM(quantidade) FROM pedido;

# Calculando a média 
SELECT AVG(quantidade) FROM pedido; 

# Trazendo o valor máximo e mínimo
SELECT MAX(preco) FROM produto;
SELECT MIN(preco) FROM produto;

# Calculando a variância de uma coluna
SELECT VAR_POP(preco) FROM produto; # Variância populacional = VARIANCE()
SELECT VAR_SAMP(preco) FROM produto; # Variância amostral

# Calculando o desvio padrão 
SELECT STDDEV_POP(preco) FROM produto; # Desvio padrão populacional
SELECT STDDEV_SAMP(preco) FROM produto; # Desvio padrão amostral

# Coloca todos os registros em uma única linha
SELECT GROUP_CONCAT(quantidade) FROM pedido;
SELECT GROUP_CONCAT(DISTINCT quantidade) FROM pedido;

# Análise em forma de ranking - tipos de ranking
# Forma 1
SELECT nome, preco, RANK() OVER (ORDER BY preco DESC) AS ranking_preco FROM produto;

# Forma 2
SELECT nome, preco, ROW_NUMBER() OVER(ORDER BY preco DESC) AS ranking_preco FROM produto;

#Forma 3
SELECT nome, preco, DENSE_RANK() OVER(ORDER BY preco DESC) AS ranking_preco FROM produto;

# Ranking de produtos 
SELECT DISTINCT nome, preco, DENSE_RANK() OVER(ORDER BY preco DESC) AS ranking_preco FROM produto LIMIT 5;

/*

Boas Práticas: 

1. Não gerar agregações que não fazem sentido para o problema que está sendo analisado
2. Utilizar as agregações inicialmente para compreensão dos dados

*/

