-- Create user_batches junction table (many-to-many relationship between users and batches)
CREATE TABLE user_batches (
    user_id BIGINT NOT NULL,
    batch_id BIGINT NOT NULL,
    enrolled_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    enrolled_by BIGINT,
    status VARCHAR(20) NOT NULL DEFAULT 'ACTIVE' CHECK (status IN ('ACTIVE', 'COMPLETED', 'DROPPED', 'SUSPENDED')),
    PRIMARY KEY (user_id, batch_id)
);

-- Add foreign key constraints
ALTER TABLE user_batches ADD CONSTRAINT fk_user_batches_user 
    FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE CASCADE;

ALTER TABLE user_batches ADD CONSTRAINT fk_user_batches_batch 
    FOREIGN KEY (batch_id) REFERENCES batches(id) ON DELETE CASCADE;

-- Add indexes for performance
CREATE INDEX idx_user_batches_user_id ON user_batches(user_id);
CREATE INDEX idx_user_batches_batch_id ON user_batches(batch_id);
CREATE INDEX idx_user_batches_status ON user_batches(status);

-- Add comments for documentation
COMMENT ON TABLE user_batches IS 'Junction table for many-to-many relationship between users and batches';
COMMENT ON COLUMN user_batches.user_id IS 'Foreign key reference to users table';
COMMENT ON COLUMN user_batches.batch_id IS 'Foreign key reference to batches table';
COMMENT ON COLUMN user_batches.enrolled_at IS 'Timestamp when user was enrolled in batch';
COMMENT ON COLUMN user_batches.enrolled_by IS 'User ID who performed the enrollment';
COMMENT ON COLUMN user_batches.status IS 'Enrollment status: ACTIVE, COMPLETED, DROPPED, SUSPENDED';
