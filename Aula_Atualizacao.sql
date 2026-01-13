USE informatica;

SELECT * FROM cliente;

-- ATUALIZAR  1 CAMPO
UPDATE cliente SET email = 'marcos_novo@email.com' WHERE id_cliente = 1;

-- ATUALIZAR MÚLTIPLOS CAMPOS
UPDATE cliente
SET data_nascimento = '1975-04-10', limite_credito = 1000.00 
WHERE id_cliente = 2;

-- ATUALIZAR COM OPERADORES MATEMÁTICOS
UPDATE cliente
SET limite_credito = limite_credito + 500 # Soma 500 no id 3
WHERE id_cliente = 3; # Operação de baixo impacto - afeta apenas 1 registro 


-- ATUALIZAR COM CONDIÇÕES COMPLEXAS
UPDATE cliente 
SET cadastro_ativo = FALSE
WHERE limite_credito <= 1000 AND data_nascimento < '1980-01-01'; # Operação de alto impacto - pode afetar muitos registros

# O SQL da um erro avisando que a operação acima não pode ser executada no Safe Mode
SET SQL_SAFE_UPDATES = 0; # Desabilita o Safe Mode

-- ATUALIZAR TODOS OS REGISTROS DE UMA COLUNA
# Alguns BDs não permitem esse tipo de atualização
UPDATE cliente
SET info_adicionais = 'Revisão de cadastro'; 
