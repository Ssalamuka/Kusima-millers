/*
  # Create Helper Functions
  
  1. Helper Functions
    - `update_updated_at_column()` - Trigger function to automatically update updated_at timestamp
    
  2. Purpose
    - Ensures updated_at columns are automatically maintained across all tables
    - Eliminates manual timestamp management
*/

CREATE OR REPLACE FUNCTION update_updated_at_column()
RETURNS TRIGGER AS $$
BEGIN
  NEW.updated_at = now();
  RETURN NEW;
END;
$$ LANGUAGE plpgsql;