CREATE DATABASE Restaurante;
USE Restaurante;

-- TABELA 01 - Funcionários
CREATE TABLE IF NOT EXISTS funcionarios(
	id_funcionario INT AUTO_INCREMENT PRIMARY KEY COMMENT'Identificador único para cada funcionário',
    nome VARCHAR(255) COMMENT'Nome completo do funcionário',
    cpf VARCHAR(14) COMMENT'CPF do funcionário',
    data_nascimento DATE COMMENT'Data de nascimento do funcionário',
    endereco VARCHAR(255) COMMENT'Endereço residencial do funcionário',
    telefone VARCHAR(15) COMMENT' Número de telefone do funcionário',
    email VARCHAR(100) COMMENT'E-mail do funcionário',
    cargo VARCHAR(100) COMMENT'Cargo do funcionário no restaurante',
    salario DECIMAL(10,2) COMMENT'Salário do funcionário',
    data_admissao DATE COMMENT'Data de admissão do funcionário no restaurante'
);

/* TABELA 02 - Clientes */
CREATE TABLE IF NOT EXISTS clientes(
	id_cliente INT AUTO_INCREMENT PRIMARY KEY COMMENT'Identificador único para cada cliente',
	nome VARCHAR(255) COMMENT'Nome completo do cliente',
	cpf VARCHAR(14) COMMENT'CPF do cliente',
	data_nascimento DATE COMMENT'Data de nascimento do cliente',
    endereco VARCHAR(255) COMMENT'Endereço residencial do cliente',
    telefone VARCHAR(15) COMMENT' Número de telefone do cliente',
    email VARCHAR(100) COMMENT'E-mail do cliente',
    data_admissao DATE COMMENT' Data em que o cliente foi cadastrado no sistema'
);

# TABELA 03 - Produtos
CREATE TABLE IF NOT EXISTS produtos(
	id_produto INT AUTO_INCREMENT PRIMARY KEY COMMENT'Identificador único para cada produto',
    nome VARCHAR(255) COMMENT'Nome do produto',
    descricao TEXT COMMENT'Descrição detalhada do produto',
    preco DECIMAL(10,2) COMMENT'Preço do produto',
    categoria VARCHAR(200) COMMENT'Categoria do produto (ex: bebida, entrada, prato principal, sobremesa)'
);

-- TABELA 04 - Pedidos
CREATE TABLE IF NOT EXISTS pedidos(
	id_pedido INT AUTO_INCREMENT PRIMARY KEY COMMENT'Identificador único para cada pedido',
    id_cliente INT COMMENT'Referência ao cliente que fez o pedido',
    id_funcionario INT COMMENT'Referência ao funcionário que atendeu o pedido',
    id_produto INT COMMENT'Referência ao produto pedido',
    quantidade INT COMMENT'Quantidade do produto pedido',
    preco DECIMAL(10,2) COMMENT'Preço do produto no momento do pedido',
    data_pedido DATE COMMENT'Data em que o pedido foi realizado',
    status_pedido VARCHAR(50) COMMENT'Status do pedido (ex: pendente, concluído, cancelado)',
    FOREIGN KEY (id_cliente) REFERENCES clientes (id_cliente),
    FOREIGN KEY (id_funcionario) REFERENCES funcionarios (id_funcionario),
    FOREIGN KEY (id_produto) REFERENCES produtos (id_produto)
);

-- TABELA 05 - Informações adicionais do pedido
CREATE TABLE IF NOT EXISTS info_produtos(
	id_info INT AUTO_INCREMENT PRIMARY KEY COMMENT'Identificador único para cada informação',
    id_produto INT COMMENT'Referência ao produto',
    ingredientes TEXT COMMENT'Lista de ingredientes do produto',
    fornecedor VARCHAR(255) COMMENT'Nome do fornecedor do produto',
    FOREIGN KEY (id_produto) REFERENCES produtos (id_produto)
);