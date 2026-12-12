
/*
Student: Christeva Ikuzwe
Student ID: 20251SEN203
Group: B
Project: Rwanda Crop Production and Market Intelligence System
Phase IV: Staging Tables
*/

-- 1. Province staging
CREATE TABLE stg_province (
    province_name VARCHAR2(200)
) TABLESPACE RCI_DATA;

-- 2. District staging
CREATE TABLE stg_district (
    district_name VARCHAR2(200),
    province_name VARCHAR2(200)
) TABLESPACE RCI_DATA;

-- 3. Season staging
CREATE TABLE stg_season (
    season_name VARCHAR2(100)
) TABLESPACE RCI_DATA;

-- 4. Crop staging
CREATE TABLE stg_crop (
    crop_name VARCHAR2(200),
    crop_category VARCHAR2(200)
) TABLESPACE RCI_DATA;

-- 5. Cultivated area staging
CREATE TABLE stg_cultivated_area (
    district_name VARCHAR2(200),
    season_name VARCHAR2(100),
    crop_name VARCHAR2(200),
    cultivated_area_ha VARCHAR2(100)
) TABLESPACE RCI_DATA;

-- 6. Crop production staging
CREATE TABLE stg_crop_production (
    district_name VARCHAR2(200),
    season_name VARCHAR2(100),
    crop_name VARCHAR2(200),
    production_mt VARCHAR2(100)
) TABLESPACE RCI_DATA;

-- 7. Fertilizer indicator staging
CREATE TABLE stg_fertilizer_indicator (
    indicator_name VARCHAR2(200),
    fertilizer_type VARCHAR2(200),
    measurement_basis VARCHAR2(200)
) TABLESPACE RCI_DATA;

-- 8. Fertilizer source staging
CREATE TABLE stg_fertilizer_source (
    source_name VARCHAR2(200)
) TABLESPACE RCI_DATA;

-- 9. Fertilizer observation staging
CREATE TABLE stg_fertilizer_observation (
    district_name VARCHAR2(200),
    season_name VARCHAR2(100),
    indicator_name VARCHAR2(200),
    source_name VARCHAR2(200),
    farmer_type VARCHAR2(200),
    measurement_value VARCHAR2(100),
    measurement_unit VARCHAR2(100),
    source_table_number VARCHAR2(50)
) TABLESPACE RCI_DATA;
