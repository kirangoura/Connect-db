-- Add creator_id to events table to link events to their creators
ALTER TABLE events ADD COLUMN creator_id BIGINT REFERENCES users(id) ON DELETE SET NULL;

CREATE INDEX idx_events_creator ON events(creator_id);
