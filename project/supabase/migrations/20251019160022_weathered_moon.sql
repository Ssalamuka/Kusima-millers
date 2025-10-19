/*
  # Create Quality Control Tables

  1. New Tables
    - `quality_tests`
      - `id` (uuid, primary key)
      - `test_number` (text, unique)
      - `batch_id` (uuid, references production_batches)
      - `product_id` (uuid, references products)
      - `test_date` (date)
      - `inspector_id` (uuid, references employees)
      - `moisture_content` (numeric)
      - `protein_content` (numeric)
      - `ash_content` (numeric)
      - `foreign_matter` (numeric)
      - `gluten_content` (numeric)
      - `falling_number` (numeric)
      - `overall_result` (text)
      - `notes` (text)
      - `created_at` (timestamp)
      - `updated_at` (timestamp)

    - `quality_standards`
      - `id` (uuid, primary key)
      - `product_id` (uuid, references products)
      - `parameter_name` (text)
      - `min_value` (numeric)
      - `max_value` (numeric)
      - `unit` (text)
      - `is_active` (boolean)

  2. Security
    - Enable RLS on both tables
    - Add policies for quality control team access
*/

CREATE TABLE IF NOT EXISTS quality_tests (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  test_number text UNIQUE NOT NULL,
  batch_id uuid REFERENCES production_batches(id) ON DELETE RESTRICT,
  product_id uuid REFERENCES products(id) ON DELETE RESTRICT NOT NULL,
  test_date date DEFAULT CURRENT_DATE,
  inspector_id uuid REFERENCES employees(id) ON DELETE RESTRICT NOT NULL,
  moisture_content numeric(5,2),
  protein_content numeric(5,2),
  ash_content numeric(5,2),
  foreign_matter numeric(5,2),
  gluten_content numeric(5,2),
  falling_number numeric(8,2),
  overall_result text DEFAULT 'pending' CHECK (overall_result IN ('pending', 'passed', 'failed', 'conditional')),
  notes text,
  created_at timestamptz DEFAULT now(),
  updated_at timestamptz DEFAULT now()
);

CREATE TABLE IF NOT EXISTS quality_standards (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  product_id uuid REFERENCES products(id) ON DELETE CASCADE NOT NULL,
  parameter_name text NOT NULL,
  min_value numeric(10,2),
  max_value numeric(10,2),
  unit text NOT NULL,
  is_active boolean DEFAULT true,
  UNIQUE(product_id, parameter_name)
);

ALTER TABLE quality_tests ENABLE ROW LEVEL SECURITY;
ALTER TABLE quality_standards ENABLE ROW LEVEL SECURITY;

CREATE POLICY "Authenticated users can read quality tests"
  ON quality_tests
  FOR SELECT
  TO authenticated
  USING (true);

CREATE POLICY "Quality control team can manage quality tests"
  ON quality_tests
  FOR ALL
  TO authenticated
  USING (
    EXISTS (
      SELECT 1 FROM employees 
      WHERE user_id = auth.uid() 
      AND department IN ('Quality Control', 'Management')
    )
  );

CREATE POLICY "Authenticated users can read quality standards"
  ON quality_standards
  FOR SELECT
  TO authenticated
  USING (true);

CREATE POLICY "Quality control team can manage quality standards"
  ON quality_standards
  FOR ALL
  TO authenticated
  USING (
    EXISTS (
      SELECT 1 FROM employees 
      WHERE user_id = auth.uid() 
      AND department IN ('Quality Control', 'Management')
    )
  );

CREATE TRIGGER update_quality_tests_updated_at
  BEFORE UPDATE ON quality_tests
  FOR EACH ROW
  EXECUTE FUNCTION update_updated_at_column();