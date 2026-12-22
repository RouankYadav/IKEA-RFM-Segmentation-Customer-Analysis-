-- Find Missing Cusotmer ID
SELECT 
COUNT(*) as MissingCustomerId
FROM dbo.RetailCombined
WHERE Customer_Id is NULL

-- Neg or 0 Quantity
SELECT
COUNT(*) as NegOrZeroQuantity
FROM dbo.RetailCombined
Where Quantity <=0 

--Missing Description
SELECT
COUNT(*) as MissingDesc
FROM dbo.RetailCombined
WHERE Description IS NULL

--Exact Duplicate Rows
SELECT 
Customer_ID,Invoice,StockCode,COUNT(*) as DuplicateRows
FROM dbo.RetailCombined
WHERE Customer_ID IS NOT NULL
GROUP BY Customer_ID,Invoice,StockCode
HAVING COUNT(*)>1

