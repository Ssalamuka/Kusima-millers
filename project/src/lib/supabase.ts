import { createClient } from '@supabase/supabase-js'

const supabaseUrl = import.meta.env.VITE_SUPABASE_URL
const supabaseAnonKey = import.meta.env.VITE_SUPABASE_ANON_KEY

if (!supabaseUrl || !supabaseAnonKey) {
  throw new Error('Missing Supabase environment variables')
}

export const supabase = createClient(supabaseUrl, supabaseAnonKey)

// Database types
export interface Employee {
  id: string
  user_id?: string
  employee_id: string
  first_name: string
  last_name: string
  email: string
  phone?: string
  department: string
  position: string
  salary: number
  hire_date: string
  status: 'active' | 'inactive' | 'terminated'
  created_at: string
  updated_at: string
}

export interface Product {
  id: string
  product_code: string
  name: string
  description?: string
  category: string
  type: 'raw_material' | 'finished_product' | 'packaging' | 'supplies'
  unit_of_measure: string
  unit_price: number
  minimum_stock: number
  maximum_stock: number
  status: 'active' | 'inactive' | 'discontinued'
  created_at: string
  updated_at: string
}

export interface Supplier {
  id: string
  supplier_code: string
  name: string
  contact_person?: string
  email?: string
  phone?: string
  address?: string
  city?: string
  country: string
  payment_terms: string
  status: 'active' | 'inactive' | 'suspended'
  created_at: string
  updated_at: string
}

export interface Customer {
  id: string
  customer_code: string
  name: string
  contact_person?: string
  email?: string
  phone?: string
  address?: string
  city?: string
  payment_terms: string
  status: 'active' | 'inactive' | 'suspended'
  created_at: string
  updated_at: string
}

export interface PurchaseOrder {
  id: string
  po_number: string
  supplier_id: string
  employee_id: string
  order_date: string
  expected_delivery?: string
  status: 'draft' | 'pending' | 'approved' | 'ordered' | 'received' | 'cancelled'
  total_amount: number
  notes?: string
  created_at: string
  updated_at: string
  supplier?: Supplier
  employee?: Employee
}

export interface SalesOrder {
  id: string
  so_number: string
  customer_id: string
  employee_id: string
  order_date: string
  delivery_date?: string
  status: 'draft' | 'confirmed' | 'in_transit' | 'delivered' | 'cancelled'
  payment_method: 'cash' | 'bank_transfer' | 'mtn_mobile_money' | 'airtel_money' | 'credit'
  payment_status: 'pending' | 'partial' | 'paid' | 'overdue'
  total_amount: number
  notes?: string
  created_at: string
  updated_at: string
  customer?: Customer
  employee?: Employee
}

export interface ProductionBatch {
  id: string
  batch_number: string
  product_id: string
  planned_quantity: number
  actual_quantity: number
  start_date?: string
  end_date?: string
  status: 'planned' | 'in_progress' | 'completed' | 'cancelled'
  mill_line: string
  employee_id: string
  notes?: string
  created_at: string
  updated_at: string
  product?: Product
  employee?: Employee
}

export interface QualityTest {
  id: string
  test_number: string
  batch_id?: string
  product_id: string
  test_date: string
  inspector_id: string
  moisture_content?: number
  protein_content?: number
  ash_content?: number
  foreign_matter?: number
  gluten_content?: number
  falling_number?: number
  overall_result: 'pending' | 'passed' | 'failed' | 'conditional'
  notes?: string
  created_at: string
  updated_at: string
  product?: Product
  inspector?: Employee
  batch?: ProductionBatch
}

export interface FinancialTransaction {
  id: string
  transaction_number: string
  transaction_date: string
  transaction_type: 'income' | 'expense'
  category: string
  description: string
  amount: number
  reference_id?: string
  reference_type?: 'sales_order' | 'purchase_order' | 'payroll' | 'adjustment'
  payment_method: 'cash' | 'bank_transfer' | 'mtn_mobile_money' | 'airtel_money' | 'cheque'
  account_id?: string
  employee_id: string
  status: 'pending' | 'completed' | 'cancelled'
  created_at: string
  updated_at: string
  employee?: Employee
}

export interface Inventory {
  id: string
  product_id: string
  batch_number: string
  quantity: number
  unit_cost: number
  expiry_date?: string
  location: string
  status: 'available' | 'reserved' | 'expired' | 'damaged'
  received_date: string
  created_at: string
  updated_at: string
  product?: Product
}