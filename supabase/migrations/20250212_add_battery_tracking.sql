-- Add battery level tracking to location_history table
ALTER TABLE location_history 
ADD COLUMN IF NOT EXISTS battery_level INTEGER,
ADD COLUMN IF NOT EXISTS is_low_battery_alert BOOLEAN DEFAULT FALSE;

-- Create index for low battery alerts
CREATE INDEX IF NOT EXISTS idx_location_history_low_battery 
ON location_history(user_id, is_low_battery_alert, created_at DESC);

-- Add comment
COMMENT ON COLUMN location_history.battery_level IS 'Device battery level at time of location update (0-100)';
COMMENT ON COLUMN location_history.is_low_battery_alert IS 'True if this location was sent due to low battery alert';
