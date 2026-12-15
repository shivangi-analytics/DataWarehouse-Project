if object_id ('bronze.erp_loc_a101', 'U' ) is not null
drop table bronze.erp_loc_a101;
create table bronze.erp_loc_a101(
cid NVARCHAR (50),
cntry NVARCHAR (50));

if object_id ('bronze.erp_cust_az12', 'U' ) is not null
drop table bronze.erp_cust_az12;
CREATE TABLE bronze.erp_cust_az12(
cid NVARCHAR (50),
bdate DATE,
gen NVARCHAR (50));

if object_id ('bronze.erp_px_cat_g1v2', 'U' ) is not null
drop table bronze.erp_px_cat_g1v2; CREATE TABLE bronze.erp_px_cat_g1v2 (
id NVARCHAR (50),
cat NVARCHAR (50),
subcat NVARCHAR (50),
maintenance NVARCHAR (50));


if object_id ('bronze.crm_cust_info', 'U' ) is not null
drop table bronze.crm_cust_info;
create table bronze.crm_cust_info (
cst_id INT,
cst_key NVARCHAR(50),
cst_firstname NVARCHAR(50),
cst_lastname NVARCHAR(50),
cst_material_status NVARCHAR(50),
cst_gndr NVARCHAR(50),
cst_create_date DATE);

if object_id ('bronze.crm_prd_info', 'U' ) is not null
drop table bronze.crm_prd_info;
CREATE TABLE bronze.crm_prd_info (
prd_id INT,
prd_key NVARCHAR (50),
prd_nm NVARCHAR (50),

prd_cost INT,

prd_line NVARCHAR (50),



prd_start_dt DATETIME,

prd_end_dt

DATETIME);