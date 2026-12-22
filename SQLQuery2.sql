--combine boths the tables into 1 

SELECT 
Invoice,
StockCode,
Description,
Quantity,
COAlESCE(TRY_CONVERT(datetime2,InvoiceDate,120),TRY_CONVERT(datetime2,InvoiceDate,105)) AS InvoiceDate,
TRY_CONVERT(decimal(10,2),Price) as Price,
Customer_ID,
Country,
'2009-2010' as SourceSheet
INTO dbo.RetailCombined
FROM 
dbo.[Year 2009 - 2010]
UNION ALL 

SELECT 
Invoice,
StockCode,
Description,
Quantity,
COAlESCE(TRY_CONVERT(datetime2,InvoiceDate,120),TRY_CONVERT(datetime2,InvoiceDate,105)) AS InvoiceDate,
TRY_CONVERT(decimal(10,2),Price) as Price,
Customer_ID,
Country,
'2010-2011' as SourceSheet
FROM dbo.[Year 2010-2011]
