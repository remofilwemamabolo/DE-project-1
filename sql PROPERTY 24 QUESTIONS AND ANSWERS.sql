SELECT TOP (1000) [country]
      ,[province]
      ,[city]
      ,[property_price]
      ,[bedrooms]
      ,[bathrooms]
      ,[parking]
      ,[floor_size]
      ,[monthly_repayment]
      ,[total_once_off_costs]
      ,[min_gross_monthly_income]
  FROM [property24].[dbo].[property_details]

  --QUESTIONS

--Q1 Display all properties in the database.
SELECT * FROM [property24].[dbo].[property_details];

--Q2. Show only the CITY, PROVINCE, and PROPERTY_PRICE columns.

SELECT CITY,PROVINCE,PROPERTY_PRICE FROM [property24].[dbo].[property_details];

--Q3. List all distinct provinces in the table.

SELECT DISTINCT PROVINCE FROM [property24].[dbo].[property_details];

--Q4. Find all properties located in Gauteng.

SELECT * FROM [property24].[dbo].[property_details]
WHERE PROVINCE = 'GAUTENG';

--Q5. Show properties priced under R1,500,000.

SELECT * FROM [property24].[dbo].[property_details]
WHERE property_price > 1500000;

--Q6. List properties with more than 3 bedrooms.

SELECT * FROM [property24].[dbo].[property_details]
WHERE bedrooms >3;


--Q7. Find properties with parking for at least 2 cars.

SELECT * FROM [property24].[dbo].[property_details]
WHERE PARKING >=2
ORDER BY PARKING DESC;

--Q8. Show properties where the monthly repayment is greater than R25,000.

SELECT * FROM [property24].[dbo].[property_details]
WHERE monthly_repayment > 25000
ORDER BY monthly_repayment DESC;

--Q9. Show all properties ordered by property price from highest to lowest.

SELECT * FROM [property24].[dbo].[property_details]
ORDER BY property_price DESC;

--Q10. List properties ordered by floor size from smallest to largest.

SELECT * FROM [property24].[dbo].[property_details]
ORDER BY floor_size;

--Q11. Show Gauteng properties ordered by monthly repayment.

SELECT * FROM [property24].[dbo].[property_details]
WHERE PROVINCE = 'GAUTENG'
ORDER BY monthly_repayment;

--Q12. Find Western Cape properties priced below R3,000,000.

SELECT * FROM [property24].[dbo].[property_details]
WHERE PROVINCE = 'WESTERN CAPE' AND PROPERTY_PRICE < 3000000
ORDER BY PROPERTY_PRICE;

--Q13. Show KwaZulu-Natal properties with 3 or more bedrooms.

SELECT * FROM [property24].[dbo].[property_details]
WHERE PROVINCE = 'KWAZULU-NATAL' AND BEDROOMS >=3
ORDER BY bedrooms;

--Q14. Find properties in Limpopo or Free State ordered by property price.

SELECT * FROM [property24].[dbo].[property_details]
WHERE PROVINCE IN ('LIMPOPO', 'FREE STATE')
ORDER BY PROPERTY_PRICE;

--Q15. Show the 10 most expensive properties.

SELECT TOP (10) * FROM [property24].[dbo].[property_details]
ORDER BY PROPERTY_PRICE DESC;

--Q16. Show the 5 cheapest properties.

SELECT TOP (5) * FROM [property24].[dbo].[property_details]
ORDER BY PROPERTY_PRICE ;

--Q17. Show the top 10 properties with the largest floor size.

SELECT TOP (10) * FROM [property24].[dbo].[property_details]
ORDER BY FLOOR_SIZE DESC;

--Q18. Which province appears to have the highest priced properties?

SELECT TOP (1) PROVINCE FROM [property24].[dbo].[property_details]
ORDER BY PROPERTY_PRICE DESC;

--Q19. Which cities appear to have the most affordable housing?

SELECT TOP 10 CITY, PROVINCE, PROPERTY_PRICE FROM [property24].[dbo].[property_details]
ORDER BY PROPERTY_PRICE ASC;

--Q20. What minimum income is typically required for properties priced above R4,000,000?

SELECT TOP 1 * FROM [property24].[dbo].[property_details]
WHERE PROPERTY_PRICE > 4000000
ORDER BY min_gross_monthly_income ASC;