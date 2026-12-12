
/*
====================================================
Name: Christeva Ikuzwe
Student ID: 20251SEN203
Group: B
Project: Rwanda Crop Production and Market Intelligence System
Phase III - Task 3: Configure Tablespaces
====================================================
*/

-- Switch to project PDB
ALTER SESSION SET CONTAINER =
B_20251SEN203_CHRISTEVA_RCI_DB;

-- Create data tablespace (already created)
-- CREATE TABLESPACE rci_data
-- DATAFILE SIZE 100M
-- AUTOEXTEND ON NEXT 10M MAXSIZE 1G;

-- Create index tablespace (already created)
-- CREATE TABLESPACE rci_idx
-- DATAFILE SIZE 50M
-- AUTOEXTEND ON NEXT 10M MAXSIZE 500M;

-- Create temporary tablespace (already created)
-- CREATE TEMPORARY TABLESPACE rci_temp
-- TEMPFILE SIZE 50M
-- AUTOEXTEND ON NEXT 10M MAXSIZE 500M;

-- Configure admin default tablespaces
ALTER USER christeva_admin
DEFAULT TABLESPACE rci_data
TEMPORARY TABLESPACE rci_temp;

-- Grant unlimited quotas
ALTER USER christeva_admin
QUOTA UNLIMITED ON rci_data;

ALTER USER christeva_admin
QUOTA UNLIMITED ON rci_idx;
