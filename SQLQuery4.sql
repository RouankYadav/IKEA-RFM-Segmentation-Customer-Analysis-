SELECT COUNT(*) FROM dbo.RetailCombined
SELECT COUNT(*) as 'CourupedDates' FROM dbo.RetailCombined WHERE InvoiceDate IS NULL
SELECT COUNT(*) as 'CourupedPrice' FROM dbo.RetailCombined WHERE Price IS NULL