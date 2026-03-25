-- Create user_subjects table for user-subject associations
CREATE TABLE user_subjects (
    id BIGSERIAL PRIMARY KEY,
    user_id BIGINT NOT NULL,
    subject_id BIGINT NOT NULL,
    subject_name VARCHAR(255) NOT NULL,
    is_active BOOLEAN NOT NULL DEFAULT true,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- Note: For H2 compatibility, we'll handle updated_at timestamps in the application layer
-- PostgreSQL triggers can be added in a separate migration if needed for production

-- Add foreign key constraint
ALTER TABLE user_subjects ADD CONSTRAINT fk_user_subjects_user 
    FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE CASCADE;

-- Add unique constraint to prevent duplicate user-subject assignments
ALTER TABLE user_subjects ADD CONSTRAINT uk_user_subject 
    UNIQUE (user_id, subject_id);

-- Add indexes for performance
CREATE INDEX idx_user_subjects_user_id ON user_subjects(user_id);
CREATE INDEX idx_user_subjects_subject_id ON user_subjects(subject_id);
CREATE INDEX idx_user_subjects_is_active ON user_subjects(is_active);

-- Add comments for documentation
COMMENT ON TABLE user_subjects IS 'Stores subject assignments for users (typically staff/teachers)';
COMMENT ON COLUMN user_subjects.id IS 'Primary key for user_subjects table';
COMMENT ON COLUMN user_subjects.user_id IS 'Foreign key reference to users table';
COMMENT ON COLUMN user_subjects.subject_id IS 'Foreign key reference to subjects table';
COMMENT ON COLUMN user_subjects.subject_name IS 'Denormalized subject name for easy access';
COMMENT ON COLUMN user_subjects.is_active IS 'Flag indicating if subject assignment is currently active';
COMMENT ON COLUMN user_subjects.created_at IS 'Timestamp when user-subject assignment was created';
COMMENT ON COLUMN user_subjects.updated_at IS 'Timestamp when user-subject assignment was last updated';
