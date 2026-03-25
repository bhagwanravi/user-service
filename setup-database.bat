@echo off
echo Setting up PostgreSQL database for user-service...

REM Check if PostgreSQL is running on port 5433
netstat -an | findstr ":5433" >nul
if %errorlevel% neq 0 (
    echo WARNING: PostgreSQL may not be running on port 5433
    echo Please ensure PostgreSQL server is started
    pause
)

REM Try to create database using psql
echo Creating database user_service_db...
psql -h localhost -p 5433 -U postgres -d postgres -f create-database.sql

if %errorlevel% equ 0 (
    echo Database setup completed successfully!
) else (
    echo Database setup failed. Please check PostgreSQL connection and credentials.
    echo Make sure PostgreSQL is running and user 'postgres' has necessary permissions.
)

pause
