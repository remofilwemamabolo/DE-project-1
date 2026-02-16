CREATE DATABASE property24;
GO

--CREATE TABLE property_details(
--country varchar(250),
--province varchar(250),
--city varchar(250),
--property_price int,
--bedrooms int,
--bathrooms int,
--parking int,
--floor_size int,
--monthly_repayment int,
--total_once_off_costs int,
--min_gross_monthly_income int);
--GO

INSERT INTO property_details (country, province, city, property_price,bedrooms,bathrooms,parking,floor_size,monthly_repayment,
total_once_off_costs,min_gross_monthly_income)
VALUES('South Africe','Gauteng','Sandton',137450,3,2,1,150,13000,30000,65000)		

SELECT * FROM property_details;