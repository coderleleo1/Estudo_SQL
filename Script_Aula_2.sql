/* 
FORMA DE COMENTAR 
*/

USE informatica; /* Declarando para usar o banco de dados informatica */

/* Criando uma tabela */
CREATE TABLE IF NOT EXISTS cliente( # Evita dar erro no código caso exista uma tabela chama "cliente"
	id_cliente INT AUTO_INCREMENT PRIMARY KEY, /* PRIMARY KEY = Entrada de apenas registros únicos | AUTO_INCREMENT = preenche automático o registro */
    nome VARCHAR(255) NOT NULL, /* Not Null = Não permite a entrada de registros nulos*/
    email VARCHAR(100), /* Varchar é variavel do tipo texto, é necessário declarar o número de caracteres que irá receber */
    data_nascimento DATE COMMENT'Exemplo de comentário público: "Esse campo é do tipo data"',
    limite_credito DECIMAL(10, 2), /* É permitido digitar 10 digitos (1.000.000.000) e duas casas decimais */
    info_adicionais TEXT, /* Texto longo - interessante quando é para fazer analises em cima do texto para tirar informações */
    cadastro_ativo BOOLEAN DEFAULT 1, /* Default: 1 = Preenche automaticamente a entrada de todos os registros para 1 (VERDADEIRO) */
    id_produto INT, 
    /* FOREIGN KEY (id_produto) REFERENCES produto (id_produto) */ 		/* Comando para relacionar o campo "id_produto" da tabela "cliente" */
	UNIQUE (email) /* UNIQUE faz apenas aceitar registros únicos */	/* com o campo "id_produto" da tabela "produto" */
) COMMENT='Tabela de clientes de informática'; /* Comando para fazer um comentário "público" */

DROP TABLE cliente;