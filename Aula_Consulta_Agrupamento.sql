USE loja_informatica;

 SELECT * FROM cliente LIMIT 5;
 SELECT * FROM produto LIMIT 5;
 SELECT * FROM pedido LIMIT 5;
 
 # Contando a quantidade de categórias presentes nos dados
 SELECT categoria, COUNT(*) FROM produto GROUP BY categoria;
 
 # Filtrando o agrupamento - utilizando HAVING- Agrupa todos os dados e depois filtra
 SELECT categoria, COUNT(*) FROM produto GROUP BY categoria HAVING COUNT(*) > 10 ORDER BY COUNT(*) DESC;
 
 # Filtrando utilizando o WHERE
 SELECT categoria, COUNT(*) FROM produto WHERE categoria <> 'Acessórios'  GROUP BY categoria;
 
 # Também é possível filtrar com ambos os comandos - Where remove os dados de acordo com o parâmetro e depois faz o agrupamento
 SELECT categoria, COUNT(*) FROM produto WHERE categoria <> 'Acessórios' GROUP BY categoria HAVING COUNT(*) > 10;
 
 # Forma eficiente de filtrar com HAVING 
 SELECT categoria, COUNT(*) FROM produto GROUP BY categoria HAVING COUNT(*) > 10 AND categoria <> 'Acessórios'
 
 /*
 
 Where seleciona linha a linha 
 Having trabalha com a lógica de grupos, ou seja, ele fltra após criar o agrupamento. Sempre depois do GROUP BY
 
 */
 