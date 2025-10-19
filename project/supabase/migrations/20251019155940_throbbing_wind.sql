/*
  # Create Products Table

  1. New Tables
    - `products`
      - `id` (uuid, primary key)
      - `product_code` (text, unique)
      - `name` (text)
      - `description` (text)
      - `category` (text)
      - `type` (text) - raw_material, finished_product, packaging
      - `unit_of_measure` (text)
      - `unit_price` (numeric)
      - `minimum_stock` (numeric)
      - `maximum_stock` (numeric)
      - `status` (text, default 'active')
      - `created_at` (timestamp)
      - `updated_at` (timestamp)

  2. Security
    - Enable RLS on `products` table
    - Add policies for authenticated users to manage product data
*/

CREATE TABLE IF NOT EXISTS products (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  product_code text UNIQUE NOT NULL,
  name text NOT NULL,
  description text,
  category text NOT NULL,
  type text NOT NULL CHECK (type IN ('raw_material', 'finished_product', 'packaging', 'supplies')),
  unit_of_measure text NOT NULL DEFAULT 'kg',
  unit_price numeric(12,2) DEFAULT 0,
  minimum_stock numeric(12,2) DEFAULT 0,
  maximum_stock numeric(12,2) DEFAULT 0,
  status text DEFAULT 'active' CHECK (status IN ('active', 'inactive', 'discontinued')),
  created_at timestamptz DEFAULT now(),
  updated_at timestamptz DEFAULT now()
);

ALTER TABLE products ENABLE ROW LEVEL SECURITY;

CREATE POLICY "Authenticated users can read products"
  ON products
  FOR SELECT
  TO authenticated
  USING (true);

CREATE POLICY "Authorized users can manage products"
  ON products
  FOR ALL
  TO authenticated
  USING (
    EXISTS (
      SELECT 1 FROM employees 
      WHERE user_id = auth.uid() 
      AND department IN ('Procurement', 'Production', 'Inventory', 'Management')
    )
  );

CREATE TRIGGER update_products_updated_at
  BEFORE UPDATE ON products
  FOR EACH ROW
  EXECUTE FUNCTION update_updated_at_column();