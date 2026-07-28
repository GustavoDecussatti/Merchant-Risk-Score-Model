/* This function was created to calculate the risk score for each marchant registered in the database. It is a static calculation,
it doesn't use any transactional behavior or history. The function considers the seller industry risk, the way it was
registered in the system, how long the merchant was created, the type of the customer and how they make their sales.

*/

CREATE OR REPLACE FUNCTION risk_score_rate(
dt_cadastro date,
risk_level varchar,
cadastro varchar,
tam_empresa varchar,
client_type varchar,
client_category varchar
)
RETURNS INT
LANGUAGE plpgsql
as $$

DECLARE score integer:= 0;

BEGIN

if client_type = 'PF' then
	score:= score + 20;
end if;

if risk_level = 'High Risk' then
	score:= score + 30;
elsif risk_level = 'Medium Risk' then
	score:= score + 15;
elsif risk_level = 'Low Risk' then
	score:= score + 5;
end if;

if cadastro = 'Auto Cadastro' then
	score:= score + 15;
elsif cadastro = 'Setor Cadastral' then
	score:= score + 5;
end if;

if client_category = 'virtual and physical' then
	score:= score + 5;
elsif client_category = 'virtual' then
	score:= score + 10;
end if;

if tam_empresa = 'G1' or tam_empresa = 'FR1' then
	score:= score - 10;
end if;

if (current_date - dt_cadastro) < 90 then
	score:= score + 30;
elsif (current_date - dt_cadastro) > 90 and (current_date - dt_cadastro) < 180 then
	score:= score + 15;
elsif (current_date - dt_cadastro) > 365 then
	score:= score - 10;
end if;