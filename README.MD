Report On Oracle Database Environment Assignment 

Student: Bahati Theoneste
ID: 28497
Course: Advanced Database Management (PL/SQL AUCA)
Assignment: Oracle Database Environment (CDBs, PDBs & OEM)



This assignment focused on creating and managing Container and Pluggable Databases (CDBs & PDBs) in Oracle 21c, and setting up Oracle Enterprise Manager Express (OEM Express) for database monitoring and administration.

Environment Setup
Oracle Version: Oracle Database 21c Enterprise Edition

Task 1 — Create a Pluggable Database

Connected as SYSDBA and verified root container.

Created the PDB using:

CREATE PLUGGABLE DATABASE ba_pdb_28497
ADMIN USER bahati_plsqlauca_28497 IDENTIFIED BY 123
FILE_NAME_CONVERT = (
  'C:\home\oradata\ORCL\pdbseed\',
  'C:\home\oradata\ORCL\ba_pdb_28497\'
);


Opened and saved state:

ALTER PLUGGABLE DATABASE ba_pdb_28497 OPEN;
ALTER PLUGGABLE DATABASE ba_pdb_28497 SAVE STATE;


Result: ba_pdb_28497 created and opened successfully.

Task 2 — Create and Delete a PDB

Switched to the root container:

ALTER SESSION SET CONTAINER = CDB$ROOT;


Created another PDB with the required naming format:

CREATE PLUGGABLE DATABASE ba_to_delete_pdb_28497
  ADMIN USER ba_admin_28497 IDENTIFIED BY 123
  FILE_NAME_CONVERT = (
    'C:\home\oradata\ORCL\pdbseed\',
    'C:\home\oradata\ORCL\ba_to_delete_pdb_28497\'
  );


Opened the new PDB and confirmed its status:

ALTER PLUGGABLE DATABASE ba_to_delete_pdb_28497 OPEN;
SELECT name, open_mode FROM v$pdbs WHERE name = 'BA_TO_DELETE_PDB_28497';


Deleted the PDB after verification:

ALTER PLUGGABLE DATABASE ba_to_delete_pdb_28497 CLOSE IMMEDIATE;
DROP PLUGGABLE DATABASE ba_to_delete_pdb_28497 INCLUDING DATAFILES;

PDB ba_to_delete_pdb_28497 was successfully created, opened, verified, and deleted

Task 3 — Configure and Access OEM Express

Enabled OEM HTTPS port 5501:

EXEC DBMS_XDB_CONFIG.SETHTTPSPORT(5501);


Verified listener:

lsnrctl status
netstat -an | find "5501"


Opened OEM Express:

https://localhost:5501/em and Successfully logged in.