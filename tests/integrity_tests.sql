/*
 * Business Contact Management System
 * Integrity Tests
 *
 * Database: PostgreSQL 17
 * Author: Timothy Huff
 *
 * Verifies entity integrity, referential integrity,
 * uniqueness, and nullability constraints.
 *
 * Prerequisite: Execute database/schema.sql.
 *
 * Test transactions are rolled back to prevent
 * permanent modification of database records.
 */

-- ============================================================
-- Test 1: Insert Valid Business
-- Expected: Record successfully inserted.
-- ============================================================

BEGIN;

INSERT INTO business (
    busno,
    busname,
    busphone,
    busaddress,
    busemail
)
VALUES (
    'B0001',
    'Test Business',
    '8165550100',
    '123 Test Street',
    'test@example.com'
);

SELECT *
FROM business
WHERE busno = 'B0001';

ROLLBACK;

-- Test 2: Verify duplicate primary keys are rejected
-- Expected result: Unique violation (SQLSTATE 23505)

BEGIN;

INSERT INTO business
    (busno, busname, busphone, busaddress, busemail)
VALUES
    ('B0001', 'Test Business', '8165550100',
     '123 Test Street', 'test@example.com');

INSERT INTO business
    (busno, busname, busphone, busaddress, busemail)
VALUES
    ('B0001', 'Second Business', '8165550101',
     '456 Test Street', 'test2@example.com');

ROLLBACK;

-- Test 3: Verify duplicate business names are rejected
-- Expected result: Unique violation (SQLSTATE 23505)

BEGIN;

INSERT INTO business
    (busno, busname, busphone, busaddress, busemail)
VALUES
    ('B0001', 'Test Business', '8165550100',
     '123 Test Street', 'test@example.com');

INSERT INTO business
    (busno, busname, busphone, busaddress, busemail)
VALUES
    ('B0002', 'Test Business', '8165550101',
     '456 Test Street', 'test2@example.com');

ROLLBACK;

-- Test 4: Verify required attributes reject NULL values
-- Expected result: Not-null violation (SQLSTATE 23502)

BEGIN;

INSERT INTO business
    (busno, busname, busphone, busaddress, busemail)
VALUES
    ('B0001', 'Test Business', '8165550100',
     NULL, 'test@example.com');

ROLLBACK;

-- Test 5: Verify invalid foreign keys are rejected
-- Expected result: Foreign key violation (SQLSTATE 23503)

BEGIN;

INSERT INTO businesscontact
    (contno, fname, lname, jobtitle, employer, emailaddress)
VALUES
    ('C0001', 'John', 'Smith', 'Manager',
     'B9999', 'john@example.com');

ROLLBACK;

-- Test 6: Verify nullable foreign keys accept NULL
-- Expected result: Successful insertion

BEGIN;

INSERT INTO businesscontact
    (contno, fname, lname, jobtitle, employer, emailaddress)
VALUES
    ('C0001', 'John', 'Smith', 'Manager',
     NULL, 'john@example.com');

SELECT * FROM businesscontact
WHERE contno = 'C0001';

ROLLBACK;

-- Test 7: Verify duplicate composite primary keys are rejected
-- Expected result: Unique violation (SQLSTATE 23505)

BEGIN;

INSERT INTO businesscontact
    (contno, fname, lname, jobtitle, employer, emailaddress)
VALUES
    ('C0001', 'John', 'Smith', 'Manager',
     NULL, 'john@example.com');

INSERT INTO contactphone
    (contno, phonetype, phonenumber)
VALUES
    ('C0001', 'Mobile', '8165550100');

INSERT INTO contactphone
    (contno, phonetype, phonenumber)
VALUES
    ('C0001', 'Home', '8165550101');

INSERT INTO contactphone
    (contno, phonetype, phonenumber)
VALUES
    ('C0001', 'Mobile', '8165550102');

ROLLBACK;

-- Test 8: Verify referenced business records
-- cannot be deleted
-- Expected result: Foreign key violation (SQLSTATE 23503)

BEGIN;

INSERT INTO business
    (busno, busname, busphone, busaddress, busemail)
VALUES
    ('B0001', 'Test Business', '8165550100',
     '123 Test Street', 'test@example.com');

INSERT INTO businesscontact
    (contno, fname, lname, jobtitle, employer, emailaddress)
VALUES
    ('C0001', 'John', 'Smith', 'Manager',
     'B0001', 'john@example.com');

DELETE FROM business
WHERE busno = 'B0001';

ROLLBACK;