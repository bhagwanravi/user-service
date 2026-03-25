-- Database creation script for user-service
-- Run this script as PostgreSQL superuser to create the database

-- Create the database if it doesn't exist
SELECT 'CREATE DATABASE user_service_db'
WHERE NOT EXISTS (SELECT FROM pg_database WHERE datname = 'user_service_db')\gexec

-- Grant privileges to the postgres user
GRANT ALL PRIVILEGES ON DATABASE user_service_db TO postgres;

-- Output confirmation
\echo 'Database user_service_db created and permissions granted'
