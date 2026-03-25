-- Create batches table
CREATE TABLE batches (
    id BIGSERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    batch_code VARCHAR(100) NOT NULL UNIQUE,
    description TEXT,
    academy_id BIGINT NOT NULL,
    course_id BIGINT,
    max_capacity INTEGER,
    current_strength INTEGER NOT NULL DEFAULT 0,
    start_date TIMESTAMP,
    end_date TIMESTAMP,
    status VARCHAR(50) NOT NULL,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- Note: For H2 compatibility, we'll handle updated_at timestamps in the application layer
-- PostgreSQL triggers can be added in a separate migration if needed for production

-- Add constraints
ALTER TABLE batches ADD CONSTRAINT chk_current_strength_non_negative 
    CHECK (current_strength >= 0);

ALTER TABLE batches ADD CONSTRAINT chk_max_capacity_positive 
    CHECK (max_capacity IS NULL OR max_capacity > 0);

ALTER TABLE batches ADD CONSTRAINT chk_current_strength_not_exceed_capacity 
    CHECK (max_capacity IS NULL OR current_strength <= max_capacity);

ALTER TABLE batches ADD CONSTRAINT chk_end_date_after_start_date 
    CHECK (end_date IS NULL OR start_date IS NULL OR end_date >= start_date);

-- Add comments for documentation
COMMENT ON TABLE batches IS 'Stores batch information for course management';
COMMENT ON COLUMN batches.id IS 'Primary key for batches table';
COMMENT ON COLUMN batches.name IS 'Batch display name';
COMMENT ON COLUMN batches.batch_code IS 'Unique batch identifier code';
COMMENT ON COLUMN batches.description IS 'Batch description and details';
COMMENT ON COLUMN batches.academy_id IS 'Foreign key reference to academy for multi-tenancy';
COMMENT ON COLUMN batches.course_id IS 'Foreign key reference to course';
COMMENT ON COLUMN batches.max_capacity IS 'Maximum number of students allowed in batch';
COMMENT ON COLUMN batches.current_strength IS 'Current number of students enrolled in batch';
COMMENT ON COLUMN batches.start_date IS 'Batch start date';
COMMENT ON COLUMN batches.end_date IS 'Batch end date';
COMMENT ON COLUMN batches.status IS 'Batch status (ACTIVE, COMPLETED, CANCELLED, etc.)';
COMMENT ON COLUMN batches.created_at IS 'Timestamp when batch record was created';
COMMENT ON COLUMN batches.updated_at IS 'Timestamp when batch record was last updated';
