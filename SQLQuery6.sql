--Producing a Final Clean Table
WITH CTE AS(
	SELECT 
	*,
	ROW_NUMBER() OVER(PARTITION BY Invoice,StockCode,Description,Quantity,InvoiceDate,Price,Customer_ID,Country ORDER BY (SELECT NULL)) as row_num
	FROM 
	dbo.RetailCombined

)
SELECT 
Invoice,StockCode,Description,Quantity,InvoiceDate,Price,Customer_ID,Country
INTO dbo.RetailCleaned
FROM CTE
WHERE row_num = 1