
/*
====================================================
Name: Christeva Ikuzwe
Student ID: 20251SEN203
Group: B
Project: Rwanda Crop Production and Market Intelligence System
Phase III - Task 5 and Task 6: Verification
====================================================
*/

-- 1. Verify PDB existence and open status
SELECT name, open_mode, restricted
FROM v$pdbs
WHERE name = 'B_20251SEN203_CHRISTEVA_RCI_DB';

-- 2. Verify admin user and default tablespaces
SELECT username, account_status,
       default_tablespace, temporary_tablespace
FROM dba_users
WHERE username = 'CHRISTEVA_ADMIN';

-- 3. Verify DBA role
SELECT grantee, granted_role
FROM dba_role_privs
WHERE grantee = 'CHRISTEVA_ADMIN';

-- 4. Verify tablespace sizes and autoextend
SELECT tablespace_name, file_name,
       ROUND(bytes / 1024 / 1024) AS size_mb,
       autoextensible,
       ROUND(maxbytes / 1024 / 1024) AS max_size_mb,
       increment_by
FROM dba_data_files
WHERE tablespace_name IN ('RCI_DATA', 'RCI_IDX');

-- 5. Verify temporary tablespace
SELECT tablespace_name, file_name,
       ROUND(bytes / 1024 / 1024) AS size_mb,
       autoextensible,
       ROUND(maxbytes / 1024 / 1024) AS max_size_mb,
       increment_by
FROM dba_temp_files
WHERE tablespace_name = 'RCI_TEMP';

-- 6. Verify archive log mode
SELECT name, log_mode
FROM v$database;
