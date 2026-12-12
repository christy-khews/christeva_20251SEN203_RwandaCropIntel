
/*
====================================================
Name: Christeva Ikuzwe
Student ID: 20251SEN203
Group: B
Project: Rwanda Crop Production and Market Intelligence System
Phase III - Task 2: Create PDB Admin User
====================================================
*/

-- Switch to project PDB
ALTER SESSION SET CONTAINER =
B_20251SEN203_CHRISTEVA_RCI_DB;

-- Admin user was created during PDB creation.
-- Grant DBA role and verify it.
GRANT DBA TO christeva_admin;

SELECT username, account_status
FROM dba_users
WHERE username = 'CHRISTEVA_ADMIN';

SELECT grantee, granted_role
FROM dba_role_privs
WHERE grantee = 'CHRISTEVA_ADMIN';
