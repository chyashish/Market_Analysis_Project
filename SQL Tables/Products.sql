SELECT * FROM dbo.products

SELECT 
    ProductID,  
    ProductName,
    Price,  
    -- Categorize the products into price categories: Low, Medium, or High
    CASE 
        WHEN Price < 50 THEN 'Low'  
        WHEN Price BETWEEN 50 AND 200 THEN 'Medium'
        ELSE 'High'
    END AS PriceCategory 

FROM 
    dbo.products;  