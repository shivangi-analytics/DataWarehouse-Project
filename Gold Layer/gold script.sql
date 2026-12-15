-- Gold Layer: Dimension & Fact Table Creation, Data Modeling, Reporting Views & Validation

USE DataWarehouse;
GO

SELECT
    TABLE_SCHEMA,
    TABLE_NAME
FROM INFORMATION_SCHEMA.TABLES
WHERE TABLE_SCHEMA = 'gold';

USE DataWarehouse;
GO

SELECT
    sls_ord_num,
    sls_order_dt,
    sls_ship_dt,
    sls_due_dt
FROM bronze.crm_sales_details
WHERE sls_ord_num = 'SO69215';


SELECT TOP 10
    sls_ord_num
FROM bronze.crm_sales_details
WHERE sls_ord_num LIKE '%69215%';

SELECT
    sls_ord_num,
    sls_prd_key,
    sls_order_dt,
    sls_ship_dt,
    sls_due_dt
FROM bronze.crm_sales_details
WHERE sls_ord_num = 'SO69215';

SELECT
    sls_ord_num,
    sls_prd_key,
    sls_order_dt,
    TRY_CONVERT(
        DATE,
        CONVERT(VARCHAR(8), sls_order_dt),
        112
    ) AS ConvertedOrderDate
FROM bronze.crm_sales_details
WHERE sls_ord_num = 'SO69215';

USE DataWarehouse;
GO

SELECT
    sls_ord_num,
    sls_prd_key,
    sls_order_dt,
    CASE
        WHEN TRY_CONVERT(
            DATE,
            CONVERT(VARCHAR(8), sls_order_dt),
            112
        ) BETWEEN '2010-01-01' AND '2014-01-28'
        THEN 'Valid'
        ELSE 'Invalid'
    END AS DateStatus
FROM bronze.crm_sales_details
WHERE sls_ord_num = 'SO69215';

SELECT *
FROM silver.crm_sales_details
WHERE sls_ord_num = 'SO69215'
  AND sls_prd_key = 'TT-M928'
  AND sls_order_dt = '5489-01-01';

  UPDATE silver.crm_sales_details
SET sls_order_dt = NULL
WHERE sls_ord_num = 'SO69215'
  AND sls_prd_key = 'TT-M928'
  AND sls_order_dt = '5489-01-01';


  SELECT COUNT(*) AS InvalidFutureDates
FROM silver.crm_sales_details
WHERE sls_order_dt > '2014-01-28';

SELECT
    sls_ord_num,
    sls_prd_key,
    COUNT(*) AS DuplicateCount
FROM silver.crm_sales_details
GROUP BY sls_ord_num, sls_prd_key
HAVING COUNT(*) > 1;


SELECT
    COUNT(*) AS TotalRecords,
    SUM(CASE WHEN sls_sales < 0 THEN 1 ELSE 0 END) AS NegativeSales,
    SUM(CASE WHEN sls_sales = 0 THEN 1 ELSE 0 END) AS ZeroSales
FROM silver.crm_sales_details;

SELECT
    COUNT(*) AS TotalRecords,
    SUM(CASE WHEN sls_quantity IS NULL THEN 1 ELSE 0 END) AS NullQuantity,
    SUM(CASE WHEN sls_quantity <= 0 THEN 1 ELSE 0 END) AS InvalidQuantity
FROM silver.crm_sales_details;


SELECT
    SUM(CASE WHEN sls_order_dt IS NULL THEN 1 ELSE 0 END) AS NullOrderDate,
    SUM(CASE WHEN sls_ship_dt IS NULL THEN 1 ELSE 0 END) AS NullShipDate,
    SUM(CASE WHEN sls_due_dt IS NULL THEN 1 ELSE 0 END) AS NullDueDate
FROM silver.crm_sales_details;

SELECT
    sls_ord_num,
    sls_prd_key,
    sls_order_dt
FROM silver.crm_sales_details
WHERE sls_order_dt IS NULL;

SELECT
    sls_ord_num,
    sls_prd_key,
    sls_order_dt
FROM bronze.crm_sales_details
WHERE sls_ord_num IN (
    'SO64338', 'SO64339', 'SO64340',
    'SO64377', 'SO64379', 'SO64381',
    'SO64623', 'SO64624', 'SO64625',
    'SO64743', 'SO64744',
    'SO65337', 'SO65338', 'SO65340',
    'SO69215'
)
ORDER BY sls_ord_num, sls_prd_key;


SELECT
    COUNT(*) AS TotalRecords,
    SUM(CASE WHEN prd_id IS NULL THEN 1 ELSE 0 END) AS NullProductID,
    SUM(CASE WHEN prd_key IS NULL THEN 1 ELSE 0 END) AS NullProductKey,
    SUM(CASE WHEN prd_nm IS NULL THEN 1 ELSE 0 END) AS NullProductName,
    SUM(CASE WHEN prd_cost IS NULL THEN 1 ELSE 0 END) AS NullProductCost
FROM silver.crm_prd_info;


SELECT
    prd_id,
    prd_key,
    prd_nm,
    prd_cost
FROM silver.crm_prd_info
WHERE prd_cost IS NULL;

SELECT
    prd_id,
    prd_key,
    prd_nm,
    prd_cost
FROM bronze.crm_prd_info
WHERE prd_id IN (210, 211);

SELECT
    prd_id,
    COUNT(*) AS DuplicateCount
FROM silver.crm_prd_info
GROUP BY prd_id
HAVING COUNT(*) > 1;


SELECT
    prd_key,
    COUNT(*) AS DuplicateCount
FROM silver.crm_prd_info
GROUP BY prd_key
HAVING COUNT(*) > 1;

SELECT *
FROM silver.crm_prd_info
WHERE prd_key = 'CA-1098'
ORDER BY prd_start_dt;

SELECT COUNT(*) AS CurrentProducts
FROM silver.crm_prd_info
WHERE prd_end_dt IS NULL;

SELECT *
FROM silver.crm_prd_info
WHERE prd_end_dt IS NOT NULL
  AND prd_end_dt < prd_start_dt;

  SELECT
    COUNT(*) AS TotalRecords,
    SUM(CASE WHEN cid IS NULL THEN 1 ELSE 0 END) AS NullCustomerID,
    SUM(CASE WHEN bdate IS NULL THEN 1 ELSE 0 END) AS NullBirthDate,
    SUM(CASE WHEN gen IS NULL THEN 1 ELSE 0 END) AS NullGender
FROM silver.erp_cust_az12;

SELECT
    cid,
    bdate
FROM silver.erp_cust_az12
WHERE bdate IS NULL;


SELECT
    cid,
    bdate
FROM bronze.erp_cust_az12
WHERE cid IN (
    'NASAW00011257',
    'NASAW00011410',
    'NASAW00011551',
    'NASAW00011562',
    'NASAW00011581',
    'NASAW00011775',
    'NASAW00011912',
    'NASAW00011915',
    'NASAW00012123',
    'NASAW00012188',
    'NASAW00012248',
    'NASAW00013052',
    'NASAW00013417',
    'NASAW00020062',
    'AW00025441',
    'AW00028543'
);

SELECT
    cid,
    COUNT(*) AS DuplicateCount
FROM silver.erp_cust_az12
GROUP BY cid
HAVING COUNT(*) > 1;

SELECT COUNT(*) AS InvalidFutureBirthDates
FROM silver.erp_cust_az12
WHERE bdate > CAST(GETDATE() AS DATE);


SELECT DISTINCT gen
FROM silver.erp_cust_az12
ORDER BY gen;

SELECT
    COUNT(*) AS TotalRecords,
    SUM(CASE WHEN cid IS NULL THEN 1 ELSE 0 END) AS NullCustomerID,
    SUM(CASE WHEN cntry IS NULL THEN 1 ELSE 0 END) AS NullCountry
FROM silver.erp_loc_a101;

SELECT
    cid,
    COUNT(*) AS DuplicateCount
FROM silver.erp_loc_a101
GROUP BY cid
HAVING COUNT(*) > 1;

SELECT DISTINCT cntry
FROM silver.erp_loc_a101
ORDER BY cntry;

SELECT
    cntry,
    COUNT(*) AS TotalCustomers
FROM silver.erp_loc_a101
GROUP BY cntry
ORDER BY cntry;

UPDATE silver.erp_loc_a101
SET cntry = 'United States'
WHERE cntry = 'USA';


SELECT DISTINCT cntry
FROM silver.erp_loc_a101
ORDER BY cntry;

SELECT
    COUNT(*) AS TotalRecords,
    SUM(CASE WHEN id IS NULL THEN 1 ELSE 0 END) AS NullCategoryID,
    SUM(CASE WHEN cat IS NULL THEN 1 ELSE 0 END) AS NullCategory,
    SUM(CASE WHEN subcat IS NULL THEN 1 ELSE 0 END) AS NullSubcategory,
    SUM(CASE WHEN maintenance IS NULL THEN 1 ELSE 0 END) AS NullMaintenance
FROM silver.erp_px_cat_g1v2;

SELECT
    id,
    COUNT(*) AS DuplicateCount
FROM silver.erp_px_cat_g1v2
GROUP BY id
HAVING COUNT(*) > 1;

SELECT DISTINCT
    cat,
    subcat,
    maintenance
FROM silver.erp_px_cat_g1v2
ORDER BY cat, subcat;

USE DataWarehouse;
GO

CREATE SCHEMA gold;
GO

SELECT
    SCHEMA_NAME(schema_id) AS SchemaName
FROM sys.schemas
WHERE name = 'gold';

SELECT TABLE_NAME
FROM INFORMATION_SCHEMA.TABLES
WHERE TABLE_SCHEMA = 'gold';

SELECT
    TABLE_SCHEMA,
    TABLE_NAME,
    COLUMN_NAME,
    DATA_TYPE
FROM INFORMATION_SCHEMA.COLUMNS
WHERE TABLE_SCHEMA = 'silver'
  AND TABLE_NAME IN (
      'crm_cust_info',
      'erp_cust_az12',
      'erp_loc_a101'
  )
ORDER BY TABLE_NAME, ORDINAL_POSITION;

USE DataWarehouse;
GO

CREATE TABLE gold.dim_customers
(
    customer_key INT IDENTITY(1,1) PRIMARY KEY,
    customer_id INT,
    customer_number NVARCHAR(50),
    first_name NVARCHAR(50),
    last_name NVARCHAR(50),
    marital_status NVARCHAR(50),
    gender NVARCHAR(50),
    birthdate DATE,
    country NVARCHAR(50),
    create_date DATE
);
GO

SELECT TOP 10 cst_key
FROM silver.crm_cust_info
ORDER BY cst_key;

SELECT TOP 10 cid
FROM silver.erp_cust_az12
ORDER BY cid;

SELECT TOP 10 cid
FROM silver.erp_loc_a101
ORDER BY cid;

SELECT
    cst_key,
    COUNT(*) AS DuplicateCount
FROM silver.crm_cust_info
GROUP BY cst_key
HAVING COUNT(*) > 1
ORDER BY DuplicateCount DESC;


SELECT *
FROM silver.crm_cust_info
WHERE cst_key = 'AW00011000';

SELECT
    COUNT(*) AS TotalRecords,
    COUNT(DISTINCT cst_key) AS UniqueCustomers
FROM silver.crm_cust_info;


WITH CRM_Latest AS
(
    SELECT *,
        ROW_NUMBER() OVER (
            PARTITION BY cst_key
            ORDER BY dwh_create_date DESC
        ) AS rn
    FROM silver.crm_cust_info
)
SELECT
    COUNT(*) AS CRM_Customers,
    SUM(CASE WHEN az.cid IS NOT NULL THEN 1 ELSE 0 END) AS AZ12_Matched,
    SUM(CASE WHEN loc.cid IS NOT NULL THEN 1 ELSE 0 END) AS Location_Matched
FROM CRM_Latest c
LEFT JOIN silver.erp_cust_az12 az
    ON c.cst_key = CASE
        WHEN LEFT(az.cid, 3) = 'NAS'
        THEN SUBSTRING(az.cid, 4, LEN(az.cid))
        ELSE az.cid
    END
LEFT JOIN silver.erp_loc_a101 loc
    ON c.cst_key = loc.cid
WHERE c.rn = 1;

USE DataWarehouse;
GO

WITH CRM_Latest AS
(
    SELECT *,
        ROW_NUMBER() OVER (
            PARTITION BY cst_key
            ORDER BY dwh_create_date DESC
        ) AS rn
    FROM silver.crm_cust_info
)
INSERT INTO gold.dim_customers
(
    customer_id,
    customer_number,
    first_name,
    last_name,
    marital_status,
    gender,
    birthdate,
    country,
    create_date
)
SELECT
    c.cst_id,
    c.cst_key,
    c.cst_firstname,
    c.cst_lastname,
    c.cst_marital_status,
    COALESCE(az.gen, c.cst_gndr) AS gender,
    az.bdate,
    loc.cntry,
    c.cst_create_date
FROM CRM_Latest c
LEFT JOIN silver.erp_cust_az12 az
    ON c.cst_key = CASE
        WHEN LEFT(az.cid, 3) = 'NAS'
        THEN SUBSTRING(az.cid, 4, LEN(az.cid))
        ELSE az.cid
    END
LEFT JOIN silver.erp_loc_a101 loc
    ON c.cst_key = loc.cid
WHERE c.rn = 1;


SELECT
    COUNT(*) AS TotalRecords,
    COUNT(DISTINCT customer_number) AS UniqueCustomers
FROM gold.dim_customers;

SELECT
    TABLE_NAME,
    COLUMN_NAME,
    DATA_TYPE
FROM INFORMATION_SCHEMA.COLUMNS
WHERE TABLE_SCHEMA = 'silver'
  AND TABLE_NAME IN (
      'crm_prd_info',
      'erp_px_cat_g1v2'
  )
ORDER BY TABLE_NAME, ORDINAL_POSITION;

SELECT TOP 15
    prd_id,
    prd_key,
    LEFT(prd_key, 5) AS CategoryCode,
    REPLACE(LEFT(prd_key, 5), '-', '_') AS CategoryID,
    prd_nm
FROM silver.crm_prd_info
WHERE prd_end_dt IS NULL
ORDER BY prd_id;

SELECT
    id,
    cat,
    subcat
FROM silver.erp_px_cat_g1v2
ORDER BY id;

SELECT
    s.prd_id,
    s.prd_key AS SilverProductKey,
    b.prd_key AS BronzeProductKey,
    REPLACE(LEFT(b.prd_key, 5), '-', '_') AS CategoryID,
    s.prd_nm,
    s.prd_line
FROM silver.crm_prd_info s
JOIN bronze.crm_prd_info b
    ON s.prd_id = b.prd_id
WHERE s.prd_id IN (210, 211, 214, 217, 225);

SELECT
    COUNT(*) AS TotalCurrentProducts,
    SUM(CASE WHEN cat.id IS NOT NULL THEN 1 ELSE 0 END) AS MatchedProducts,
    SUM(CASE WHEN cat.id IS NULL THEN 1 ELSE 0 END) AS UnmatchedProducts
FROM silver.crm_prd_info p
JOIN bronze.crm_prd_info b
    ON p.prd_id = b.prd_id
LEFT JOIN silver.erp_px_cat_g1v2 cat
    ON REPLACE(LEFT(b.prd_key, 5), '-', '_') = cat.id
WHERE p.prd_end_dt IS NULL;

SELECT
    p.prd_id,
    p.prd_key,
    b.prd_key AS BronzeProductKey,
    REPLACE(LEFT(b.prd_key, 5), '-', '_') AS CategoryID,
    p.prd_nm,
    p.prd_line
FROM silver.crm_prd_info p
JOIN bronze.crm_prd_info b
    ON p.prd_id = b.prd_id
LEFT JOIN silver.erp_px_cat_g1v2 cat
    ON REPLACE(LEFT(b.prd_key, 5), '-', '_') = cat.id
WHERE p.prd_end_dt IS NULL
  AND cat.id IS NULL;

  SELECT *
FROM silver.erp_px_cat_g1v2
WHERE id = 'CO_PD';

SELECT
    COUNT(*) AS TotalCurrentProducts,
    SUM(CASE WHEN cat.id IS NOT NULL THEN 1 ELSE 0 END) AS MatchedProducts,
    SUM(CASE WHEN cat.id IS NULL THEN 1 ELSE 0 END) AS UnmatchedProducts
FROM silver.crm_prd_info p
JOIN bronze.crm_prd_info b
    ON p.prd_id = b.prd_id
LEFT JOIN silver.erp_px_cat_g1v2 cat
    ON CASE
        WHEN REPLACE(LEFT(b.prd_key, 5), '-', '_') = 'CO_PE'
        THEN 'CO_PD'
        ELSE REPLACE(LEFT(b.prd_key, 5), '-', '_')
       END = cat.id
WHERE p.prd_end_dt IS NULL;


CREATE TABLE gold.dim_products
(
    product_key INT IDENTITY(1,1) PRIMARY KEY,
    product_id INT,
    product_number NVARCHAR(50),
    product_name NVARCHAR(100),
    category NVARCHAR(50),
    subcategory NVARCHAR(50),
    maintenance NVARCHAR(10),
    product_line NVARCHAR(50),
    product_cost INT,
    start_date DATE
);

INSERT INTO gold.dim_products
(
    product_id,
    product_number,
    product_name,
    category,
    subcategory,
    maintenance,
    product_line,
    product_cost,
    start_date
)
SELECT
    p.prd_id,
    p.prd_key,
    p.prd_nm,
    cat.cat,
    cat.subcat,
    cat.maintenance,
    p.prd_line,
    p.prd_cost,
    CAST(p.prd_start_dt AS DATE)
FROM silver.crm_prd_info p
JOIN bronze.crm_prd_info b
    ON p.prd_id = b.prd_id
LEFT JOIN silver.erp_px_cat_g1v2 cat
    ON CASE
        WHEN REPLACE(LEFT(b.prd_key, 5), '-', '_') = 'CO_PE'
        THEN 'CO_PD'
        ELSE REPLACE(LEFT(b.prd_key, 5), '-', '_')
       END = cat.id
WHERE p.prd_end_dt IS NULL;


SELECT
    COUNT(*) AS TotalProducts,
    COUNT(DISTINCT product_id) AS UniqueProducts
FROM gold.dim_products;

CREATE TABLE gold.fact_sales
(
    order_number NVARCHAR(50),
    product_key INT,
    customer_key INT,
    order_date DATE,
    shipping_date DATE,
    due_date DATE,
    sales_amount INT,
    quantity INT
);


INSERT INTO gold.fact_sales
(
    order_number,
    product_key,
    customer_key,
    order_date,
    shipping_date,
    due_date,
    sales_amount,
    quantity
)
SELECT
    s.sls_ord_num,
    p.product_key,
    c.customer_key,
    s.sls_order_dt,
    s.sls_ship_dt,
    s.sls_due_dt,
    s.sls_sales,
    s.sls_quantity
FROM silver.crm_sales_details s
LEFT JOIN gold.dim_products p
    ON s.sls_prd_key = p.product_number
LEFT JOIN gold.dim_customers c
    ON s.sls_cust_id = c.customer_id;


    INSERT INTO gold.fact_sales
(
    order_number,
    product_key,
    customer_key,
    order_date,
    shipping_date,
    due_date,
    sales_amount,
    quantity
)
SELECT
    s.sls_ord_num,
    p.product_key,
    c.customer_key,
    s.sls_order_dt,
    s.sls_ship_dt,
    s.sls_due_dt,
    s.sls_sales,
    s.sls_quantity
FROM silver.crm_sales_details s
LEFT JOIN gold.dim_products p
    ON s.sls_prd_key = p.product_number
LEFT JOIN gold.dim_customers c
    ON s.sls_cust_id = c.customer_id;

    SELECT
    COUNT(*) AS TotalRecords,
    COUNT(DISTINCT order_number) AS UniqueOrders,
    SUM(CASE WHEN product_key IS NULL THEN 1 ELSE 0 END) AS MissingProductKeys,
    SUM(CASE WHEN customer_key IS NULL THEN 1 ELSE 0 END) AS MissingCustomerKeys
FROM gold.fact_sales;


SELECT
    COUNT(*) AS DuplicateGroups,
    SUM(RecordCount) AS RecordsInDuplicateGroups
FROM
(
    SELECT COUNT(*) AS RecordCount
    FROM gold.fact_sales
    GROUP BY
        order_number,
        product_key,
        customer_key,
        order_date,
        shipping_date,
        due_date,
        sales_amount,
        quantity
    HAVING COUNT(*) > 1
) d;


TRUNCATE TABLE gold.fact_sales;

INSERT INTO gold.fact_sales
(
    order_number,
    product_key,
    customer_key,
    order_date,
    shipping_date,
    due_date,
    sales_amount,
    quantity
)
SELECT
    s.sls_ord_num,
    p.product_key,
    c.customer_key,
    s.sls_order_dt,
    s.sls_ship_dt,
    s.sls_due_dt,
    s.sls_sales,
    s.sls_quantity
FROM silver.crm_sales_details s
LEFT JOIN gold.dim_products p
    ON s.sls_prd_key = p.product_number
LEFT JOIN gold.dim_customers c
    ON s.sls_cust_id = c.customer_id;

    SELECT
    COUNT(*) AS TotalRecords,
    COUNT(DISTINCT order_number) AS UniqueOrders,
    SUM(CASE WHEN product_key IS NULL THEN 1 ELSE 0 END) AS MissingProductKeys,
    SUM(CASE WHEN customer_key IS NULL THEN 1 ELSE 0 END) AS MissingCustomerKeys
FROM gold.fact_sales;

SELECT
    COUNT(*) AS TotalRecords,
    SUM(sales_amount) AS TotalSales,
    SUM(quantity) AS TotalQuantity,
    MIN(order_date) AS FirstOrderDate,
    MAX(order_date) AS LastOrderDate,
    SUM(CASE WHEN order_date IS NULL THEN 1 ELSE 0 END) AS MissingOrderDates
FROM gold.fact_sales;

SELECT
    COUNT(*) AS DuplicateGroups,
    SUM(RecordCount) AS DuplicateRecords
FROM
(
    SELECT COUNT(*) AS RecordCount
    FROM gold.fact_sales
    GROUP BY
        order_number,
        product_key,
        customer_key,
        order_date,
        shipping_date,
        due_date,
        sales_amount,
        quantity
    HAVING COUNT(*) > 1
) d;

SELECT
    COUNT(*) AS TotalRecords,
    SUM(CASE WHEN c.customer_key IS NULL THEN 1 ELSE 0 END) AS InvalidCustomerKeys,
    SUM(CASE WHEN p.product_key IS NULL THEN 1 ELSE 0 END) AS InvalidProductKeys
FROM gold.fact_sales f
LEFT JOIN gold.dim_customers c
    ON f.customer_key = c.customer_key
LEFT JOIN gold.dim_products p
    ON f.product_key = p.product_key;

    SELECT
    TABLE_SCHEMA,
    TABLE_NAME
FROM INFORMATION_SCHEMA.TABLES
WHERE TABLE_SCHEMA = 'gold'
ORDER BY TABLE_NAME;

CREATE VIEW gold.report_customers AS
SELECT
    c.customer_key,
    c.customer_id,
    c.customer_number,
    c.first_name,
    c.last_name,
    c.country,
    c.gender,
    COUNT(DISTINCT f.order_number) AS total_orders,
    SUM(f.sales_amount) AS total_sales,
    SUM(f.quantity) AS total_quantity
FROM gold.dim_customers c
LEFT JOIN gold.fact_sales f
    ON c.customer_key = f.customer_key
GROUP BY
    c.customer_key,
    c.customer_id,
    c.customer_number,
    c.first_name,
    c.last_name,
    c.country,
    c.gender;

    CREATE VIEW gold.report_products AS
SELECT
    p.product_key,
    p.product_id,
    p.product_number,
    p.product_name,
    p.category,
    p.subcategory,
    p.product_line,
    p.product_cost,
    COUNT(DISTINCT f.order_number) AS total_orders,
    SUM(f.sales_amount) AS total_sales,
    SUM(f.quantity) AS total_quantity
FROM gold.dim_products p
LEFT JOIN gold.fact_sales f
    ON p.product_key = f.product_key
GROUP BY
    p.product_key,
    p.product_id,
    p.product_number,
    p.product_name,
    p.category,
    p.subcategory,
    p.product_line,
    p.product_cost;

    SELECT
    (SELECT COUNT(*) FROM gold.report_customers) AS CustomerRecords,
    (SELECT COUNT(*) FROM gold.report_products) AS ProductRecords;

    SELECT TOP 10
    customer_number,
    first_name,
    last_name,
    country,
    total_orders,
    total_sales,
    total_quantity
FROM gold.report_customers
ORDER BY total_sales DESC;

SELECT TOP 10
    product_number,
    product_name,
    category,
    subcategory,
    total_orders,
    total_sales,
    total_quantity
FROM gold.report_products
ORDER BY total_sales DESC;

SELECT
    (SELECT SUM(sales_amount)
     FROM gold.fact_sales) AS FactSales,
    (SELECT SUM(total_sales)
     FROM gold.report_customers) AS CustomerReportSales,
    (SELECT SUM(total_sales)
     FROM gold.report_products) AS ProductReportSales;
