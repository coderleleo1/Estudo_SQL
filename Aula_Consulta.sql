USE informatica;

# Consultando a estrutura da tabela cliente
DESC cliente;

# Deletando todos os registros para garantir conformidade com a aula
TRUNCATE cliente;

# Inserindo registros
INSERT INTO cliente VALUE 
	(NULL, 'Marcos', 'marcos@email.com', '1991-01-05', 8000, NULL, True, 2),
    (NULL, 'Carol', 'carol@email.com', '1998-02-26', 5500, NULL, True, 1),
    (NULL, 'Ana', 'ana@email.com', '1980-05-28', 10000, 'Revisão de Cadastro', True, 1),
    (NULL, 'João', 'joao@email.com', '1995-10-28', 5500, 'Inativo', False, NULL),
    (NULL, 'Thiago', 'thiago@email.com', '2001-08-20', 4600, NULL, True, 1);

# Selecionando todos os registros da tabela clientes
SELECT * FROM cliente;

# Selecionando campos especificos
SELECT nome, email FROM cliente; # Os campos não precisam estar na ordem da tabela

# Criando um backup da tabela 
CREATE TABLE backup_cliente AS SELECT * FROM cliente; # Não faz o backup dos atributos da tabela original, ou seja, não salva o auto_increment ou o primary_key

# Comparativo das duas tabelas
desc cliente;
desc backup_cliente;
SELECT * FROM backup_cliente;

# Limpando a tabela de cliente
TRUNCATE cliente;
SELECT * FROM cliente;

# Inserindo os registros de backup na tabela inicial 
INSERT INTO cliente SELECT * FROM backup_cliente;
SELECT * FROM cliente;


-- TRABALHANDO COM CONDIÇÕES NOS FILTROS


# Filtrando por campo numérico - funciona com todos os operadores matemáticos (+ | - | = | <> | > | <)
SELECT nome, limite_credito FROM cliente WHERE limite_credito > 5000;

# Filtros de campos de textos
SELECT nome, limite_credito FROM cliente WHERE nome = 'João'; # Dependendo do BD, talvez não aceite usar o ~ na palavra (ou acentos também)
SELECT nome, limite_credito FROM cliente WHERE nome LIKE 'Jo%o'; # O LIKE e % (coringa) procura registros próximos ao valor solicitado

# Filtrar por campos boleanos
SELECT nome, email FROM cliente WHERE cadastro_ativo = TRUE; # também pode usar 0 (false) e 1 (true)

# Filtrar por campos de data - também funciona com todos os operadores matemáticos
SELECT nome, data_nascimento FROM cliente WHERE data_nascimento >= '1990-01-01';

# Filtrando datas com uma função (year, month, day)
SELECT nome, data_nascimento FROM cliente WHERE year(data_nascimento) > 1990;
 

-- ORDENAÇÃO


# Ordenar por ordem ascendente (alfabética)
SELECT nome FROM cliente ORDER BY nome ASC; # não precisa digitar o ASC, o resultado é igual

# Ordenar por ordem decrescente 
SELECT nome, data_nascimento FROM cliente ORDER BY data_nascimento DESC; 

# Ordenação de vários campos - útil quando um dos campos tem o mesmo valor
SELECT nome, limite_credito FROM cliente ORDER BY limite_credito DESC, NOME ASC;


-- LIMITAÇÃO 


# Limitando entrega para apenas 1 registro (boa prática) 
SELECT * FROM cliente LIMIT 1;

# Selecionando os clientes que mais possuem limite de crédito
SELECT nome, limite_credito FROM cliente ORDER BY limite_credito DESC LIMIT 3;

# Pular a visualização de alguns registros da tabela
SELECT nome FROM cliente ORDER BY nome LIMIT 2 OFFSET 3; # OFFSET é útil para identificar possíveis erros de registros no BD


# EXEMPLO DE UMA CONSULTA COMPLETA
SELECT nome, limite_credito FROM cliente WHERE limite_credito > 2000 ORDER BY limite_credito DESC LIMIT 3 OFFSET 1;



