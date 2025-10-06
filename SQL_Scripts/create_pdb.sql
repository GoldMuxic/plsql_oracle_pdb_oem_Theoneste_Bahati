-- Task 1: Create a new Pluggable Database (PDB)
ALTER SESSION SET CONTAINER = CDB$ROOT;

CREATE PLUGGABLE DATABASE ba_pdb_28497
ADMIN USER bahati_plsqlauca_28497 IDENTIFIED BY 123
FILE_NAME_CONVERT = (
  'C:\app\oracle\oradata\ORCL\pdbseed\',
  'C:\app\oracle\oradata\ORCL\ba_pdb_28497\'
);

-- Open the new PDB
ALTER PLUGGABLE DATABASE ba_pdb_28497 OPEN;
