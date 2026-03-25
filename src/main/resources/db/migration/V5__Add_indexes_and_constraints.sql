-- Add additional indexes for performance optimization
CREATE INDEX idx_users_academy_id ON users(academy_id);
CREATE INDEX idx_users_role ON users(role);
CREATE INDEX idx_users_status ON users(status);
CREATE INDEX idx_users_email ON users(email);
CREATE INDEX idx_users_username ON users(username);
CREATE INDEX idx_users_created_at ON users(created_at);

CREATE INDEX idx_batches_academy_id ON batches(academy_id);
CREATE INDEX idx_batches_course_id ON batches(course_id);
CREATE INDEX idx_batches_status ON batches(status);
CREATE INDEX idx_batches_start_date ON batches(start_date);
CREATE INDEX idx_batches_end_date ON batches(end_date);

-- Composite indexes for common query patterns
CREATE INDEX idx_users_academy_role ON users(academy_id, role);
CREATE INDEX idx_users_academy_status ON users(academy_id, status);
CREATE INDEX idx_users_role_status ON users(role, status);
CREATE INDEX idx_batches_academy_status ON batches(academy_id, status);

-- Note: PostgreSQL-specific features like regex constraints, triggers, and views are removed for H2 compatibility
-- These can be added in separate PostgreSQL-specific migrations if needed for production

-- Basic check constraints (compatible with both H2 and PostgreSQL)
ALTER TABLE users ADD CONSTRAINT chk_email_format 
    CHECK (email LIKE '%_@__%.__%');

ALTER TABLE users ADD CONSTRAINT chk_phone_format 
    CHECK (phone_number IS NULL OR LENGTH(TRIM(phone_number)) >= 10);

ALTER TABLE batches ADD CONSTRAINT chk_batch_code_length 
    CHECK (LENGTH(TRIM(batch_code)) >= 3);

-- Note: Batch current_strength updates will be handled in the application layer
-- PostgreSQL triggers can be added in a separate migration if needed for production
