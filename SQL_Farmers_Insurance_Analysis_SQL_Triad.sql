CREATE SCHEMA IF NOT EXISTS ndap;
USE ndap;

-- ----------------------------------------------------------------------------------------------
-- SECTION 1. 
-- SELECT Queries [5 Marks]

-- 	Q1.	Retrieve the names of all states (srcStateName) from the dataset.
-- ###
-- 	[2 Marks]
-- ###
-- TYPE YOUR CODE BELOW >
-- <write your answers in the empty spaces given, the length of solution queries (and the solution writing space) can vary>
SELECT DISTINCT srcStateName
FROM farmersinsurancedata;



-- 	Q2.	Retrieve the total number of farmers covered (TotalFarmersCovered) 
-- 		and the sum insured (SumInsured) for each state (srcStateName), ordered by TotalFarmersCovered in descending order.
-- ###
-- 	[3 Marks]
-- ###
-- TYPE YOUR CODE BELOW >
SELECT SUM(TotalFarmersCovered) as Total_no_of_farmer_covered
FROM farmersinsurancedata;

SELECT srcStateName,SUM(TotalFarmersCovered) as Total_no_of_farmer_covered
FROM farmersinsurancedata
GROUP BY srcStateName
ORDER BY SUM(TotalFarmersCovered) desc;

-- ###

-- --------------------------------------------------------------------------------------
-- SECTION 2. 
-- Filtering Data (WHERE) [15 Marks]

-- 	Q3.	Retrieve all records where Year is '2020'.
-- ###
-- 	[2 Marks]
-- ###
-- TYPE YOUR CODE BELOW >
SELECT *
FROM farmersinsurancedata
WHERE srcYear = 2020;

-- ###

-- 	Q4.	Retrieve all rows where the TotalPopulationRural is greater than 1 million and the srcStateName is 'HIMACHAL PRADESH'.
-- ###
-- 	[3 Marks]
-- ###
-- TYPE YOUR CODE BELOW >
SELECT*
FROM farmersinsurancedata
WHERE TotalPopulationRural > 1000000 AND srcStateName = 'HIMACHAL PRADESH';

-- ###

-- 	Q5.	Retrieve the srcStateName, srcDistrictName, and the sum of FarmersPremiumAmount for each district in the year 2018, 
-- 		and display the results ordered by FarmersPremiumAmount in ascending order.
-- ###
-- 	[5 Marks]
-- ###
-- TYPE YOUR CODE BELOW >
SELECT srcStateName, srcDistrictName, SUM(FarmersPremiumAmount) AS total_premium
FROM farmersinsurancedata
WHERE srcYear = 2018
GROUP BY srcStateName, srcDistrictName
ORDER BY total_premium;



-- ###

-- 	Q6.	Retrieve the total number of farmers covered (TotalFarmersCovered) and the sum of premiums (GrossPremiumAmountToBePaid) for each state (srcStateName) 
-- 		where the insured land area (InsuredLandArea) is greater than 5.0 and the Year is 2018.
-- ###
-- 	[5 Marks]
-- ###
-- TYPE YOUR CODE BELOW >
SELECT srcStateName, SUM(TotalFarmersCovered) AS sum_of_total_farmers_covered, SUM(GrossPremiumAmountToBePaid) as Sum_of_GrossPremiumAmountToBePaid
FROM farmersinsurancedata
WHERE InsuredLandArea > 5.0 AND srcYear = 2018
GROUP BY srcStateName;

	  
-- ###
-- ------------------------------------------------------------------------------------------------

-- SECTION 3.
-- Aggregation (GROUP BY) [10 marks]

-- 	Q7. 	Calculate the average insured land area (InsuredLandArea) for each year (srcYear).
-- ###
-- 	[3 Marks]
-- ###
-- TYPE YOUR CODE BELOW >
SELECT srcYear,AVG(InsuredLandArea) AS average_insured_area_per_year
FROM farmersinsurancedata
GROUP BY srcYear;


-- ###

-- 	Q8. 	Calculate the total number of farmers covered (TotalFarmersCovered) for each district (srcDistrictName) where Insurance units is greater than 0.
-- ###
-- 	[3 Marks]
-- ###
-- TYPE YOUR CODE BELOW >
SELECT srcDistrictName, SUM(TotalFarmersCovered) AS TotalFarmersCovered_per_district
FROM farmersinsurancedata
WHERE InsuranceUnits > 0
GROUP BY srcDistrictName;

-- ###

-- 	Q9.	For each state (srcStateName), calculate the total premium amounts (FarmersPremiumAmount, StatePremiumAmount, GOVPremiumAmount) 
-- 		and the total number of farmers covered (TotalFarmersCovered). Only include records where the sum insured (SumInsured) is greater than 500,000 (remember to check for scaling).
-- ###
-- 	[4 Marks]
-- ###
-- TYPE YOUR CODE BELOW >
SELECT	 srcStateName,
		SUM(FarmersPremiumAmount) AS Total_formerspremium_Amounts,
		SUM(StatePremiumAmount) AS Total_StatePremiumAmount,
        SUM(GOVPremiumAmount) AS Total_GOVPremiumAmount,
        SUM(TotalFarmersCovered) AS Total_TotalFarmersCovered
FROM farmersinsurancedata
WHERE SumInsured > 5000
GROUP BY srcStateName;



-- ###

-- -------------------------------------------------------------------------------------------------
-- SECTION 4.
-- Sorting Data (ORDER BY) [10 Marks]

-- 	Q10.	Retrieve the top 5 districts (srcDistrictName) with the highest TotalPopulation in the year 2020.
-- ###
-- 	[2 Marks]
-- ###
-- TYPE YOUR CODE BELOW >
SELECT srcDistrictName,TotalPopulation
FROM farmersinsurancedata
WHERE srcYear = 2020
ORDER BY TotalPopulation
LIMIT 5;



-- ###

-- 	Q11.	Retrieve the srcStateName, srcDistrictName, and SumInsured for the 10 districts with the lowest non-zero FarmersPremiumAmount, 
-- 		ordered by insured sum and then the FarmersPremiumAmount.
-- ###
-- 	[3 Marks]
-- ###
-- TYPE YOUR CODE BELOW >
SELECT srcStateName,
		srcDistrictName,
		SumInsured,
        FarmersPremiumAmount
FROM farmersinsurancedata
WHERE ROUND(FarmersPremiumAmount) <> 0
ORDER BY SumInsured,FarmersPremiumAmount
LIMIT 10;


###

-- 	Q12. 	Retrieve the top 3 states (srcStateName) along with the year (srcYear) where the ratio of insured farmers (TotalFarmersCovered) to the total population (TotalPopulation) is highest. 
-- 		Sort the results by the ratio in descending order.
-- ###
-- 	[5 Marks]
-- ###
-- TYPE YOUR CODE BELOW >
SELECT 	srcStateName,
		srcYear, 
		(TotalFarmersCovered/TotalPopulation) as Ration_of_farmer_covered_to_Total_pop
FROM farmersinsurancedata
ORDER BY Ration_of_farmer_covered_to_Total_pop DESC
LIMIT 3;

-- ###

-- -------------------------------------------------------------------------------------------------

-- SECTION 5.
-- String Functions [6 Marks]

-- 	Q13. 	Create StateShortName by retrieving the first 3 characters of the srcStateName for each unique state.
-- ###
-- 	[2 Marks]
-- ###
-- TYPE YOUR CODE BELOW >

SELECT DISTINCT srcStateName, SUBSTRING(srcStateName, 1, 3) AS shortname
FROM farmersinsurancedata;
-- ###

-- 	Q14. 	Retrieve the srcDistrictName where the district name starts with 'B'.
-- ###
-- 	[2 Marks]
-- ###
-- TYPE YOUR CODE BELOW >
SELECT DISTINCT srcDistrictName
FROM farmersinsurancedata
WHERE srcDistrictName REGEXP "^B";


-- ###

-- 	Q15. 	Retrieve the srcStateName and srcDistrictName where the district name contains the word 'pur' at the end.
-- ###
-- 	[2 Marks]
-- ###
-- TYPE YOUR CODE BELOW >

SELECT srcStateName, srcDistrictName
FROM farmersinsurancedata
WHERE srcDistrictName LIKE "%pur";
-- ###

-- -------------------------------------------------------------------------------------------------

-- SECTION 6.
-- Joins [14 Marks]

-- 	Q16. 	Perform an INNER JOIN between the srcStateName and srcDistrictName columns to retrieve the aggregated FarmersPremiumAmount for districts where the district’s Insurance units for an individual year are greater than 10.
-- ###
-- 	[4 Marks]
-- ###
-- TYPE YOUR CODE BELOW >

SELECT srcStateName, srcDistrictName, srcYear, SUM(InsuranceUnits) AS Insured_units
FROM farmersinsurancedata
GROUP BY srcStateName, srcDistrictName, srcYear
HAVING Insured_units>10;

-- ###

-- 	Q17.	Write a query that retrieves srcStateName, srcDistrictName, Year, TotalPopulation for each district and the the highest recorded FarmersPremiumAmount for that district over all available years
-- 		Return only those districts where the highest FarmersPremiumAmount exceeds 20 crores.
-- ###
-- 	[5 Marks]
-- ###
-- TYPE YOUR CODE BELOW >

SELECT 	fr.srcStateName, 
		fr.srcDistrictName,
		fr.TotalPopulation,
        fr.FarmersPremiumAmount as highest_premium        
FROM farmersinsurancedata fr
INNER JOIN (
		SELECT srcDistrictName, MAX(FarmersPremiumAmount) AS total_prem_amnt_per_dist
        FROM farmersinsurancedata
        GROUP BY srcDistrictName
        HAVING MAX(FarmersPremiumAmount)>2000
        ) as max_data
ON fr.srcDistrictName = max_data.srcDistrictName AND
 fr.FarmersPremiumAmount = max_data.total_prem_amnt_per_dist
 ORDER BY highest_premium DESC;

        
-- Asumption : Highest premium amount is 7244, So assmed 2Cr as 2000.



-- ###

-- 	Q18.	Perform a LEFT JOIN to combine the total population statistics with the farmers’ data (TotalFarmersCovered, SumInsured) for each district and state. 
-- 		Return the total premium amount (FarmersPremiumAmount) and the average population count for each district aggregated over the years, where the total FarmersPremiumAmount is greater than 100 crores.
-- 		Sort the results by total farmers' premium amount, highest first.
-- ###
-- 	[5 Marks]
-- ###
-- TYPE YOUR CODE BELOW >
SELECT 
    srcStateName,
    srcDistrictName,
    SUM(FarmersPremiumAmount) AS total_premium_amount,
    AVG(TotalPopulation) AS avg_population
FROM farmersinsurancedata
GROUP BY 
    srcStateName,
    srcDistrictName
HAVING SUM(FarmersPremiumAmount) > 10000  -- 100 crores
ORDER BY total_premium_amount DESC;



-- Assumption - Population data is also present in the same table, So written a code with left join directly


-- ###

-- -------------------------------------------------------------------------------------------------

-- SECTION 7.
-- Subqueries [10 Marks]

-- 	Q19.	Write a query to find the districts (srcDistrictName) where the TotalFarmersCovered is greater than the average TotalFarmersCovered across all records.
-- ###
-- 	[2 Marks]
-- ###
-- TYPE YOUR CODE BELOW >
SELECT srcDistrictName
FROM farmersinsurancedata
WHERE TotalFarmersCovered < (
    SELECT AVG(TotalFarmersCovered)
    FROM farmersinsurancedata
);



-- ###

-- 	Q20.	Write a query to find the srcStateName where the SumInsured is higher than the SumInsured of the district with the highest FarmersPremiumAmount.
-- ###
-- 	[3 Marks]
-- ###
-- TYPE YOUR CODE BELOW >
SELECT DISTINCT srcStateName, SumInsured
FROM farmersinsurancedata
WHERE SumInsured > (
    SELECT SumInsured
    FROM farmersinsurancedata
    WHERE FarmersPremiumAmount = (
        SELECT MAX(FarmersPremiumAmount)
        FROM farmersinsurancedata
    )
);

-- ###

-- 	Q21.	Write a query to find the srcDistrictName where the FarmersPremiumAmount is higher than the average FarmersPremiumAmount of the state that has the highest TotalPopulation.
-- ###
-- 	[5 Marks]
-- ###
-- TYPE YOUR CODE BELOW >
SELECT srcDistrictName
FROM farmersinsurancedata
WHERE FarmersPremiumAmount > 
		(SELECT AVG(FarmersPremiumAmount) as avg_farmers_premium_amount
				FROM farmersinsurancedata
					WHERE TotalPopulation = (SELECT MAX(TotalPopulation)
					FROM farmersinsurancedata));



-- ###

-- -------------------------------------------------------------------------------------------------

-- SECTION 8.
-- Advanced SQL Functions (Window Functions) [10 Marks]

-- 	Q22.	Use the ROW_NUMBER() function to assign a row number to each record in the dataset ordered by total farmers covered in descending order.
-- ###
-- 	[3 Marks]
-- ###
-- TYPE YOUR CODE BELOW >

SELECT *,
	ROW_NUMBER() OVER (ORDER BY TotalFarmersCovered DESC) AS row_num
FROM farmersinsurancedata;



-- ###

-- 	Q23.	Use the RANK() function to rank the districts (srcDistrictName) based on the SumInsured (descending) and partition by alphabetical srcStateName.
-- ###
-- 	[3 Marks]
-- ###
-- TYPE YOUR CODE BELOW >
SELECT srcStateName, srcDistrictName,SumInsured,
	RANK() OVER (PARTITION BY srcStateName ORDER BY SumInsured DESC) AS rank_district
FROM farmersinsurancedata;


-- ###

-- 	Q24.	Use the SUM() window function to calculate a cumulative sum of FarmersPremiumAmount for each district (srcDistrictName), ordered ascending by the srcYear, partitioned by srcStateName.
-- ###
-- 	[4 Marks]
-- ###
-- TYPE YOUR CODE BELOW >

SELECT 
    srcStateName,
    srcDistrictName,
    srcYear,
    FarmersPremiumAmount,
    SUM(FarmersPremiumAmount) OVER (
        PARTITION BY srcStateName, srcDistrictName
        ORDER BY srcYear ASC
    ) AS cumulative_premium
FROM farmersinsurancedata
ORDER BY srcStateName, srcDistrictName, srcYear;



-- ###

-- -------------------------------------------------------------------------------------------------

-- SECTION 9.
-- Data Integrity (Constraints, Foreign Keys) [4 Marks]

-- 	Q25.	Create a table 'districts' with DistrictCode as the primary key and columns for DistrictName and StateCode. 
-- 		Create another table 'states' with StateCode as primary key and column for StateName.
-- ###
-- 	[2 Marks]
-- ###
-- TYPE YOUR CODE BELOW >
CREATE TABLE districts (
DistrictCode int PRIMARY KEY,
DistrictName VARCHAR(100),
StateCode INT
);

CREATE TABLE states(
StateCode INT PRIMARY KEY,
StateName VARCHAR (100));




-- ###

-- 	Q26.	Add a foreign key constraint to the districts table that references the StateCode column from a states table.
-- ###
-- 	[2 Marks]
-- ###
-- TYPE YOUR CODE BELOW >

ALTER TABLE districts
ADD CONSTRAINT FK_StateCode
FOREIGN KEY (StateCode)
REFERENCES states(StateCode);


-- ###

-- -------------------------------------------------------------------------------------------------

-- SECTION 10.
-- UPDATE and DELETE [6 Marks]

-- 	Q27.	Update the FarmersPremiumAmount to 500.0 for the record where rowID is 1.
-- ###
-- 	[2 Marks]
-- ###
-- TYPE YOUR CODE BELOW >
UPDATE farmersinsurancedata
SET FarmersPremiumAmount = 500.0
WHERE rowID = 1;



-- ###

-- 	Q28.	Update the Year to '2021' for all records where srcStateName is 'HIMACHAL PRADESH'.
-- ###
-- 	[2 Marks]
-- ###
-- TYPE YOUR CODE BELOW >
UPDATE farmersinsurancedata
SET srcYear = 2021
WHERE srcStateName = 'HIMACHAL PRADESH';


-- ###

-- 	Q29.	Delete all records where the TotalFarmersCovered is less than 10000 and Year is 2020.
-- ###
-- 	[2 Marks]
-- ###
-- TYPE YOUR CODE BELOW >

DELETE FROM farmersinsurancedata
WHERE TotalFarmersCovered < 10000
  AND srcYear = 2020;

-- ###