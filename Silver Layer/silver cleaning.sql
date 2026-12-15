-- Silver Layer: Data Cleaning, Transformation & Data Quality Validation

SELECT
    sls_ord_num,
    sls_prd_key,
    sls_cust_id,
    sls_sales,
    sls_quantity,
    sls_order_dt
FROM silver.crm_sales_details
WHERE sls_sales <= 0
ORDER BY sls_ord_num;

SELECT
    sls_ord_num,
    sls_prd_key,
    sls_sales,
    sls_quantity,
    sls_price
FROM bronze.crm_sales_details
WHERE sls_sales <= 0
ORDER BY sls_ord_num;

SELECT
    sls_ord_num,
    sls_prd_key,
    sls_sales AS Old_Sales,
    sls_quantity,
    sls_price,
    (sls_quantity * sls_price) AS Corrected_Sales
FROM bronze.crm_sales_details
WHERE sls_sales <= 0;

UPDATE silver.crm_sales_details
SET sls_sales = sls_quantity * sls_price
WHERE sls_sales <= 0;


UPDATE S
SET S.sls_sales = B.sls_quantity * B.sls_price
FROM silver.crm_sales_details AS S
INNER JOIN bronze.crm_sales_details AS B
    ON S.sls_ord_num = B.sls_ord_num
    AND S.sls_prd_key = B.sls_prd_key
    AND S.sls_cust_id = B.sls_cust_id
WHERE S.sls_sales <= 0;


SELECT
    sls_ord_num,
    sls_prd_key,
    sls_sales,
    sls_quantity
FROM silver.crm_sales_details
WHERE sls_sales <= 0;


SELECT
    COUNT(*) AS Total_Records,
    SUM(CASE WHEN sls_order_dt IS NULL THEN 1 ELSE 0 END) AS Null_Order_Dates,
    SUM(CASE WHEN sls_ship_dt IS NULL THEN 1 ELSE 0 END) AS Null_Ship_Dates,
    SUM(CASE WHEN sls_due_dt IS NULL THEN 1 ELSE 0 END) AS Null_Due_Dates
FROM silver.crm_sales_details;


SELECT
    sls_ord_num,
    sls_prd_key,
    sls_cust_id,
    sls_order_dt,
    sls_ship_dt,
    sls_due_dt
FROM silver.crm_sales_details
WHERE sls_order_dt IS NULL;


SELECT
    S.sls_ord_num,
    S.sls_prd_key,
    B.sls_order_dt AS Bronze_Order_Date,
    TRY_CONVERT(
        DATE,
        CAST(B.sls_order_dt AS VARCHAR(8)),
        112
    ) AS Converted_Order_Date
FROM silver.crm_sales_details AS S
INNER JOIN bronze.crm_sales_details AS B
    ON S.sls_ord_num = B.sls_ord_num
    AND S.sls_prd_key = B.sls_prd_key
    AND S.sls_cust_id = B.sls_cust_id
WHERE S.sls_order_dt IS NULL;

SELECT
    COUNT(*) AS Total_Records,
    COUNT(DISTINCT sls_ord_num) AS Unique_Orders,
    SUM(CASE WHEN sls_sales <= 0 THEN 1 ELSE 0 END) AS Invalid_Sales,
    SUM(CASE WHEN sls_quantity <= 0 THEN 1 ELSE 0 END) AS Invalid_Quantity,
    SUM(CASE WHEN sls_order_dt IS NULL THEN 1 ELSE 0 END) AS Null_Order_Dates,
    SUM(CASE WHEN sls_ship_dt IS NULL THEN 1 ELSE 0 END) AS Null_Ship_Dates,
    SUM(CASE WHEN sls_due_dt IS NULL THEN 1 ELSE 0 END) AS Null_Due_Dates
FROM silver.crm_sales_details;

SELECT
    COUNT(*) AS Total_Records,
    COUNT(DISTINCT prd_id) AS Unique_Product_IDs,
    SUM(CASE WHEN prd_id IS NULL THEN 1 ELSE 0 END) AS Null_Product_IDs,
    SUM(CASE WHEN prd_nm IS NULL THEN 1 ELSE 0 END) AS Null_Product_Names,
    SUM(CASE WHEN prd_cost IS NULL THEN 1 ELSE 0 END) AS Null_Product_Costs,
    SUM(CASE WHEN prd_end_dt IS NOT NULL
             AND prd_end_dt < prd_start_dt
             THEN 1 ELSE 0 END) AS Invalid_Date_Ranges
FROM silver.crm_prd_info;


SELECT
    prd_id,
    COUNT(*) AS Duplicate_Count
FROM silver.crm_prd_info
GROUP BY prd_id
HAVING COUNT(*) > 1;

SELECT
    COUNT(*) AS Total_Records,
    COUNT(DISTINCT cst_id) AS Unique_Customers,
    SUM(CASE WHEN cst_id IS NULL THEN 1 ELSE 0 END) AS Null_Customer_IDs,
    SUM(CASE WHEN cst_firstname IS NULL THEN 1 ELSE 0 END) AS Null_First_Names,
    SUM(CASE WHEN cst_lastname IS NULL THEN 1 ELSE 0 END) AS Null_Last_Names,
    SUM(CASE WHEN cst_gndr IS NULL THEN 1 ELSE 0 END) AS Null_Gender,
    SUM(CASE WHEN cst_marital_status IS NULL THEN 1 ELSE 0 END) AS Null_Marital_Status
FROM silver.crm_cust_info;

SELECT
    cst_id,
    COUNT(*) AS Duplicate_Count
FROM silver.crm_cust_info
GROUP BY cst_id
HAVING COUNT(*) > 1;

SELECT *
FROM silver.crm_cust_info
WHERE cst_id IN (11407, 14324, 19897)
ORDER BY cst_id;


SELECT *
FROM bronze.crm_cust_info
WHERE cst_id IN (11407, 14324, 19897)
ORDER BY cst_id;


EXEC sp_help 'silver.crm_cust_info';
SELECT *
INTO silver.crm_cust_info_backup
FROM silver.crm_cust_info;


SELECT
    s.sls_ord_num,
    s.sls_prd_key,
    s.sls_cust_id,
    s.sls_order_dt,
    b.sls_order_dt AS bronze_order_date
FROM silver.crm_sales_details s
LEFT JOIN bronze.crm_sales_details b
    ON s.sls_ord_num = b.sls_ord_num
    AND s.sls_prd_key = b.sls_prd_key
    AND s.sls_cust_id = b.sls_cust_id
WHERE s.sls_order_dt IS NULL;



SELECT
    COUNT(*) AS Total_Records,
    SUM(CASE WHEN sls_ord_num IS NULL THEN 1 ELSE 0 END) AS Null_Order_Number,
    SUM(CASE WHEN sls_prd_key IS NULL THEN 1 ELSE 0 END) AS Null_Product_Key,
    SUM(CASE WHEN sls_cust_id IS NULL THEN 1 ELSE 0 END) AS Null_Customer_ID,
    SUM(CASE WHEN sls_sales IS NULL THEN 1 ELSE 0 END) AS Null_Sales,
    SUM(CASE WHEN sls_quantity IS NULL THEN 1 ELSE 0 END) AS Null_Quantity,
    SUM(CASE WHEN sls_order_dt IS NULL THEN 1 ELSE 0 END) AS Null_Order_Date,
    SUM(CASE WHEN sls_ship_dt IS NULL THEN 1 ELSE 0 END) AS Null_Ship_Date,
    SUM(CASE WHEN sls_due_dt IS NULL THEN 1 ELSE 0 END) AS Null_Due_Date
FROM silver.crm_sales_details;


SELECT *
FROM silver.crm_sales_details
WHERE sls_sales IS NULL;


SELECT
    s.sls_ord_num,
    s.sls_prd_key,
    s.sls_cust_id,
    b.sls_sales AS Bronze_Sales,
    s.sls_sales AS Silver_Sales,
    b.sls_quantity
FROM silver.crm_sales_details s
LEFT JOIN bronze.crm_sales_details b
    ON s.sls_ord_num = b.sls_ord_num
    AND s.sls_prd_key = b.sls_prd_key
    AND s.sls_cust_id = b.sls_cust_id
WHERE s.sls_sales IS NULL;


SELECT
    sls_ord_num,
    sls_prd_key,
    sls_cust_id,
    COUNT(*) AS Duplicate_Count
FROM silver.crm_sales_details
GROUP BY
    sls_ord_num,
    sls_prd_key,
    sls_cust_id
HAVING COUNT(*) > 1;


SELECT TOP 20
    sls_ord_num,
    sls_prd_key,
    sls_sales,
    sls_quantity,
    sls_price
FROM silver.crm_sales_details;


SELECT COLUMN_NAME, DATA_TYPE
FROM INFORMATION_SCHEMA.COLUMNS
WHERE TABLE_SCHEMA = 'silver'
  AND TABLE_NAME = 'crm_sales_details';

  
SELECT
    COUNT(*) AS Total_Rows,

    SUM(CASE WHEN sls_ord_num IS NULL THEN 1 ELSE 0 END) AS Null_Order_Number,
    SUM(CASE WHEN sls_prd_key IS NULL THEN 1 ELSE 0 END) AS Null_Product_Key,
    SUM(CASE WHEN sls_cust_id IS NULL THEN 1 ELSE 0 END) AS Null_Customer_ID,
    SUM(CASE WHEN sls_sales IS NULL THEN 1 ELSE 0 END) AS Null_Sales,
    SUM(CASE WHEN sls_quantity IS NULL THEN 1 ELSE 0 END) AS Null_Quantity,
    SUM(CASE WHEN sls_order_dt IS NULL THEN 1 ELSE 0 END) AS Null_Order_Date,
    SUM(CASE WHEN sls_ship_dt IS NULL THEN 1 ELSE 0 END) AS Null_Ship_Date,
    SUM(CASE WHEN sls_due_dt IS NULL THEN 1 ELSE 0 END) AS Null_Due_Date

FROM silver.crm_sales_details;


SELECT *
FROM silver.crm_sales_details
WHERE sls_sales IS NULL;
SELECT
    s.sls_ord_num,
    s.sls_prd_key,
    s.sls_cust_id,
    s.sls_sales,
    s.sls_quantity
FROM bronze.crm_sales_details s
WHERE s.sls_ord_num IN (
    'SO61548',
    'SO61560',
    'SO61561',
    'SO61562',
    'SO67551',
    'SO68588',
    'SO68745'
);

SELECT
    sls_ord_num,
    sls_prd_key,
    sls_sales,
    sls_quantity
FROM silver.crm_sales_details
WHERE sls_sales <= 0;


SELECT
    COUNT(*) AS Total_Rows,
    MIN(sls_sales) AS Minimum_Sales,
    MAX(sls_sales) AS Maximum_Sales,
    SUM(CASE WHEN sls_sales IS NULL THEN 1 ELSE 0 END) AS Null_Sales
FROM silver.crm_sales_details;

SELECT *
FROM silver.crm_sales_details
WHERE sls_order_dt IS NULL;


SELECT
    sls_ord_num,
    sls_prd_key,
    sls_order_dt,
    sls_ship_dt,
    sls_due_dt
FROM bronze.crm_sales_details
WHERE sls_ord_num IN (
    'SO64338', 'SO64339', 'SO64340',
    'SO64377', 'SO64379', 'SO64381',
    'SO64623', 'SO64624', 'SO64625',
    'SO64743', 'SO64744',
    'SO65337', 'SO65338', 'SO65340',
    'SO69215'
)
ORDER BY sls_ord_num;


SELECT
    sls_ord_num,
    sls_prd_key,
    COUNT(*) AS Duplicate_Count
FROM silver.crm_sales_details
GROUP BY
    sls_ord_num,
    sls_prd_key
HAVING COUNT(*) > 1;



SELECT
    TABLE_NAME,
    TABLE_ROWS
FROM INFORMATION_SCHEMA.TABLES
WHERE TABLE_SCHEMA = 'silver'
AND TABLE_TYPE = 'BASE TABLE';

SELECT
    TABLE_SCHEMA,
    TABLE_NAME,
    TABLE_TYPE
FROM INFORMATION_SCHEMA.TABLES
WHERE TABLE_SCHEMA = 'silver'
AND TABLE_TYPE = 'BASE TABLE'
ORDER BY TABLE_NAME;

SELECT
    COUNT(*) AS Total_Rows,
    SUM(CASE WHEN prd_id IS NULL THEN 1 ELSE 0 END) AS Null_Product_ID,
    SUM(CASE WHEN prd_key IS NULL THEN 1 ELSE 0 END) AS Null_Product_Key,
    SUM(CASE WHEN prd_nm IS NULL THEN 1 ELSE 0 END) AS Null_Product_Name,
    SUM(CASE WHEN prd_cost IS NULL THEN 1 ELSE 0 END) AS Null_Product_Cost,
    SUM(CASE WHEN prd_line IS NULL THEN 1 ELSE 0 END) AS Null_Product_Line
FROM silver.crm_prd_info;

SELECT
    prd_id,
    COUNT(*) AS Duplicate_Count
FROM silver.crm_prd_info
GROUP BY prd_id
HAVING COUNT(*) > 1;


SELECT
    COUNT(*) AS Total_Rows,
    SUM(CASE WHEN prd_cost = 0 THEN 1 ELSE 0 END) AS Zero_Cost,
    SUM(CASE WHEN prd_cost < 0 THEN 1 ELSE 0 END) AS Negative_Cost,
    MIN(prd_cost) AS Minimum_Cost,
    MAX(prd_cost) AS Maximum_Cost
FROM silver.crm_prd_info;


SELECT
    prd_id,
    prd_key,
    prd_nm,
    prd_cost
FROM silver.crm_prd_info
WHERE prd_cost = 0;


SELECT
    prd_id,
    prd_key,
    prd_nm,
    prd_cost
FROM bronze.crm_prd_info
WHERE prd_id IN (210, 211);


UPDATE silver.crm_prd_info
SET prd_cost = NULL
WHERE prd_id IN (210, 211);


SELECT prd_id, prd_nm, prd_cost
FROM silver.crm_prd_info
WHERE prd_id IN (210, 211);


SELECT
    prd_key,
    COUNT(*) AS Duplicate_Count
FROM silver.crm_prd_info
GROUP BY prd_key
HAVING COUNT(*) > 1;

SELECT COLUMN_NAME, DATA_TYPE
FROM INFORMATION_SCHEMA.COLUMNS
WHERE TABLE_SCHEMA = 'silver'
AND TABLE_NAME = 'crm_prd_info'
ORDER BY ORDINAL_POSITION;

SELECT *
FROM silver.crm_prd_info
WHERE prd_key = 'BK-M68B-38'
ORDER BY prd_start_dt;


SELECT
    COUNT(*) AS Total_Records,
    COUNT(DISTINCT prd_id) AS Unique_Product_IDs,
    COUNT(DISTINCT prd_key) AS Unique_Product_Keys
FROM silver.crm_prd_info;


SELECT
    COUNT(*) AS Total_Rows,
    SUM(CASE
        WHEN prd_start_dt IS NULL THEN 1 ELSE 0
    END) AS Null_Start_Date,
    SUM(CASE
        WHEN prd_end_dt IS NULL THEN 1 ELSE 0
    END) AS Null_End_Date,
    SUM(CASE
        WHEN prd_end_dt < prd_start_dt THEN 1 ELSE 0
    END) AS Invalid_Date_Range
FROM silver.crm_prd_info;


SELECT
    COLUMN_NAME,
    DATA_TYPE
FROM INFORMATION_SCHEMA.COLUMNS
WHERE TABLE_SCHEMA = 'silver'
AND TABLE_NAME = 'erp_cust_az12'
ORDER BY ORDINAL_POSITION;

SELECT
    COUNT(*) AS Total_Rows,
    SUM(CASE WHEN cid IS NULL THEN 1 ELSE 0 END) AS Null_Customer_ID,
    SUM(CASE WHEN bdate IS NULL THEN 1 ELSE 0 END) AS Null_Birth_Date,
    SUM(CASE WHEN gen IS NULL THEN 1 ELSE 0 END) AS Null_Gender
FROM silver.erp_cust_az12;


SELECT
    cid,
    bdate
FROM silver.erp_cust_az12
WHERE bdate IS NULL;


SELECT
    cid,
    COUNT(*) AS Duplicate_Count
FROM silver.erp_cust_az12
GROUP BY cid
HAVING COUNT(*) > 1
ORDER BY cid;

SELECT
    cid,
    COUNT(*) AS Duplicate_Count
FROM silver.erp_cust_az12
GROUP BY cid
HAVING COUNT(*) > 1
ORDER BY cid;

SELECT *
FROM silver.erp_cust_az12
WHERE cid = 'AW00022042';

SELECT cid
FROM silver.erp_cust_az12
GROUP BY cid
HAVING COUNT(DISTINCT CONCAT(
    ISNULL(CONVERT(varchar(10), bdate, 120), 'NULL'),
    '|',
    ISNULL(gen, 'NULL')
)) > 1;


SELECT
    COUNT(*) AS Total_Rows,
    COUNT(DISTINCT cid) AS Unique_Customers
FROM silver.erp_cust_az12;


SELECT *
INTO silver.erp_cust_az12_backup
FROM silver.erp_cust_az12;

WITH DuplicateCTE AS
(
    SELECT *,
        ROW_NUMBER() OVER (
            PARTITION BY cid
            ORDER BY dwh_create_date DESC
        ) AS rn
    FROM silver.erp_cust_az12
)
DELETE FROM DuplicateCTE
WHERE rn > 1;


SELECT
    COUNT(*) AS Total_Rows,
    COUNT(DISTINCT cid) AS Unique_Customers
FROM silver.erp_cust_az12;


SELECT
    COLUMN_NAME,
    DATA_TYPE
FROM INFORMATION_SCHEMA.COLUMNS
WHERE TABLE_SCHEMA = 'silver'
  AND TABLE_NAME = 'erp_loc_a101';


  SELECT
    COUNT(*) AS Total_Rows,
    SUM(CASE WHEN cid IS NULL THEN 1 ELSE 0 END) AS Null_CID,
    SUM(CASE WHEN cntry IS NULL THEN 1 ELSE 0 END) AS Null_Country
FROM silver.erp_loc_a101;
SELECT
    cid,
    COUNT(*) AS Duplicate_Count
FROM silver.erp_loc_a101
GROUP BY cid
HAVING COUNT(*) > 1
ORDER BY cid;


SELECT *
FROM silver.erp_loc_a101
WHERE cid = 'AW00011000';

SELECT cid
FROM silver.erp_loc_a101
GROUP BY cid
HAVING COUNT(DISTINCT cntry) > 1;


SELECT *
INTO silver.erp_loc_a101_backup
FROM silver.erp_loc_a101;


WITH DuplicateCTE AS
(
    SELECT *,
        ROW_NUMBER() OVER (
            PARTITION BY cid
            ORDER BY dwh_create_date DESC
        ) AS rn
    FROM silver.erp_loc_a101
)
DELETE FROM DuplicateCTE
WHERE rn > 1;


SELECT
    COUNT(*) AS Total_Rows,
    COUNT(DISTINCT cid) AS Unique_Customers
FROM silver.erp_loc_a101;

SELECT *
FROM silver.erp_px_cat_g1v2;

SELECT
    COUNT(*) AS Total_Rows,
    SUM(CASE WHEN id IS NULL THEN 1 ELSE 0 END) AS Null_ID,
    SUM(CASE WHEN cat IS NULL THEN 1 ELSE 0 END) AS Null_Category,
    SUM(CASE WHEN subcat IS NULL THEN 1 ELSE 0 END) AS Null_Subcategory,
    SUM(CASE WHEN maintenance IS NULL THEN 1 ELSE 0 END) AS Null_Maintenance
FROM silver.erp_px_cat_g1v2;


SELECT
    id,
    COUNT(*) AS Duplicate_Count
FROM silver.erp_px_cat_g1v2
GROUP BY id
HAVING COUNT(*) > 1;


SELECT *
FROM silver.erp_px_cat_g1v2
WHERE id IS NULL
   OR cat IS NULL
   OR subcat IS NULL
   OR maintenance IS NULL;
