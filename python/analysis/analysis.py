# ============================================================
# E-COMMERCE SALES ANALYSIS - Data Analysis
# Author: Chintan D S
# Description: Analyse e-commerce sales data using Pandas
# ============================================================

import pandas as pd
import numpy as np
import matplotlib.pyplot as plt
import matplotlib.ticker as mticker
import seaborn as sns
import os

# Style
plt.style.use('seaborn-v0_8-whitegrid')
sns.set_palette('husl')
os.makedirs('data/charts', exist_ok=True)

# ============================================================
# LOAD DATA
# ============================================================
def load_data():
    try:
        df = pd.read_csv('data/ecommerce_sales.csv', parse_dates=['order_date'])
        print(f"✅ Loaded {len(df)} records")
        return df
    except FileNotFoundError:
        print("⚠️  Run etl_pipeline.py first to generate data!")
        exit()

# ============================================================
# ANALYSIS 1: Monthly Revenue Trend
# ============================================================
def plot_monthly_revenue(df):
    delivered = df[df['status'] == 'Delivered']
    monthly = delivered.groupby(delivered['order_date'].dt.to_period('M'))['total_amount'].sum().reset_index()
    monthly['order_date'] = monthly['order_date'].astype(str)

    fig, ax = plt.subplots(figsize=(12, 5))
    ax.plot(monthly['order_date'], monthly['total_amount'], marker='o', linewidth=2.5, color='#2196F3')
    ax.fill_between(range(len(monthly)), monthly['total_amount'], alpha=0.1, color='#2196F3')
    ax.set_title('Monthly Revenue Trend (2024)', fontsize=14, fontweight='bold')
    ax.set_xlabel('Month')
    ax.set_ylabel('Revenue (₹)')
    ax.yaxis.set_major_formatter(mticker.FuncFormatter(lambda x, _: f'₹{x:,.0f}'))
    plt.xticks(rotation=45)
    plt.tight_layout()
    plt.savefig('data/charts/monthly_revenue.png', dpi=150)
    plt.close()
    print("✅ Monthly revenue chart saved")

# ============================================================
# ANALYSIS 2: Revenue by Category
# ============================================================
def plot_category_revenue(df):
    delivered = df[df['status'] == 'Delivered']
    cat_rev = delivered.groupby('category')['total_amount'].sum().sort_values(ascending=True)

    fig, ax = plt.subplots(figsize=(10, 6))
    bars = ax.barh(cat_rev.index, cat_rev.values, color=sns.color_palette('husl', len(cat_rev)))
    ax.set_title('Revenue by Category', fontsize=14, fontweight='bold')
    ax.set_xlabel('Revenue (₹)')
    ax.xaxis.set_major_formatter(mticker.FuncFormatter(lambda x, _: f'₹{x:,.0f}'))
    for bar, val in zip(bars, cat_rev.values):
        ax.text(val + 5000, bar.get_y() + bar.get_height()/2,
                f'₹{val:,.0f}', va='center', fontsize=9)
    plt.tight_layout()
    plt.savefig('data/charts/category_revenue.png', dpi=150)
    plt.close()
    print("✅ Category revenue chart saved")

# ============================================================
# ANALYSIS 3: Order Status Distribution
# ============================================================
def plot_order_status(df):
    status_counts = df.groupby('order_id').first()['status'].value_counts()
    colors = ['#4CAF50', '#FF5722', '#FF9800']

    fig, ax = plt.subplots(figsize=(7, 7))
    wedges, texts, autotexts = ax.pie(
        status_counts.values,
        labels=status_counts.index,
        autopct='%1.1f%%',
        colors=colors,
        startangle=140,
        explode=[0.05] * len(status_counts)
    )
    ax.set_title('Order Status Distribution', fontsize=14, fontweight='bold')
    plt.tight_layout()
    plt.savefig('data/charts/order_status.png', dpi=150)
    plt.close()
    print("✅ Order status chart saved")

# ============================================================
# ANALYSIS 4: Top 10 Products by Revenue
# ============================================================
def plot_top_products(df):
    delivered = df[df['status'] == 'Delivered']
    top_products = delivered.groupby('product_name')['total_amount'].sum().sort_values(ascending=False).head(10)

    fig, ax = plt.subplots(figsize=(12, 6))
    bars = ax.bar(range(len(top_products)), top_products.values,
                  color=sns.color_palette('Blues_d', len(top_products)))
    ax.set_xticks(range(len(top_products)))
    ax.set_xticklabels(top_products.index, rotation=45, ha='right', fontsize=9)
    ax.set_title('Top 10 Products by Revenue', fontsize=14, fontweight='bold')
    ax.set_ylabel('Revenue (₹)')
    ax.yaxis.set_major_formatter(mticker.FuncFormatter(lambda x, _: f'₹{x:,.0f}'))
    plt.tight_layout()
    plt.savefig('data/charts/top_products.png', dpi=150)
    plt.close()
    print("✅ Top products chart saved")

# ============================================================
# ANALYSIS 5: Payment Method Distribution
# ============================================================
def plot_payment_methods(df):
    payment = df.groupby('order_id').first()['payment_method'].value_counts()

    fig, ax = plt.subplots(figsize=(8, 5))
    ax.bar(payment.index, payment.values,
           color=sns.color_palette('pastel', len(payment)))
    ax.set_title('Orders by Payment Method', fontsize=14, fontweight='bold')
    ax.set_xlabel('Payment Method')
    ax.set_ylabel('Number of Orders')
    for i, v in enumerate(payment.values):
        ax.text(i, v + 1, str(v), ha='center', fontweight='bold')
    plt.tight_layout()
    plt.savefig('data/charts/payment_methods.png', dpi=150)
    plt.close()
    print("✅ Payment method chart saved")

# ============================================================
# MAIN
# ============================================================
if __name__ == "__main__":
    print("📊 Starting E-Commerce Sales Analysis...")
    df = load_data()
    plot_monthly_revenue(df)
    plot_category_revenue(df)
    plot_order_status(df)
    plot_top_products(df)
    plot_payment_methods(df)
    print("\n✅ All charts saved to data/charts/")
    print("📁 Use these charts in your Power BI dashboard!")
