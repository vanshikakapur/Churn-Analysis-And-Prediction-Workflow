-- Exploring Distinct Values
-- Gender and it percentage
SELECT Gender, Count(Gender) as TotalCount,
Count(Gender) * 100 / (Select Count(*) from Customer_data)  as Percentage
from Customer_data
Group by Gender;

-- Contract and it percentage
SELECT Contract, Count(Contract) as TotalCount,
Count(Contract) * 100 / (Select Count(*) from Customer_data)  as Percentage
from Customer_data
Group by Contract;

-- 
SELECT State, Count(State) as TotalCount,
Count(State) * 1.0 / (Select Count(*) from Customer_data)  as Percentage
from Customer_data
Group by State
Order by Percentage desc;

-- Customer_status
SELECT Customer_Status, Count(Customer_Status) as TotalCount, Sum(Total_Revenue) as TotalRev,
Sum(Total_Revenue) / (Select sum(Total_Revenue) from Customer_data) * 100  as RevPercentage
from Customer_data
Group by Customer_Status;
