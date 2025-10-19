/*
  # Create Purchase Orders Tables

  1. New Tables
    - `purchase_orders`
      - `id` (uuid, primary key)
      - `po_number` (text, unique)
      - `supplier_id` (uuid, references suppliers)
      - `employee_id` (uuid, references employees)
      - `order_date` (date)
      - `expected_delivery` (date)
      - `status` (text)
      - `total_amount` (numeric)
      - `notes` (text)
      - `created_at` (timestamp)
      - `updated_at` (timestamp)
    
    - `purchase_order_items`
      - `id` (uuid, primary key)
      - `purchase_order_id` (uuid, references purchase_orders)
      - `product_id` (uuid, references products)
      - `quantity` (numeric)
      - `unit_price` (numeric)
      - `total_price` (numeric)

  2. Security
    - Enable RLS on both tables
    - Add policies for procurement team access
*/

CREATE TABLE IF NOT EXISTS purchase_orders (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  po_number text UNIQUE NOT NULL,
  supplier_id uuid REFERENCES suppliers(id) ON DELETE RESTRICT NOT NULL,
  employee_id uuid REFERENCES employees(id) ON DELETE RESTRICT NOT NULL,
  order_date date DEFAULT CURRENT_DATE,
  expected_delivery date,
  status text DEFAULT 'draft' CHECK (status IN ('draft', 'pending', 'approved', 'ordered', 'received', 'cancelled')),
  total_amount numeric(12,2) DEFAULT 0,
  notes text,
  created_at timestamptz DEFAULT now(),
  updated_at timestamptz DEFAULT now()
);

CREATE TABLE IF NOT EXISTS purchase_order_items (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  purchase_order_id uuid REFERENCES purchase_orders(id) ON DELETE CASCADE NOT NULL,
  product_id uuid REFERENCES products(id) ON DELETE RESTRICT NOT NULL,
  quantity numeric(12,2) NOT NULL CHECK (quantity > 0),
  unit_price numeric(12,2) NOT NULL CHECK (unit_price >= 0),
  total_price numeric(12,2) GENERATED ALWAYS AS (quantity * unit_price) STORED
);

ALTER TABLE purchase_orders ENABLE ROW LEVEL SECURITY;
ALTER TABLE purchase_order_items ENABLE ROW LEVEL SECURITY;

CREATE POLICY "Authenticated users can read purchase orders"
  ON purchase_orders
  FOR SELECT
  TO authenticated
  USING (true);

CREATE POLICY "Procurement team can manage purchase orders"
  ON purchase_orders
  FOR ALL
  TO authenticated
  USING (
    EXISTS (
      SELECT 1 FROM employees 
      WHERE user_id = auth.uid() 
      AND department IN ('Procurement', 'Management')
    )
  );

CREATE POLICY "Authenticated users can read purchase order items"
  ON purchase_order_items
  FOR SELECT
  TO authenticated
  USING (true);

CREATE POLICY "Procurement team can manage purchase order items"
  ON purchase_order_items
  FOR ALL
  TO authenticated
  USING (
    EXISTS (
      SELECT 1 FROM employees 
      WHERE user_id = auth.uid() 
      AND department IN ('Procurement', 'Management')
    )
  );

CREATE TRIGGER update_purchase_orders_updated_at
  BEFORE UPDATE ON purchase_orders
  FOR EACH ROW
  EXECUTE FUNCTION update_updated_at_column();