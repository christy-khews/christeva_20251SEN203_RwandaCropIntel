
/*
====================================================
Name: Christeva Ikuzwe
Student ID: 20251SEN203
Group: B
Project: Rwanda Crop Production and Market Intelligence System
Phase III - Task 4: Archive Logging
====================================================

ARCHIVELOG is configured at the Container Database (CDB)
level because redo log files and database recovery are
managed by the entire CDB. Individual PDBs share the
CDB's redo and recovery infrastructure. Therefore, a
single PDB cannot independently enable ARCHIVELOG mode.
*/

-- Check current archive log mode
SELECT name, log_mode
FROM v$database;

-- On local installations only, SYSDBA may enable
-- ARCHIVELOG after shutting down and mounting the CDB.
-- Do not execute this section on a shared lab server.
--
-- SHUTDOWN IMMEDIATE;
-- STARTUP MOUNT;
-- ALTER DATABASE ARCHIVELOG;
-- ALTER DATABASE OPEN;
