USE informatica;


/*


AND, OR, NOT


*/


SELECT * FROM cliente
WHERE cadastro_ativo = True AND limite_credito > 6000;

SELECT * FROM cliente
WHERE cadastro_ativo = True OR limite_credito > 6000;

SELECT * FROM cliente
WHERE limite_credito > 6000 AND year(data_nascimento) > 1980;

SELECT * FROM cliente
WHERE cadastro_ativo = True OR limite_credito > 6000 AND YEAR(data_nascimento) > 1980;

SELECT * FROM cliente # Ele não entrega apenas o registro especificado - bom para saber o que a consulta não está trazendo
WHERE NOT limite_credito > 6000;


/*

IN, BETWEEN e LIKE

*/


# IN
SELECT * FROM cliente WHERE id_cliente IN (1, 2, 4, 6);

SELECT * FROM cliente WHERE year(data_nascimento) IN (1991, 1995);

# BETWEEN
SELECT * FROM cliente WHERE data_nascimento BETWEEN '1990-01-01' AND '2000-12-31'; # obrigatório usar AND no BETWEEN

SELECT * FROM cliente WHERE limite_credito BETWEEN 6000 AND 10000;

# LIKE
SELECT * FROM cliente WHERE info_adicionais LIKE 'revisao%';

SELECT * FROM cliente WHERE info_adicionais LIKE '%cadastro'; # alto custo de desempenho, evitar usar dessa forma 

# Inserindo um registro incorreto para exemplo
INSERT INTO cliente (nome, email, data_nascimento, info_adicionais) VALUES
					('A', 'a@a.com', '1990-10-10', ' ');

# Bom para usar o operador NOT para descobrir os registros que não se enquadram
SELECT * FROM cliente WHERE email LIKE '__%@__%.com'; # _ siginifica estar selecionando pelo uma letra antes (ou depois) do procurado

# Versão NOT
SELECT * FROM cliente WHERE NOT email LIKE '__%@__%.com';

SELECT * FROM cliente WHERE email LIKE '__%@email.com';
SELECT * FROM cliente WHERE email LIKE '___@_mail.com' OR email LIKE '___@_mail.com';

# Juntando tudo 
SELECT * FROM cliente
WHERE (nome LIKE 'A%' OR nome LIKE 'B%' OR nome LIKE 'C%') AND cadastro_ativo = TRUE;


/*

NULL, NOT NULL e IFNULL

*/


SELECT * FROM cliente WHERE info_adicionais IS NULL;

SELECT * FROM cliente WHERE info_adicionais IS NOT NULL;

SELECT * FROM cliente
WHERE limite_credito > 5000 AND (info_adicionais IS NULL OR id_produto IS NULL);

#                   coluna | valor se verdadeiro
SELECT nome, IFNULL(limite_credito, 0) FROM cliente; # IFNULL é uma função

# Melhorando a visualização da tabela
SELECT nome, IFNULL(limite_credito, 0) AS limite_credito FROM cliente;

SELECT nome, IFNULL(info_adicionais, "Nada Consta") AS info_adicionais_tratada FROM cliente;

# Invertendo a lógica do IFNULL, agora ele procura o valor especificado e retorna como nulo
SELECT nome, NULLIF(info_adicionais, 'Inativo') AS info_adicionais_tratada FROM cliente; 

# Útil para tratar os dados, exemplo: 
SELECT nome, NULLIF(info_adicionais, ' ') AS info_adicionais_tratada FROM cliente;

# Juntando as funções 
SELECT nome, IFNULL(NULLIF(info_adicionais, ' '), 'Nada Consta') AS info_adicionais_tratada FROM cliente; 

# Outra forma de tratar registros nulos
SELECT nome, COALESCE(info_adicionais, 'Nada Consta') FROM cliente; # Funciona como uma lista, útil para selecionar várias colunas 

SELECT nome, COALESCE(email, info_adicionais, limite_credito, id_produto, 'Nada Consta') AS info FROM cliente;

# Tratando espaços em branco

# Entrega a lógica inversa, ao invés de remover, mostra aonde estão os campos
SELECT nome, info_adicionais FROM cliente WHERE info_adicionais <> TRIM(info_adicionais); # A função TRIM remove ' (espaços) ' 

SELECT * FROM cliente
WHERE NULLIF(TRIM(info_adicionais), '') IS NULL;

SELECT * FROM cliente
WHERE NULLIF(info_adicionais, ' ') IS NULL;


