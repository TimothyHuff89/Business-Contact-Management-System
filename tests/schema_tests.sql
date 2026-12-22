/*
 * Business Contact Management System
 * Schema Verification Tests
 *
 * Database: PostgreSQL 17
 * Author: Timothy Huff
 *
 * Verifies the database structure and constraints
 * defined in schema.sql.
 *
 * Prerequisite: Execute database/schema.sql.
 */

-- ============================================================
-- Test 1: Verify Table Creation
-- Expected: Eight base tables in the public schema.
-- ============================================================

SELECT table_name
FROM information_schema.tables
WHERE table_schema = 'public'
    AND table_type = 'BASE TABLE'
ORDER BY table_name;


-- ============================================================
-- Test 2: Verify Constraint Counts
-- Expected:
--     FOREIGN KEY  = 11
--     PRIMARY KEY  = 8
--     UNIQUE       = 3
-- ============================================================

SELECT
    constraint_type,
    COUNT(*) AS constraint_count
FROM information_schema.table_constraints
WHERE table_schema = 'public'
    AND constraint_type IN (
        'PRIMARY KEY',
        'FOREIGN KEY',
        'UNIQUE'
    )
GROUP BY constraint_type
ORDER BY constraint_type;

-- ============================================================
-- Test 3: Verify NOT NULL Constraints
-- Expected: 30 non-nullable columns across eight tables.
-- ============================================================

SELECT
    table_name,
    COUNT(*) AS not_null_count
FROM information_schema.columns
WHERE table_schema = 'public'
    AND is_nullable = 'NO'
GROUP BY table_name
ORDER BY table_name;