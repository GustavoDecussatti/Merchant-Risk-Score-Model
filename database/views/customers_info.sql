CREATE VIEW customers_info AS 

SELECT
c.merchant_name, 
cc.merchant_category, 
c.client_category,
c.cadastro,
c.telefone,
concat('R$ ',c.ticket_medio) AS "ticket medio",
concat('R$ ',c.fat_mensal) AS "previsao faturamento",
c.data_cadastro,
c.cep,
concat(c.endereco,', ',c.bairro,', ',c.cidade,', ',c.estado) AS "ENDERECO"

FROM customers AS c
INNER JOIN customers_category AS cc
ON c.mcc = cc.mcc;

