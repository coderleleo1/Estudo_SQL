USE restaurante; 

# Selecionando os produtos com preço superior a 30
SELECT * FROM produtos;
SELECT nome, categoria FROM produtos WHERE preco > 30; 

# Selecinando os clientes que nasceram antes de 1985; 
SELECT * FROM clientes;
SELECT nome, telefone, data_nascimento FROM clientes WHERE year(data_nascimento) < 1985;

# Selecionando os produtos que possuem "carne" na descrição
SELECT * FROM produtos;
SELECT id_produto, descricao FROM produtos WHERE descricao LIKE '%carne%';

# Selecionando e ordenando os produtos em ordem alfabética pela categoria e pelo nome
SELECT nome, categoria FROM produtos ORDER BY categoria, nome;

# Selecionando os 5 produtos mais caros do restaurante
SELECT nome, preco, categoria FROM produtos ORDER BY preco DESC LIMIT 5; 

# Selecionando 2 produtos da categoria "Prato Principal" e pulando 6 registros
SELECT nome, categoria FROM produtos WHERE categoria = 'Prato Principal' LIMIT 2 OFFSET 5;

# Fazendo um backup da tabela de pedidos
CREATE TABLE IF NOT EXISTS backup_pedidos AS SELECT * FROM pedidos;
SELECT * FROM backup_pedidos; 
