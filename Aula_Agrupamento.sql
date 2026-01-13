USE loja_informatica; 

SELECT * FROM cliente LIMIT 5;
SELECT * FROM produto LIMIT 5;
SELECT * FROM pedido LIMIT 5;

SELECT SUM(preco) AS preco_total FROM produto;

# Somando e agrupando os resultados
SELECT categoria, SUM(preco) AS preco_total FROM produto GROUP BY categoria;

# Agrupando + ordenando
SELECT categoria, nome, SUM(preco) AS preco_total FROM produto GROUP BY categoria, nome ORDER BY preco_total DESC, categoria; 

# Tirando a média e agrupando
SELECT categoria, AVG(preco) AS media_preco FROM produto GROUP BY categoria;

# ROUND arrendonda o valor
SELECT categoria, ROUND(AVG(preco), 2) AS media_preco FROM produto GROUP BY categoria ORDER BY media_preco DESC;

# FORMA INCORRETA DE RANKEAR AGRUPAMENTOS
SELECT 
	DISTINCT nome,
    preco,
    DENSE_RANK() OVER (ORDER BY preco DESC) AS ranking_preco
FROM
	produto;


# Criando um ranking de preço por categoria
SELECT
	categoria, 
    SUM(preco),
    RANK() OVER (ORDER BY SUM(preco) DESC) AS ranking_preco
FROM
	produto
GROUP BY 
	categoria;
    
    
/*


BOAS PRÁTICAS

1. Selecionar apenas os campos que serão utilizados
2. Evitar utilizar o GROUP BY em colunas desnecessárias - Alto custo de desempenho 
3. Utilizar o GROUP BY para melhorar a visualização das categorias dos dados

*/
