# ============================================================
# E-COMMERCE SALES ANALYSIS - ETL Pipeline
# Author: Chintan D S
# Description: Extract, Transform and Load e-commerce data
# ============================================================

import pandas as pd
import numpy as np
from datetime import datetime, timedelta
import random
import os

# ============================================================
# STEP 1: GENERATE SYNTHETIC DATA
# ============================================================

def generate_ecommerce_data():
    """Generate synthetic e-commerce sales data"""

    np.random.seed(42)
    random.seed(42)

    # --- Categories ---
    categories = ['Electronics', 'Apparel', 'Home & Kitchen', 'Sports', 'Beauty', 'Books', 'Grocery']

    # --- Products ---
    products = pd.DataFrame({
        'product_id':   range(1, 24),
        'product_name': [
            'Smartphone Pro X', 'Wireless Earbuds', 'Laptop 15 inch', 'Smart Watch', 'USB Hub 7-in-1',
            'Men Formal Shirt', 'Women Kurti', 'Running Shoes', 'Denim Jeans',
            'Air Fryer 4L', 'Pressure Cooker 5L', 'Bed Sheet King Size',
            'Yoga Mat 6mm', 'Dumbbells 10kg', 'Protein Powder 1kg',
            'Face Moisturizer', 'Sunscreen SPF50', 'Hair Serum',
            'Python Book', 'Data Science Book',
            'Basmati Rice 5kg', 'Olive Oil 1L', 'Coffee Beans 500g'
        ],
        'category': [
            'Electronics'] * 5 + ['Apparel'] * 4 + ['Home & Kitchen'] * 3 +
            ['Sports'] * 3 + ['Beauty'] * 3 + ['Books'] * 2 + ['Grocery'] * 3,
        'cost_price':    [15000, 1200, 35000, 3500, 500, 400, 350, 2500, 600,
                          3200, 1100, 750, 300, 1600, 1100, 250, 170, 300, 400, 500, 320, 380, 500],
        'selling_price': [24999, 2499, 54999, 6999, 1299, 1199, 999, 4999, 1799,
                          6499, 2499, 1999, 799, 3499, 2199, 649, 449, 799, 799, 999, 499, 599, 899],
        'rating':        [4.5, 4.3, 4.7, 4.2, 4.0, 4.1, 4.4, 4.6, 4.2,
                          4.5, 4.3, 4.1, 4.4, 4.5, 4.3, 4.2, 4.0, 4.3, 4.8, 4.7, 4.2, 4.4, 4.6]
    })

    # --- Customers ---
    cities = ['Mumbai', 'Delhi', 'Bangalore', 'Hyderabad', 'Chennai',
              'Pune', 'Kolkata', 'Ahmedabad', 'Jaipur', 'Surat']
    states = ['Maharashtra', 'Delhi', 'Karnataka', 'Telangana', 'Tamil Nadu',
              'Maharashtra', 'West Bengal', 'Gujarat', 'Rajasthan', 'Gujarat']

    customers = pd.DataFrame({
        'customer_id':  range(1, 101),
        'full_name':    [f'Customer {i}' for i in range(1, 101)],
        'city':         [random.choice(cities) for _ in range(100)],
        'state':        [states[cities.index(random.choice(cities))] for _ in range(100)],
        'gender':       [random.choice(['M', 'F']) for _ in range(100)],
        'age':          np.random.randint(18, 55, 100)
    })

    # --- Orders ---
    start_date = datetime(2024, 1, 1)
    orders = []
    order_items = []
    order_id = 1

    for _ in range(500):
        customer_id = random.randint(1, 100)
        order_date  = start_date + timedelta(days=random.randint(0, 364))
        status      = random.choices(['Delivered', 'Returned', 'Cancelled'], weights=[85, 10, 5])[0]
        payment     = random.choice(['UPI', 'Card', 'Cash', 'EMI'])
        city_idx    = random.randint(0, len(cities)-1)

        orders.append({
            'order_id':       order_id,
            'customer_id':    customer_id,
            'order_date':     order_date.strftime('%Y-%m-%d'),
            'status':         status,
            'payment_method': payment,
            'shipping_city':  cities[city_idx],
            'shipping_state': states[city_idx]
        })

        # 1-3 items per order
        num_items = random.randint(1, 3)
        products_in_order = random.sample(range(len(products)), num_items)

        for prod_idx in products_in_order:
            prod        = products.iloc[prod_idx]
            qty         = random.randint(1, 3)
            price       = prod['selling_price']
            cost        = prod['cost_price']
            disc_pct    = random.choice([0, 0, 0, 5, 10])
            disc_amt    = round(price * qty * disc_pct / 100, 2)
            total       = round(price * qty - disc_amt, 2)
            profit      = round(total - cost * qty, 2)

            order_items.append({
                'order_id':       order_id,
                'product_id':     int(prod['product_id']),
                'product_name':   prod['product_name'],
                'category':       prod['category'],
                'quantity':       qty,
                'unit_price':     price,
                'discount_pct':   disc_pct,
                'discount_amount': disc_amt,
                'total_amount':   total,
                'profit_amount':  profit
            })

        order_id += 1

    return (
        products,
        customers,
        pd.DataFrame(orders),
        pd.DataFrame(order_items)
    )


# ============================================================
# STEP 2: TRANSFORM DATA
# ============================================================

def transform_data(products, customers, orders, order_items):
    """Clean and transform the data"""

    print("🔄 Transforming data...")

    # Convert dates
    orders['order_date'] = pd.to_datetime(orders['order_date'])

    # Add time features
    orders['year']       = orders['order_date'].dt.year
    orders['month']      = orders['order_date'].dt.month
    orders['month_name'] = orders['order_date'].dt.strftime('%B')
    orders['quarter']    = orders['order_date'].dt.quarter
    orders['day_name']   = orders['order_date'].dt.strftime('%A')
    orders['is_weekend'] = orders['order_date'].dt.dayofweek >= 5

    # Merge orders with items
    df = order_items.merge(orders, on='order_id', how='left')
    df = df.merge(customers[['customer_id', 'city', 'state', 'gender', 'age']], on='customer_id', how='left')

    # Age groups
    df['age_group'] = pd.cut(df['age'],
                              bins=[0, 25, 35, 45, 100],
                              labels=['18-25', '26-35', '36-45', '45+'])

    # Remove negatives
    df = df[df['profit_amount'] > 0]

    print(f"✅ Transformed {len(df)} order line items")
    return df


# ============================================================
# STEP 3: LOAD / EXPORT DATA
# ============================================================

def load_data(df, products, customers, orders):
    """Export cleaned data to CSV files"""

    os.makedirs('data', exist_ok=True)

    df.to_csv('data/ecommerce_sales.csv', index=False)
    products.to_csv('data/products.csv', index=False)
    customers.to_csv('data/customers.csv', index=False)
    orders.to_csv('data/orders.csv', index=False)

    print("💾 Data exported to /data folder:")
    print(f"   - ecommerce_sales.csv  → {len(df)} rows")
    print(f"   - products.csv         → {len(products)} rows")
    print(f"   - customers.csv        → {len(customers)} rows")
    print(f"   - orders.csv           → {len(orders)} rows")


# ============================================================
# STEP 4: SUMMARY STATS
# ============================================================

def print_summary(df):
    """Print key business metrics"""

    delivered = df[df['status'] == 'Delivered']

    print("\n" + "="*50)
    print("📊 E-COMMERCE SALES SUMMARY")
    print("="*50)
    print(f"Total Orders:       {df['order_id'].nunique():,}")
    print(f"Delivered Orders:   {delivered['order_id'].nunique():,}")
    print(f"Total Revenue:      ₹{delivered['total_amount'].sum():,.0f}")
    print(f"Total Profit:       ₹{delivered['profit_amount'].sum():,.0f}")
    print(f"Profit Margin:      {delivered['profit_amount'].sum()/delivered['total_amount'].sum()*100:.1f}%")
    print(f"Avg Order Value:    ₹{delivered.groupby('order_id')['total_amount'].sum().mean():,.0f}")
    print(f"Unique Customers:   {delivered['customer_id'].nunique():,}")
    print("\nTop 3 Categories:")
    top_cats = delivered.groupby('category')['total_amount'].sum().sort_values(ascending=False).head(3)
    for cat, rev in top_cats.items():
        print(f"   {cat}: ₹{rev:,.0f}")
    print("="*50)


# ============================================================
# MAIN
# ============================================================

if __name__ == "__main__":
    print("🚀 Starting E-Commerce ETL Pipeline...")
    products, customers, orders, order_items = generate_ecommerce_data()
    df = transform_data(products, customers, orders, order_items)
    load_data(df, products, customers, orders)
    print_summary(df)
    print("\n✅ ETL Pipeline Complete!")
