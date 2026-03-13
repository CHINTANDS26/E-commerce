-- ============================================================
-- E-COMMERCE SALES ANALYSIS - SAMPLE DATA
-- Author: Chintan D S
-- ============================================================

-- CATEGORIES
INSERT INTO categories (category_name, description) VALUES
('Electronics',     'Gadgets, devices and accessories'),
('Apparel',         'Clothing and fashion items'),
('Home & Kitchen',  'Home appliances and kitchen tools'),
('Sports',          'Sports and fitness equipment'),
('Beauty',          'Beauty and personal care'),
('Books',           'Books and stationery'),
('Grocery',         'Food and grocery items');

-- PRODUCTS
INSERT INTO products (product_name, category_id, brand, cost_price, selling_price, stock_qty, rating) VALUES
('Smartphone Pro X',        1, 'TechBrand',    15000, 24999, 150, 4.5),
('Wireless Earbuds',        1, 'SoundMax',      1200,  2499,  300, 4.3),
('Laptop 15 inch',          1, 'CompuTech',    35000, 54999,   80, 4.7),
('Smart Watch',             1, 'FitTech',       3500,  6999,  200, 4.2),
('USB Hub 7-in-1',          1, 'ConnectPro',     500,  1299,  400, 4.0),
('Men Formal Shirt',        2, 'StyleUp',        400,  1199,  500, 4.1),
('Women Kurti',             2, 'EthnicWear',     350,   999,  600, 4.4),
('Running Shoes',           2, 'SpeedFit',      2500,  4999,  250, 4.6),
('Denim Jeans',             2, 'DenimCo',        600,  1799,  350, 4.2),
('Air Fryer 4L',            3, 'CookSmart',     3200,  6499,  120, 4.5),
('Pressure Cooker 5L',      3, 'CookPro',       1100,  2499,  200, 4.3),
('Bed Sheet King Size',     3, 'ComfortHome',    750,  1999,  300, 4.1),
('Yoga Mat 6mm',            4, 'FitLife',        300,   799,  450, 4.4),
('Dumbbells 10kg Pair',     4, 'IronFit',       1600,  3499,  180, 4.5),
('Protein Powder 1kg',      4, 'NutriMax',      1100,  2199,  250, 4.3),
('Face Moisturizer SPF30',  5, 'GlowUp',         250,   649,  400, 4.2),
('Sunscreen SPF50',         5, 'SunShield',      170,   449,  500, 4.0),
('Hair Serum 100ml',        5, 'HairCare',       300,   799,  350, 4.3),
('Python Programming Book', 6, 'TechPress',      400,   799,  200, 4.8),
('Data Science Handbook',   6, 'DataBooks',      500,   999,  150, 4.7),
('Basmati Rice 5kg',        7, 'Freshfields',    320,   499,  600, 4.2),
('Olive Oil 1L',            7, 'HealthyChoice',  380,   599,  400, 4.4),
('Coffee Beans 500g',       7, 'BeanMaster',     500,   899,  300, 4.6);

-- CUSTOMERS
INSERT INTO customers (full_name, email, phone, city, state, gender, age, registration_date) VALUES
('Aarav Sharma',    'aarav.sharma@email.com',   '9876543210', 'Mumbai',    'Maharashtra', 'M', 28, '2023-01-15'),
('Priya Verma',     'priya.verma@email.com',    '9876543211', 'Delhi',     'Delhi',       'F', 32, '2023-02-20'),
('Rohan Mehta',     'rohan.mehta@email.com',    '9876543212', 'Bangalore', 'Karnataka',   'M', 24, '2023-03-10'),
('Sneha Patel',     'sneha.patel@email.com',    '9876543213', 'Ahmedabad', 'Gujarat',     'F', 27, '2023-03-25'),
('Vikram Singh',    'vikram.singh@email.com',   '9876543214', 'Chennai',   'Tamil Nadu',  'M', 35, '2023-04-05'),
('Ananya Krishnan', 'ananya.k@email.com',       '9876543215', 'Hyderabad', 'Telangana',   'F', 22, '2023-04-18'),
('Arjun Nair',      'arjun.nair@email.com',     '9876543216', 'Pune',      'Maharashtra', 'M', 30, '2023-05-02'),
('Kavitha Reddy',   'kavitha.reddy@email.com',  '9876543217', 'Kolkata',   'West Bengal', 'F', 29, '2023-05-20'),
('Rahul Gupta',     'rahul.gupta@email.com',    '9876543218', 'Jaipur',    'Rajasthan',   'M', 26, '2023-06-08'),
('Meera Iyer',      'meera.iyer@email.com',     '9876543219', 'Bangalore', 'Karnataka',   'F', 31, '2023-06-22'),
('Suresh Kumar',    'suresh.kumar@email.com',   '9876543220', 'Mumbai',    'Maharashtra', 'M', 45, '2023-07-10'),
('Divya Pillai',    'divya.pillai@email.com',   '9876543221', 'Chennai',   'Tamil Nadu',  'F', 23, '2023-07-28'),
('Aditya Joshi',    'aditya.joshi@email.com',   '9876543222', 'Delhi',     'Delhi',       'M', 27, '2023-08-15'),
('Pooja Bhatia',    'pooja.bhatia@email.com',   '9876543223', 'Ahmedabad', 'Gujarat',     'F', 33, '2023-08-30'),
('Nikhil Desai',    'nikhil.desai@email.com',   '9876543224', 'Hyderabad', 'Telangana',   'M', 21, '2023-09-12');

-- ORDERS
INSERT INTO orders (customer_id, order_date, delivery_date, status, payment_method, shipping_city, shipping_state) VALUES
(1,  '2024-01-05', '2024-01-08', 'Delivered',  'UPI',         'Mumbai',    'Maharashtra'),
(2,  '2024-01-08', '2024-01-11', 'Delivered',  'Card',        'Delhi',     'Delhi'),
(3,  '2024-01-12', '2024-01-15', 'Delivered',  'Cash',        'Bangalore', 'Karnataka'),
(4,  '2024-01-15', '2024-01-18', 'Delivered',  'UPI',         'Ahmedabad', 'Gujarat'),
(5,  '2024-01-20', '2024-01-23', 'Returned',   'Card',        'Chennai',   'Tamil Nadu'),
(6,  '2024-02-02', '2024-02-05', 'Delivered',  'UPI',         'Hyderabad', 'Telangana'),
(7,  '2024-02-08', '2024-02-11', 'Delivered',  'Card',        'Pune',      'Maharashtra'),
(8,  '2024-02-14', '2024-02-17', 'Delivered',  'Cash',        'Kolkata',   'West Bengal'),
(9,  '2024-02-20', '2024-02-23', 'Cancelled',  'UPI',         'Jaipur',    'Rajasthan'),
(10, '2024-02-25', '2024-02-28', 'Delivered',  'Card',        'Bangalore', 'Karnataka'),
(1,  '2024-03-03', '2024-03-06', 'Delivered',  'UPI',         'Mumbai',    'Maharashtra'),
(2,  '2024-03-10', '2024-03-13', 'Delivered',  'Card',        'Delhi',     'Delhi'),
(11, '2024-03-15', '2024-03-18', 'Delivered',  'Cash',        'Mumbai',    'Maharashtra'),
(12, '2024-03-20', '2024-03-23', 'Delivered',  'UPI',         'Chennai',   'Tamil Nadu'),
(13, '2024-03-25', '2024-03-28', 'Delivered',  'Card',        'Delhi',     'Delhi'),
(3,  '2024-04-02', '2024-04-05', 'Delivered',  'UPI',         'Bangalore', 'Karnataka'),
(14, '2024-04-08', '2024-04-11', 'Returned',   'Card',        'Ahmedabad', 'Gujarat'),
(15, '2024-04-15', '2024-04-18', 'Delivered',  'Cash',        'Hyderabad', 'Telangana'),
(4,  '2024-04-20', '2024-04-23', 'Delivered',  'UPI',         'Ahmedabad', 'Gujarat'),
(5,  '2024-05-05', '2024-05-08', 'Delivered',  'Card',        'Chennai',   'Tamil Nadu'),
(6,  '2024-05-12', '2024-05-15', 'Delivered',  'UPI',         'Hyderabad', 'Telangana'),
(7,  '2024-05-18', '2024-05-21', 'Delivered',  'Card',        'Pune',      'Maharashtra'),
(8,  '2024-05-25', '2024-05-28', 'Delivered',  'Cash',        'Kolkata',   'West Bengal'),
(9,  '2024-06-03', '2024-06-06', 'Delivered',  'UPI',         'Jaipur',    'Rajasthan'),
(10, '2024-06-10', '2024-06-13', 'Delivered',  'Card',        'Bangalore', 'Karnataka');

-- ORDER ITEMS
INSERT INTO order_items (order_id, product_id, quantity, unit_price, discount_pct, discount_amount, total_amount, profit_amount) VALUES
(1,  1,  1, 24999, 5.0,  1250,  23749, 8749),
(1,  2,  1,  2499, 0.0,     0,   2499, 1299),
(2,  3,  1, 54999, 8.0,  4400,  50599, 15599),
(3,  6,  2,  1199, 10.0,  240,   2158,  1358),
(4,  10, 1,  6499, 5.0,   325,   6174,  2974),
(5,  8,  1,  4999, 0.0,     0,   4999,  2499),
(6,  16, 2,   649, 0.0,     0,   1298,   798),
(7,  4,  1,  6999, 10.0,  700,   6299,  2799),
(8,  12, 1,  1999, 5.0,   100,   1899,  1149),
(9,  19, 1,   799, 0.0,     0,    799,   399),
(10, 13, 1,   799, 0.0,     0,    799,   499),
(11, 1,  1, 24999, 0.0,     0,  24999,  9999),
(11, 5,  2,  1299, 5.0,   130,   2468,  1468),
(12, 20, 1,   999, 0.0,     0,    999,   499),
(13, 11, 1,  2499, 0.0,     0,   2499,  1399),
(14, 7,  3,   999, 10.0,  300,   2697,  1647),
(15, 14, 1,  3499, 5.0,   175,   3324,  1724),
(16, 3,  1, 54999, 10.0, 5500,  49499, 14499),
(17, 9,  2,  1799, 0.0,     0,   3598,  2398),
(18, 15, 1,  2199, 0.0,     0,   2199,  1099),
(19, 21, 2,   499, 0.0,     0,    998,   358),
(20, 2,  1,  2499, 5.0,   125,   2374,  1174),
(21, 17, 2,   449, 0.0,     0,    898,   558),
(22, 4,  1,  6999, 8.0,   560,   6439,  2939),
(23, 22, 2,   599, 0.0,     0,   1198,   438),
(24, 23, 1,   899, 5.0,    45,    854,   354),
(25, 13, 2,   799, 0.0,     0,   1598,   998);
