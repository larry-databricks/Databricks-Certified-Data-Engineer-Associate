CREATE SCHEMA IF NOT EXISTS workspace.hr_db;

CREATE TABLE workspace.hr_db.employees (id INT, name STRING, salary DOUBLE, city STRING);

INSERT INTO workspace.hr_db.employees
VALUES (1, "Anna", 2500, "Paris"),
       (2, "Thomas", 3000, "London"),
       (3, "Bilal", 3500, "Paris"),
       (4, "Maya", 2000, "Paris"),
       (5, "Sophie", 2500, "London"),
       (6, "Adam", 3500, "London"),
       (7, "Ali", 3000, "Paris");

CREATE VIEW workspace.hr_db.paris_emplyees_vw
AS SELECT * FROM workspace.hr_db.employees WHERE city = 'Paris';

------------------------------------------------------

GRANT USE CATALOG ON CATALOG workspace TO hr_team;

GRANT SELECT, MODIFY, READ METADATA, CREATE TABLE ON SCHEMA workspace.hr_db TO hr_team;

GRANT USE SCHEMA ON SCHEMA workspace.hr_db TO hr_team;

GRANT SELECT ON VIEW workspace.hr_db.paris_emplyees_vw TO `adam@derar.cloud`;
GRANT USE CATALOG ON CATALOG workspace TO `adam@derar.cloud`;

GRANT USE SCHEMA ON SCHEMA workspace.hr_db TO `adam@derar.cloud`;

SHOW GRANTS ON SCHEMA workspace.hr_db;

SHOW GRANTS ON VIEW workspace.hr_db.paris_emplyees_vw;
