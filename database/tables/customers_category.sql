/*This table contains informations about all the Merchant Categories and how they are classified in terms of risks.
*/

CREATE TABLE customers_category (
MCC INTEGER PRIMARY KEY,
merchant_category VARCHAR (50),
risk_level VARCHAR(20)
);

