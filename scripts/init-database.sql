-- Database initialization script for user-service
-- Run this script as PostgreSQL superuser (postgres)

-- Create the database if it doesn't exist
SELECT 'CREATE DATABASE user_service_db'
WHERE NOT EXISTS (SELECT FROM pg_database WHERE datname = 'user_service_db')\gexec

-- Grant privileges to the postgres user
GRANT ALL PRIVILEGES ON DATABASE user_service_db TO postgres;
