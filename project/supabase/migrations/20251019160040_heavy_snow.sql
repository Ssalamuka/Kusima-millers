/*
  # Insert Sample Data for Kusima Millers ERP

  1. Sample Data
    - Products (raw materials and finished products)
    - Suppliers
    - Employees
    - Customers
    - Quality Standards
    - Chart of Accounts

  2. Initial Setup
    - Basic product catalog
    - Key suppliers and customers
    - Employee records
    - Quality control parameters
*/

-- Insert sample products
INSERT INTO products (product_code, name, description, category, type, unit_of_measure, unit_price, minimum_stock, maximum_stock) VALUES
('RM001', 'Maize Grain', 'Yellow maize grain for flour production', 'Raw Materials', 'raw_material', 'kg', 500, 5000, 20000),
('RM002', 'Wheat Grain', 'Hard wheat grain for flour production', 'Raw Materials', 'raw_material', 'kg', 600, 3000, 15000),
('RM003', 'Rice Grain', 'Long grain rice for processing', 'Raw Materials', 'raw_material', 'kg', 800, 2000, 10000),
('FP001', 'Maize Flour 50kg', 'Premium maize flour in 50kg bags', 'Finished Products', 'finished_product', 'bag', 8000, 50, 500),
('FP002', 'Wheat Flour 25kg', 'All-purpose wheat flour in 25kg bags', 'Finished Products', 'finished_product', 'bag', 6000, 100, 800),
('FP003', 'Rice Flour 10kg', 'Fine rice flour in 10kg bags', 'Finished Products', 'finished_product', 'bag', 4500, 20, 200),
('PK001', '50kg Polypropylene Bags', 'Heavy duty bags for flour packaging', 'Packaging', 'packaging', 'piece', 150, 1000, 5000),
('PK002', '25kg Polypropylene Bags', 'Medium bags for flour packaging', 'Packaging', 'packaging', 'piece', 100, 2000, 8000);

-- Insert sample suppliers
INSERT INTO suppliers (supplier_code, name, contact_person, email, phone, address, city, payment_terms) VALUES
('SUP001', 'Kampala Grain Suppliers Ltd', 'John Mukasa', 'john@kgs.co.ug', '+256701234567', 'Plot 45 Industrial Area', 'Kampala', '30 days'),
('SUP002', 'Mbarara Agricultural Co-op', 'Mary Tumusiime', 'mary@mac.co.ug', '+256702345678', 'Mbarara Town', 'Mbarara', '21 days'),
('SUP003', 'Eastern Uganda Farmers', 'Peter Okello', 'peter@euf.co.ug', '+256703456789', 'Mbale District', 'Mbale', '45 days'),
('SUP004', 'Packaging Solutions Ltd', 'Sarah Nambi', 'sarah@packaging.co.ug', '+256704567890', 'Namanve Industrial Park', 'Kampala', '14 days');

-- Insert sample employees
INSERT INTO employees (employee_id, first_name, last_name, email, phone, department, position, salary, hire_date) VALUES
('EMP001', 'James', 'Okello', 'james.okello@kusima.com', '+256705678901', 'Management', 'General Manager', 2500000, '2020-01-15'),
('EMP002', 'Mary', 'Nambi', 'mary.nambi@kusima.com', '+256706789012', 'Quality Control', 'QC Manager', 1800000, '2020-03-01'),
('EMP003', 'John', 'Mukasa', 'john.mukasa@kusima.com', '+256707890123', 'Production', 'Mill Operator', 450000, '2021-06-15'),
('EMP004', 'Sarah', 'Tumusiime', 'sarah.tumusiime@kusima.com', '+256708901234', 'Sales', 'Sales Manager', 1500000, '2020-08-01'),
('EMP005', 'Peter', 'Kato', 'peter.kato@kusima.com', '+256709012345', 'Inventory', 'Warehouse Manager', 520000, '2021-02-01'),
('EMP006', 'Grace', 'Nakato', 'grace.nakato@kusima.com', '+256700123456', 'Finance', 'Accountant', 800000, '2021-04-15'),
('EMP007', 'David', 'Ssemakula', 'david.ssemakula@kusima.com', '+256701234567', 'Procurement', 'Procurement Officer', 650000, '2021-09-01'),
('EMP008', 'Agnes', 'Nakirya', 'agnes.nakirya@kusima.com', '+256702345678', 'HR', 'HR Officer', 700000, '2022-01-10');

-- Insert sample customers
INSERT INTO customers (customer_code, name, contact_person, email, phone, address, city, payment_terms) VALUES
('CUS001', 'Nakumatt Supermarket', 'Robert Kizza', 'robert@nakumatt.co.ug', '+256710123456', 'Kampala Road', 'Kampala', '30 days'),
('CUS002', 'Quality Distributors Ltd', 'Jane Akello', 'jane@quality.co.ug', '+256711234567', 'Jinja Main Street', 'Jinja', '21 days'),
('CUS003', 'Mbarara Wholesale Market', 'Moses Tumwine', 'moses@mwm.co.ug', '+256712345678', 'Mbarara Central Market', 'Mbarara', '14 days'),
('CUS004', 'Gulu Trading Company', 'Betty Auma', 'betty@gulu.co.ug', '+256713456789', 'Gulu Town', 'Gulu', '45 days');

-- Insert quality standards for products
INSERT INTO quality_standards (product_id, parameter_name, min_value, max_value, unit) VALUES
((SELECT id FROM products WHERE product_code = 'FP001'), 'Moisture Content', 0, 13.5, '%'),
((SELECT id FROM products WHERE product_code = 'FP001'), 'Protein Content', 8.0, NULL, '%'),
((SELECT id FROM products WHERE product_code = 'FP001'), 'Ash Content', 0, 1.5, '%'),
((SELECT id FROM products WHERE product_code = 'FP001'), 'Foreign Matter', 0, 0.1, '%'),
((SELECT id FROM products WHERE product_code = 'FP002'), 'Moisture Content', 0, 14.0, '%'),
((SELECT id FROM products WHERE product_code = 'FP002'), 'Protein Content', 11.0, NULL, '%'),
((SELECT id FROM products WHERE product_code = 'FP002'), 'Gluten Content', 25.0, NULL, '%'),
((SELECT id FROM products WHERE product_code = 'FP002'), 'Falling Number', 250, NULL, 'seconds');

-- Insert chart of accounts
INSERT INTO accounts (account_code, account_name, account_type, balance) VALUES
('1000', 'Cash at Bank', 'asset', 5000000),
('1100', 'Accounts Receivable', 'asset', 2500000),
('1200', 'Inventory - Raw Materials', 'asset', 8000000),
('1210', 'Inventory - Finished Goods', 'asset', 3500000),
('1300', 'Equipment', 'asset', 25000000),
('2000', 'Accounts Payable', 'liability', 1800000),
('2100', 'Accrued Expenses', 'liability', 500000),
('3000', 'Owner Equity', 'equity', 35000000),
('4000', 'Sales Revenue', 'revenue', 0),
('5000', 'Cost of Goods Sold', 'expense', 0),
('5100', 'Salaries Expense', 'expense', 0),
('5200', 'Utilities Expense', 'expense', 0),
('5300', 'Maintenance Expense', 'expense', 0);