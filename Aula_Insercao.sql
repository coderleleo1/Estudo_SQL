USE informatica;

CREATE TABLE IF NOT EXISTS cliente(
	id_cliente INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(255) NOT NULL,
    email VARCHAR(255),
    data_nascimento DATE,
    limite_credito DECIMAL(10,2),
    info_adicionais TEXT,
    cadastro_ativo BOOLEAN DEFAULT TRUE,
    id_produto INT,
    UNIQUE (email)
    /* FOREIGN KEY (id_produto) REFERENCES produto (id_produto) */
) COMMENT='Tabela de clientes de informatica';

-- SELECIONANDO A TABELA
SELECT * FROM cliente; # * seleciona todas as colunas da tabela

-- INSERINDO 1 REGISTRO
INSERT INTO cliente (nome, email, data_nascimento, limite_credito) VALUES
					('Marcos', 'marcos@email.com', '1991-01-05', 8000.00); 

# Não é necessário inserir informações em todas as colunas, sendo obrigatório apenas nas colunas que possuem o NOT NULL
INSERT INTO cliente (nome) VALUES ('Pedro');

# É uma boa prática inserir as informações na ordem correta das colunas
# Mas não precisa inserir as informções na ordem correta das colunas

-- INSERIRINDO MÚLTIPLOS REGISTROS (Mais eficiente)
INSERT INTO cliente (nome, email, data_nascimento, limite_credito) VALUES 
					('Ana', 'ana@email.com', '1988-05-28', 10000.00), 
					('João', 'joao@email.com', '1995-10-14', 5500); # Não precisa colocar o .00 para funcionar em um decimal
                    
-- INSERINDO REGISTROS SEM ESPECIFICAR OS CAMPOS
INSERT INTO cliente VALUES (NULL, 'Thiago', 'thiago@email.com', '1995-08-20', 4600, NULL, TRUE, 1);

# Não é recomendado digitar 1 (TRUE) ou 0 (FALSE) para campos booleanos, melhor digitar logo TRUE ou FALSE para não confundir