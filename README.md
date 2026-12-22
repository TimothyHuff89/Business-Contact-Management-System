# Business Contact Management System

A relational database management project developed using PostgreSQL
to organize business information, professional contacts, organizational
relationships, and communication history.

Originally developed as an academic database management project,
this repository has been reconstructed and expanded to include
schema validation and database integrity testing.

## Technologies

- PostgreSQL 17
- SQL
- pgAdmin 4
- Git and GitHub

## Features

- Business and professional contact management
- Multiple phone numbers and addresses per contact
- Supervisor and subordinate relationships
- Communication history tracking
- Primary and composite primary keys
- Foreign key relationships
- Referential integrity enforcement
- Transaction-based integrity testing

## Database Structure

The database consists of eight relational tables.

| Table | Description |
|-------|-------------|
| business | Stores business information |
| businesscontact | Stores professional contact information and employer relationships |
| contactphone | Stores contact phone numbers by type |
| contactaddress | Stores contact addresses by type |
| phonecalls | Records telephone communication history |
| email | Records email communication history |
| postalmail | Records postal communication history |
| subordinate | Defines supervisor and subordinate relationships |

## Database Constraints

The database implements the following structural constraints:

| Constraint | Count |
|------------|------:|
| Tables | 8 |
| Primary Keys | 8 |
| Foreign Keys | 11 |
| Unique Constraints | 3 |
| Non-Nullable Columns | 30 |

Composite primary keys are used to enforce uniqueness across
combinations of related attributes. Foreign key constraints
maintain referential integrity between related tables.

## Repository Structure

```text
Business-Contact-Management-System/
│   .gitattributes
│   .gitignore
│   README.md  
├───database
│       schema.sql    
└───tests
        integrity_tests.sql
        schema_tests.sql
```   

## Getting Started

### Prerequisites

- PostgreSQL 17 (tested version)
- pgAdmin 4 or the PostgreSQL command-line client

### Database Installation

1. Clone or download the repository.
2. Create an empty PostgreSQL database.

```sql
CREATE DATABASE bcms_test;
```

3. Connect to the newly created database.
4. Execute `database/schema.sql` to create the database structure.

Alternatively, execute the following command from the repository
root using the PostgreSQL command-line client:

```bash
psql -U postgres -d bcms_test -v ON_ERROR_STOP=1 --single-transaction -f database/schema.sql
```

## Testing

The repository includes two categories of database tests.

### Schema Validation

File: `tests/schema_tests.sql`

Validates the database structure using PostgreSQL's
information_schema views.

- Table existence
- Primary key constraints
- Foreign key constraints
- Unique constraints
- Non-nullable attributes

### Integrity Testing

File: `tests/integrity_tests.sql`

Validates database behavior through positive and negative
test cases.

| Test | Expected Result | Status |
|------|-----------------|--------|
| Valid record insertion | Accepted | Passed |
| Duplicate primary key | Rejected | Passed |
| Duplicate business name | Rejected | Passed |
| Missing required attribute | Rejected | Passed |
| Invalid foreign key | Rejected | Passed |
| Nullable foreign key | Accepted | Passed |
| Duplicate composite primary key | Rejected | Passed |
| Deletion of referenced business | Rejected | Passed |

All eight manual integrity test cases passed during development.

### Running Integrity Tests

Run each test individually against an empty test database.

1. Execute the transaction beginning with `BEGIN`.
2. Execute the SQL statements and verify the expected behavior.
3. Execute `ROLLBACK` separately to reset the transaction
   before proceeding to the next test.

Negative test cases intentionally generate PostgreSQL constraint
violations. These expected errors indicate successful enforcement
of the corresponding constraints.

## Engineering Concepts Demonstrated

- Relational database design
- Entity integrity
- Referential integrity
- Composite key implementation
- Data validation
- Transaction management
- Positive and negative testing
- Version control

## Future Improvements

- Automated integrity testing with exception handling
- Sample datasets for demonstration purposes
- Example queries using joins and aggregate functions
- Entity relationship diagram (ERD)
- Application-layer integration

## Author

Timothy Huff