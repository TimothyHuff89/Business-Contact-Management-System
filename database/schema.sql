/*
 * Business Contact Management System
 * Database Schema
 *
 * Database: PostgreSQL 17
 * Author: Timothy Huff
 *
 * Defines the relational database structure, entity constraints,
 * and referential integrity rules.
 */

-- ============================================================
-- Business
-- Stores business information and contact details.
-- ============================================================

CREATE TABLE business (
    busno       VARCHAR(5)  NOT NULL,
    busname     VARCHAR(20) NOT NULL,
    busphone    VARCHAR(10) NOT NULL,
    busaddress  VARCHAR(50) NOT NULL,
    busemail    VARCHAR(20) NOT NULL,

    CONSTRAINT business_pkey PRIMARY KEY (busno),
    CONSTRAINT business_busname_key UNIQUE (busname),
    CONSTRAINT business_busphone_key UNIQUE (busphone)
);

-- ============================================================
-- Business Contact
-- Stores individual contact information and employment details.
-- ============================================================

CREATE TABLE businesscontact (
    contno          VARCHAR(5)   NOT NULL,
    salutation      VARCHAR(10),
    fname           VARCHAR(15)  NOT NULL,
    lname           VARCHAR(15)  NOT NULL,
    jobtitle        VARCHAR(15)  NOT NULL,
    employer        VARCHAR(5),
    manager         VARCHAR(30),
    secretary       VARCHAR(30),
    emailaddress    VARCHAR(30)  NOT NULL,
    notes           VARCHAR(500),

    CONSTRAINT businesscontact_pkey
        PRIMARY KEY (contno),

    CONSTRAINT businesscontact_emailaddress_key
        UNIQUE (emailaddress),

    CONSTRAINT businesscontact_employer_fkey
        FOREIGN KEY (employer)
        REFERENCES business(busno)
);

-- ============================================================
-- Contact Phone
-- Stores multiple phone numbers associated with a contact.
-- ============================================================

CREATE TABLE contactphone (
    contno          VARCHAR(5)  NOT NULL,
    phonetype       VARCHAR(10) NOT NULL,
    phonenumber     VARCHAR(10) NOT NULL,

    CONSTRAINT contactphone_pkey
        PRIMARY KEY (contno, phonetype),

    CONSTRAINT contactphone_contno_fkey
        FOREIGN KEY (contno)
        REFERENCES businesscontact(contno)
);

-- ============================================================
-- Contact Address
-- Stores multiple addresses associated with a contact.
-- ============================================================

CREATE TABLE contactaddress (
    contno          VARCHAR(5)  NOT NULL,
    addresstype     VARCHAR(10) NOT NULL,
    address         VARCHAR(50) NOT NULL,

    CONSTRAINT contactaddress_pkey
        PRIMARY KEY (contno, addresstype),

    CONSTRAINT contactaddress_contno_fkey
        FOREIGN KEY (contno)
        REFERENCES businesscontact(contno)
);

-- ============================================================
-- Phone Calls
-- Records telephone interactions between businesses and contacts.
-- ============================================================

CREATE TABLE phonecalls (
    eventno         VARCHAR(10)  NOT NULL,
    date            DATE         NOT NULL,
    notes           VARCHAR(500),
    busno           VARCHAR(5)   NOT NULL,
    contno          VARCHAR(5)   NOT NULL,

    CONSTRAINT phonecalls_pkey
        PRIMARY KEY (eventno),

    CONSTRAINT phonecalls_busno_fkey
        FOREIGN KEY (busno)
        REFERENCES business(busno),

    CONSTRAINT phonecalls_contno_fkey
        FOREIGN KEY (contno)
        REFERENCES businesscontact(contno)
);

-- ============================================================
-- Email
-- Records email interactions between businesses and contacts.
-- ============================================================

CREATE TABLE email (
    eventno         VARCHAR(10)  NOT NULL,
    date            DATE         NOT NULL,
    notes           VARCHAR(500),
    busno           VARCHAR(5)   NOT NULL,
    contno          VARCHAR(5)   NOT NULL,

    CONSTRAINT email_pkey
        PRIMARY KEY (eventno),

    CONSTRAINT email_busno_fkey
        FOREIGN KEY (busno)
        REFERENCES business(busno),

    CONSTRAINT email_contno_fkey
        FOREIGN KEY (contno)
        REFERENCES businesscontact(contno)
);

-- ============================================================
-- Postal Mail
-- Records postal correspondence between businesses and contacts.
-- ============================================================

CREATE TABLE postalmail (
    eventno         VARCHAR(10)  NOT NULL,
    date            DATE         NOT NULL,
    notes           VARCHAR(500),
    busno           VARCHAR(5)   NOT NULL,
    contno          VARCHAR(5)   NOT NULL,

    CONSTRAINT postalmail_pkey
        PRIMARY KEY (eventno),

    CONSTRAINT postalmail_busno_fkey
        FOREIGN KEY (busno)
        REFERENCES business(busno),

    CONSTRAINT postalmail_contno_fkey
        FOREIGN KEY (contno)
        REFERENCES businesscontact(contno)
);

-- ============================================================
-- Subordinate
-- Defines supervisory relationships between business contacts.
-- ============================================================

CREATE TABLE subordinate (
    supervisorcontno    VARCHAR(5) NOT NULL,
    subordinatecontno   VARCHAR(5) NOT NULL,

    CONSTRAINT subordinate_pkey
        PRIMARY KEY (supervisorcontno, subordinatecontno),

    CONSTRAINT subordinate_supervisorcontno_fkey
        FOREIGN KEY (supervisorcontno)
        REFERENCES businesscontact(contno),

    CONSTRAINT subordinate_subordinatecontno_fkey
        FOREIGN KEY (subordinatecontno)
        REFERENCES businesscontact(contno)
);