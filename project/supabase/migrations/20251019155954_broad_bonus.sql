/*
  # Create Inventory Management Tables

  1. New Tables
    - `inventory`
      - `id` (uuid, primary key)
      - `product_id` (uuid, references products)
      - `batch_number` (text)
      - `quantity` (numeric)
      - `unit_cost` (numeric)
      - `expiry_date` (date)
      - `location` (text)
      - `status` (text)
      - `received_date` (date)
      - `created_at` (timestamp)
      - `updated_at` (timestamp)

    - `inventory_transactions`
      - `id` (uuid, primary key)
      - `product_id` (uuid, references products)
      - `transaction_type` (text) - in, out, adjustment
      - `quantity` (numeric)
      - `unit_cost` (numeric)
      - `batch_number` (text)
      - `reference_id` (uuid) - links to PO, SO, or production batch
      - `reference_type` (text)
      - `employee_id` (uuid, references employees)
      - `notes` (text)
      - `transaction_date` (timestamp)

  2. Security
    - Enable RLS on both tables
    - Add policies for inventory team access
*/

CREATE TABLE IF NOT EXISTS inventory (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  product_id uuid REFERENCES products(id) ON DELETE RESTRICT NOT NULL,
  batch_number text NOT NULL,
  quantity numeric(12,2) NOT NULL DEFAULT 0,
  unit_cost numeric(12,2) NOT NULL DEFAULT 0,
  expiry_date date,
  location text DEFAULT 'Main Warehouse',
  status text DEFAULT 'available' CHECK (status IN ('available', 'reserved', 'expired', 'damaged')),
  received_date date DEFAULT CURRENT_DATE,
  created_at timestamptz DEFAULT now(),
  updated_at timestamptz DEFAULT now(),
  UNIQUE(product_id, batch_number)
);

CREATE TABLE IF NOT EXISTS inventory_transactions (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  product_id uuid REFERENCES products(id) ON DELETE RESTRICT NOT NULL,
  transaction_type text NOT NULL CHECK (transaction_type IN ('in', 'out', 'adjustment')),
  quantity numeric(12,2) NOT NULL,
  unit_cost numeric(12,2) DEFAULT 0,
  batch_number text,
  reference_id uuid,
  reference_type text CHECK (reference_type IN ('purchase_order', 'sales_order', 'production_batch', 'adjustment')),
  employee_id uuid REFERENCES employees(id) ON DELETE RESTRICT NOT NULL,
  notes text,
  transaction_date timestamptz DEFAULT now()
);

ALTER TABLE inventory ENABLE ROW LEVEL SECURITY;
ALTER TABLE inventory_transactions ENABLE ROW LEVEL SECURITY;

CREATE POLICY "Authenticated users can read inventory"
  ON inventory
  FOR SELECT
  TO authenticated
  USING (true);

CREATE POLICY "Inventory team can manage inventory"
  ON inventory
  FOR ALL
  TO authenticated
  USING (
    EXISTS (
      SELECT 1 FROM employees 
      WHERE user_id = auth.uid() 
      AND department IN ('Inventory', 'Production', 'Management')
    )
  );

CREATE POLICY "Authenticated users can read inventory transactions"
  ON inventory_transactions
  FOR SELECT
  TO authenticated
  USING (true);

CREATE POLICY "Inventory team can manage inventory transactions"
  ON inventory_transactions
  FOR ALL
  TO authenticated
  USING (
    EXISTS (
      SELECT 1 FROM employees 
      WHERE user_id = auth.uid() 
      AND department IN ('Inventory', 'Production', 'Management')
    )
  );

CREATE TRIGGER update_inventory_updated_at
  BEFORE UPDATE ON inventory
  FOR EACH ROW
  EXECUTE FUNCTION update_updated_at_column();