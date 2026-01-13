USE informatica;

-- FORMAS DE VERIFICAR A TABELA CRIADA
-- FORMA 01
SHOW CREATE TABLE cliente;

-- FORMA 02
DESC cliente; /* describe faz o memsmo */

-- Alterações básicas de adição e remoção de coluna 
ALTER TABLE cliente ADD COLUMN endereco VARCHAR(255);
ALTER TABLE cliente ADD COLUMN cidade VARCHAR(255);
ALTER TABLE cliente DROP COLUMN endereco; /* Não é necessário colocar COLUMN para fazer a exclusão da coluna */
ALTER TABLE cliente ADD UNIQUE (email);

-- Alterações de coluna já existentes
ALTER TABLE cliente MODIFY nome VARCHAR(150) NOT NULL; /* Modifica a tipagem do dado e pode adicionar atributos*/
ALTER TABLE cliente CHANGE nome nome_completo VARCHAR(255); /* Altera o nome da coluna */
ALTER TABLE cliente ALTER cidade SET DEFAULT 'Não Informado'; /* Adiciona um atributo */

-- Alterações de chave [ CUIDADO ]
ALTER TABLE cliente MODIFY id_cliente INT;
ALTER TABLE cliente DROP PRIMARY KEY;
ALTER TABLE cliente ADD PRIMARY KEY (id_cliente); 

-- Adicionando relacionamento de colunas entre duas tabelas
CREATE TABLE produto (id_produto INT PRIMARY KEY); 
ALTER TABLE cliente ADD FOREIGN KEY (id_produto) REFERENCES produto (id_produto);

-- Renomear Tabela
ALTER TABLE cliente RENAME TO clientes_antigos; /* Existem maneiras melhores de fazer isso */
/* Após mudar o nome da tabela, é necessário alterar todas as suas referências no código todo */

-- Exclusão de Tabela
DROP TABLE clientes_antigos; # Não utilizar, pode dar erro se a tabela não existir
DROP TABLE IF EXISTS clientes_antigos;
DROP TABLE cliente

