-- Task 2: Create and delete a different Pluggable Database (PDB)
ALTER SESSION SET CONTAINER = CDB$ROOT;

CREATE PLUGGABLE DATABASE ba_to_delete_pdb_28497
  ADMIN USER ba_admin_28497 IDENTIFIED BY 123
  FILE_NAME_CONVERT = (
    'C:\home\oradata\ORCL\pdbseed\',
    'C:\home\oradata\ORCL\ba_to_delete_pdb_28497\'
  );

ALTER PLUGGABLE DATABASE ba_to_delete_pdb_28497 OPEN;

SELECT name, open_mode FROM v$pdbs WHERE name = 'BA_TO_DELETE_PDB_28497';

ALTER PLUGGABLE DATABASE ba_to_delete_pdb_28497 CLOSE IMMEDIATE;

DROP PLUGGABLE DATABASE ba_to_delete_pdb_28497 INCLUDING DATAFILES;

SELECT name FROM v$pdbs;
