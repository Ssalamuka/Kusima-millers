/*
  # Create Financial Management Tables

  1. New Tables
    - `financial_transactions`
      - `id` (uuid, primary key)
      - `transaction_number` (text, unique)
      - `transaction_date` (date)
      - `transaction_type` (text) - income, expense
      - `category` (text)
      - `description` (text)
      - `amount` (numeric)
      - `reference_id` (uuid)
      - `reference_type` (text)
      - `payment_method` (text)
      - `employee_id` (uuid, references employees)
      - `status` (text)
      - `created_at` (timestamp)
      - `updated_at` (timestamp)

    - `accounts`
      - `id` (uuid, primary key)
      - `account_code` (text, unique)
      - `account_name` (text)
      - `account_type` (text)
      - `balance` (numeric)
      - `is_active` (boolean)
      - `created_at` (timestamp)
      - `updated_at` (timestamp)

  2. Security
    - Enable RLS on both tables
    - Add policies for finance team access
*/

CREATE TABLE IF NOT EXISTS accounts (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  account_code text UNIQUE NOT NULL,
  account_name text NOT NULL,
  account_type text NOT NULL CHECK (account_type IN ('asset', 'liability', 'equity', 'revenue', 'expense')),
  balance numeric(15,2) DEFAULT 0,
  is_active boolean DEFAULT true,
  created_at timestamptz DEFAULT now(),
  updated_at timestamptz DEFAULT now()
);

CREATE TABLE IF NOT EXISTS financial_transactions (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  transaction_number text UNIQUE NOT NULL,
  transaction_date date DEFAULT CURRENT_DATE,
  transaction_type text NOT NULL CHECK (transaction_type IN ('income', 'expense')),
  category text NOT NULL,
  description text NOT NULL,
  amount numeric(15,2) NOT NULL CHECK (amount > 0),
  reference_id uuid,
  reference_type text CHECK (reference_type IN ('sales_order', 'purchase_order', 'payroll', 'adjustment')),
  payment_method text DEFAULT 'bank_transfer' CHECK (payment_method IN ('cash', 'bank_transfer', 'mtn_mobile_money', 'airtel_money', 'cheque')),
  account_id uuid REFERENCES accounts(id) ON DELETE RESTRICT,
  employee_id uuid REFERENCES employees(id) ON DELETE RESTRICT NOT NULL,
  status text DEFAULT 'completed' CHECK (status IN ('pending', 'completed', 'cancelled')),
  created_at timestamptz DEFAULT now(),
  updated_at timestamptz DEFAULT now()
);

ALTER TABLE accounts ENABLE ROW LEVEL SECURITY;
ALTER TABLE financial_transactions ENABLE ROW LEVEL SECURITY;

CREATE POLICY "Authenticated users can read accounts"
  ON accounts
  FOR SELECT
  TO authenticated
  USING (true);

CREATE POLICY "Finance team can manage accounts"
  ON accounts
  FOR ALL
  TO authenticated
  USING (
    EXISTS (
      SELECT 1 FROM employees 
      WHERE user_id = auth.uid() 
      AND department IN ('Finance', 'Management')
    )
  );

CREATE POLICY "Authenticated users can read financial transactions"
  ON financial_transactions
  FOR SELECT
  TO authenticated
  USING (true);

CREATE POLICY "Finance team can manage financial transactions"
  ON financial_transactions
  FOR ALL
  TO authenticated
  USING (
    EXISTS (
      SELECT 1 FROM employees 
      WHERE user_id = auth.uid() 
      AND department IN ('Finance', 'Management')
    )
  );

CREATE TRIGGER update_accounts_updated_at
  BEFORE UPDATE ON accounts
  FOR EACH ROW
  EXECUTE FUNCTION update_updated_at_column();

CREATE TRIGGER update_financial_transactions_updated_at
  BEFORE UPDATE ON financial_transactions
  FOR EACH ROW
  EXECUTE FUNCTION update_updated_at_column();