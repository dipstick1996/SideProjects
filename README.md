# Mainframe API-to-DB2 Sample

This project is a small example of mapping a customer API request to a DB2 table using COBOL with embedded SQL.

## Project files

| File | Purpose |
|---|---|
| `API-DB2-Mapping.md` | Documents the sample API fields, DB2 columns, transformations, and response mapping |
| `Customer-Request.json` | Example customer creation request with synthetic data |
| `COBOL.cbl` | COBOL example that inserts mapped host-variable values into DB2 |
| `CUSTOMER-TABLE.sql` | DDL for the sample `APP.CUSTOMER` table |

## Sample flow

1. The API request fields are mapped to COBOL host variables.
2. The COBOL program inserts those values into `APP.CUSTOMER` using parameterized embedded SQL.
3. On success, the program commits; on failure, it displays the SQL code and rolls back.

`COBOL.cbl` currently uses preset example values matching `Customer-Request.json`. It does not parse JSON or implement an HTTP endpoint. An API adapter or service layer must supply the mapped values when integrating this example into a real API.

## DB2 setup

Review `CUSTOMER-TABLE.sql` and confirm that the `APP` schema is available in your DB2 environment before creating the table. The DDL defines the customer ID as the primary key and restricts status to `A` (active) or `I` (inactive).

## Build and run

The COBOL source contains embedded DB2 SQL. To build and run it, use the COBOL compiler, DB2 precompiler, and bind/deployment process configured for your z/OS and DB2 environment. Exact commands and connection setup depend on the site's toolchain and runtime; they are not included in this sample.

The sample has not been compiled or run against a live DB2 database. Validate the SQL and host-variable declarations with your DB2 precompiler before using it.

## Before using beyond a demo

- Replace preset host-variable values with values supplied by the API integration layer.
- Add the service's agreed response and error-handling behavior.
- Confirm DB2 schema, column definitions, null handling, and transaction ownership with your team.
- Keep credentials and real customer data out of source control; use synthetic values in examples.
