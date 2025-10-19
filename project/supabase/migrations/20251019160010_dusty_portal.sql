/*
  # Create Sales Management Tables

  1. New Tables
    - `customers`
      - `id` (uuid, primary key)
      - `customer_code` (text, unique)
      - `name` (text)
      - `contact_person` (text)
      - `email` (text)
      - `phone` (text)
      - `address` (text)
      - `city` (text)
      - `payment_terms` (text)
      - `status` (text)
      - `created_at` (timestamp)
      - `updated_at` (timestamp)

    - `sales_orders`
      - `id` (uuid, primary key)
      - `so_number` (text, unique)
      - `customer_id` (uuid, references customers)
      - `employee_id` (uuid, references employees)
      - `order_date` (date)
      - `delivery_date` (date)
      - `status` (text)
      - `payment_method` (text)
      - `payment_status` (text)
      - `total_amount` (numeric)
      - `notes` (text)
      - `created_at` (timestamp)
      - `updated_at` (timestamp)

    - `sales_order_items`
      - `id` (uuid, primary key)
      - `sales_order_id` (uuid, references sales_orders)
      - `product_id` (uuid, references products)
      - `quantity` (numeric)
      - `unit_price` (numeric)
      - `total_price` (numeric)

  2. Security
    - Enable RLS on all tables
    - Add policies for sales team access
*/

CREATE TABLE IF NOT EXISTS customers (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  customer_code text UNIQUE NOT NULL,
  name text NOT NULL,
  contact_person text,
  email text,
  phone text,
  address text,
  city text,
  payment_terms text DEFAULT '30 days',
  status text DEFAULT 'active' CHECK (status IN ('active', 'inactive', 'suspended')),
  created_at timestamptz DEFAULT now(),
  updated_at timestamptz DEFAULT now()
);

CREATE TABLE IF NOT EXISTS sales_orders (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  so_number text UNIQUE NOT NULL,
  customer_id uuid REFERENCES customers(id) ON DELETE RESTRICT NOT NULL,
  employee_id uuid REFERENCES employees(id) ON DELETE RESTRICT NOT NULL,
  order_date date DEFAULT CURRENT_DATE,
  delivery_date date,
  status text DEFAULT 'draft' CHECK (status IN ('draft', 'confirmed', 'in_transit', 'delivered', 'cancelled')),
  payment_method text DEFAULT 'bank_transfer' CHECK (payment_method IN ('cash', 'bank_transfer', 'mtn_mobile_money', 'airtel_money', 'credit')),
  payment_status text DEFAULT 'pending' CHECK (payment_status IN ('pending', 'partial', 'paid', 'overdue')),
  total_amount numeric(12,2) DEFAULT 0,
  notes text,
  created_at timestamptz DEFAULT now(),
  updated_at timestamptz DEFAULT now()
);

CREATE TABLE IF NOT EXISTS sales_order_items (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  sales_order_id uuid REFERENCES sales_orders(id) ON DELETE CASCADE NOT NULL,
  product_id uuid REFERENCES products(id) ON DELETE RESTRICT NOT NULL,
  quantity numeric(12,2) NOT NULL CHECK (quantity > 0),
  unit_price numeric(12,2) NOT NULL CHECK (unit_price >= 0),
  total_price numeric(12,2) GENERATED ALWAYS AS (quantity * unit_price) STORED
);

ALTER TABLE customers ENABLE ROW LEVEL SECURITY;
ALTER TABLE sales_orders ENABLE ROW LEVEL SECURITY;
ALTER TABLE sales_order_items ENABLE ROW LEVEL SECURITY;

CREATE POLICY "Authenticated users can read customers"
  ON customers
  FOR SELECT
  TO authenticated
  USING (true);

CREATE POLICY "Sales team can manage customers"
  ON customers
  FOR ALL
  TO authenticated
  USING (
    EXISTS (
      SELECT 1 FROM employees 
      WHERE user_id = auth.uid() 
      AND department IN ('Sales', 'Management')
    )
  );

CREATE POLICY "Authenticated users can read sales orders"
  ON sales_orders
  FOR SELECT
  TO authenticated
  USING (true);

CREATE POLICY "Sales team can manage sales orders"
  ON sales_orders
  FOR ALL
  TO authenticated
  USING (
    EXISTS (
      SELECT 1 FROM employees 
      WHERE user_id = auth.uid() 
      AND department IN ('Sales', 'Management')
    )
  );

CREATE POLICY "Authenticated users can read sales order items"
  ON sales_order_items
  FOR SELECT
  TO authenticated
  USING (true);

CREATE POLICY "Sales team can manage sales order items"
  ON sales_order_items
  FOR ALL
  TO authenticated
  USING (
    EXISTS (
      SELECT 1 FROM employees 
      WHERE user_id = auth.uid() 
      AND department IN ('Sales', 'Management')
    )
  );

CREATE TRIGGER update_customers_updated_at
  BEFORE UPDATE ON customers
  FOR EACH ROW
  EXECUTE FUNCTION update_updated_at_column();

CREATE TRIGGER update_sales_orders_updated_at
  BEFORE UPDATE ON sales_orders
  FOR EACH ROW
  EXECUTE FUNCTION update_updated_at_column();