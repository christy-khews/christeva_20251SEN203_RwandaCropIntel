
/*
Student: Christeva Ikuzwe
Student ID: 20251SEN203
Group: B
Project: Rwanda Crop Production and Market Intelligence System
Phase IV: Verify Constraints
*/

-- 1. Display all constraints
SELECT
    table_name,
    constraint_name,
    constraint_type,
    status,
    validated
FROM user_constraints
ORDER BY table_name, constraint_type;

-- 2. Count constraints by type and status
SELECT
    constraint_type,
    status,
    validated,
    COUNT(*) AS total_constraints
FROM user_constraints
GROUP BY constraint_type, status, validated
ORDER BY constraint_type;

-- 3. Verify that all constraints are enabled and validated
SELECT
    COUNT(*) AS invalid_or_disabled_constraints
FROM user_constraints
WHERE status <> 'ENABLED'
   OR validated <> 'VALIDATED';
