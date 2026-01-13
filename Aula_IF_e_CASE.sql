USE informatica; 

# IF exemplo 01
SELECT nome, limite_credito, IF(limite_credito > 6000, 'Alto', 'Baixo') AS categoria_limite FROM cliente; 

# CASE exemplo 01
SELECT 
	nome,
    limite_credito,
    CASE
		WHEN limite_credito > 6000 THEN 'Alto'
        ELSE 'Baixo'
	END AS categoria_limite
FROM cliente;

# IF exemplo 02
SELECT id_cliente, nome, limite_credito,
	IF(limite_credito > 9000, 'Premium', 
	IF(limite_credito BETWEEN 5000 AND 9000, 'Gold', 
    'Pobre')) AS categoria_limite 
FROM cliente;

# CASE exemplo 02
SELECT id_cliente, nome, limite_credito, 
	CASE
		WHEN limite_credito > 9000 THEN 'PREMIUM'
        WHEN limite_credito BETWEEN 5000 AND 9000 THEN 'GOLD'
        ELSE 'SILVER'
	END AS categoria_limite
FROM cliente;

