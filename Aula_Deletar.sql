USE informatica;

SELECT * from cliente;

-- DELETANDO 1 REGISTRO
DELETE FROM cliente WHERE id_cliente = 4;

-- DELETAR REGISTROS COM CONDIÇÕES MÚLTIPLAS
DELETE FROM cliente WHERE cadastro_ativo = FALSE AND limite < 2000;

-- DELETAR TODOS OS REGISTROS
DELETE FROM cliente;

SET SQL_SAFE_UPDATE = 0;

TRUNCATE TABLE cliente; # irreversivel e mais eficiente