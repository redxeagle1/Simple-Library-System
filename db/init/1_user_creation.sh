#!/bin/bash
set -e

# opening the oracle engine
sqlplus -s / as sysdba <<EOF

-- this exists the oracle if any error occurred mid session
WHENEVER SQLERROR EXIT SQL.SQLCODE;

-- change the session into the working db to be able to create schemas
ALTER SESSION SET CONTAINER = FREEPDB1;

-- schema = user 
CREATE USER IF NOT EXISTS librarian IDENTIFIED BY "${LIBRARIAN_PWD}"; -- making user named librarian with pass of **

-- grant permission of login and create table
GRANT CONNECT, RESOURCE, CREATE VIEW TO librarian;

-- This allows blog_user to use space in the default users tablespace.
ALTER USER librarian QUOTA UNLIMITED ON USERS;

EXIT;
EOF