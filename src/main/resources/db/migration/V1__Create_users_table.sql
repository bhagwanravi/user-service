-- Create users table
CREATE TABLE users (
    id BIGSERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    password VARCHAR(255) NOT NULL,
    first_name VARCHAR(255) NOT NULL,
    last_name VARCHAR(255) NOT NULL,
    phone_number VARCHAR(50),
    role VARCHAR(20) NOT NULL CHECK (role IN ('ADMIN', 'STAFF', 'STUDENT', 'PARENT')),
    status VARCHAR(20) NOT NULL CHECK (status IN ('ACTIVE', 'INACTIVE', 'SUSPENDED', 'PENDING_APPROVAL')),
    academy_id BIGINT NOT NULL,
    profile_image_url VARCHAR(500),
    date_of_birth TIMESTAMP,
    address TEXT,
    emergency_contact VARCHAR(255),
    emergency_phone VARCHAR(50),
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    created_by BIGINT,
    updated_by BIGINT
);

-- Note: For H2 compatibility, we'll handle updated_at timestamps in the application layer
-- PostgreSQL triggers can be added in a separate migration if needed for production

-- Add comments for documentation
COMMENT ON TABLE users IS 'Stores user profile information for the academy management system';
COMMENT ON COLUMN users.id IS 'Primary key for users table';
COMMENT ON COLUMN users.username IS 'Unique username for user login';
COMMENT ON COLUMN users.email IS 'Unique email address for user';
COMMENT ON COLUMN users.password IS 'Encrypted password hash';
COMMENT ON COLUMN users.first_name IS 'User first name';
COMMENT ON COLUMN users.last_name IS 'User last name';
COMMENT ON COLUMN users.phone_number IS 'User phone number';
COMMENT ON COLUMN users.role IS 'User role: ADMIN, STAFF, STUDENT, PARENT';
COMMENT ON COLUMN users.status IS 'User status: ACTIVE, INACTIVE, SUSPENDED, PENDING_APPROVAL';
COMMENT ON COLUMN users.academy_id IS 'Foreign key reference to academy for multi-tenancy';
COMMENT ON COLUMN users.profile_image_url IS 'URL to user profile image';
COMMENT ON COLUMN users.date_of_birth IS 'User date of birth';
COMMENT ON COLUMN users.address IS 'User address information';
COMMENT ON COLUMN users.emergency_contact IS 'Emergency contact person name';
COMMENT ON COLUMN users.emergency_phone IS 'Emergency contact phone number';
COMMENT ON COLUMN users.created_at IS 'Timestamp when user record was created';
COMMENT ON COLUMN users.updated_at IS 'Timestamp when user record was last updated';
COMMENT ON COLUMN users.created_by IS 'User ID who created this record';
COMMENT ON COLUMN users.updated_by IS 'User ID who last updated this record';
