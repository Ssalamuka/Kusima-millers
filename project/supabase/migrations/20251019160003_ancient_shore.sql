/*
  # Create Production Management Tables

  1. New Tables
    - `production_batches`
      - `id` (uuid, primary key)
      - `batch_number` (text, unique)
      - `product_id` (uuid, references products)
      - `planned_quantity` (numeric)
      - `actual_quantity` (numeric)
      - `start_date` (timestamp)
      - `end_date` (timestamp)
      - `status` (text)
      - `mill_line` (text)
      - `employee_id` (uuid, references employees)
      - `notes` (text)
      - `created_at` (timestamp)
      - `updated_at` (timestamp)

    - `production_inputs`
      - `id` (uuid, primary key)
      - `batch_id` (uuid, references production_batches)
      - `product_id` (uuid, references products)
      - `quantity_used` (numeric)
      - `batch_number` (text)

  2. Security
    - Enable RLS on both tables
    - Add policies for production team access
*/

CREATE TABLE IF NOT EXISTS production_batches (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  batch_number text UNIQUE NOT NULL,
  product_id uuid REFERENCES products(id) ON DELETE RESTRICT NOT NULL,
  planned_quantity numeric(12,2) NOT NULL CHECK (planned_quantity > 0),
  actual_quantity numeric(12,2) DEFAULT 0,
  start_date timestamptz,
  end_date timestamptz,
  status text DEFAULT 'planned' CHECK (status IN ('planned', 'in_progress', 'completed', 'cancelled')),
  mill_line text NOT NULL,
  employee_id uuid REFERENCES employees(id) ON DELETE RESTRICT NOT NULL,
  notes text,
  created_at timestamptz DEFAULT now(),
  updated_at timestamptz DEFAULT now()
);

CREATE TABLE IF NOT EXISTS production_inputs (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  batch_id uuid REFERENCES production_batches(id) ON DELETE CASCADE NOT NULL,
  product_id uuid REFERENCES products(id) ON DELETE RESTRICT NOT NULL,
  quantity_used numeric(12,2) NOT NULL CHECK (quantity_used > 0),
  batch_number text NOT NULL
);

ALTER TABLE production_batches ENABLE ROW LEVEL SECURITY;
ALTER TABLE production_inputs ENABLE ROW LEVEL SECURITY;

CREATE POLICY "Authenticated users can read production batches"
  ON production_batches
  FOR SELECT
  TO authenticated
  USING (true);

CREATE POLICY "Production team can manage production batches"
  ON production_batches
  FOR ALL
  TO authenticated
  USING (
    EXISTS (
      SELECT 1 FROM employees 
      WHERE user_id = auth.uid() 
      AND department IN ('Production', 'Management')
    )
  );

CREATE POLICY "Authenticated users can read production inputs"
  ON production_inputs
  FOR SELECT
  TO authenticated
  USING (true);

CREATE POLICY "Production team can manage production inputs"
  ON production_inputs
  FOR ALL
  TO authenticated
  USING (
    EXISTS (
      SELECT 1 FROM employees 
      WHERE user_id = auth.uid() 
      AND department IN ('Production', 'Management')
    )
  );

CREATE TRIGGER update_production_batches_updated_at
  BEFORE UPDATE ON production_batches
  FOR EACH ROW
  EXECUTE FUNCTION update_updated_at_column();