/* This is one of the main tables, it contains all the customers data within it.

*/

CREATE TABLE customers (
id_client INTEGER PRIMARY KEY,
merchant_name VARCHAR(30),
tam_empresa VARCHAR(3),
mcc CHAR(4),
cadastro VARCHAR(20),
telefone CHAR(13),
ticket_medio DECIMAL(19,4),
fat_mensal DECIMAL(19,4),
moeda CHAR(3),
data_cadastro DATE,
client_category VARCHAR(20),
client_type CHAR(2),
cep CHAR(8),
estado CHAR(2),
cidade VARCHAR(30),
bairro VARCHAR(30),
endereco VARCHAR(40)
)


