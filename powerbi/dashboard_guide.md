# 📊 Power BI Dashboard Guide
## E-Commerce Sales Analysis
### Author: Chintan D S

---

## 🚀 How to Build the Dashboard

### Step 1: Load Data into Power BI
1. Open **Power BI Desktop**
2. Click **"Get Data"** → **"Text/CSV"**
3. Load these files from the `/data` folder:
   - `ecommerce_sales.csv`
   - `products.csv`
   - `customers.csv`
   - `orders.csv`

---

### Step 2: Create Relationships
In the **Model View**, create these relationships:
```
orders.order_id        → order_items.order_id
orders.customer_id     → customers.customer_id
order_items.product_id → products.product_id
products.category_id   → categories.category_id
```

---

### Step 3: Create DAX Measures

Paste these into **New Measure**:

```dax
-- Total Revenue
Total Revenue = SUM(ecommerce_sales[total_amount])

-- Total Profit
Total Profit = SUM(ecommerce_sales[profit_amount])

-- Profit Margin %
Profit Margin % = DIVIDE([Total Profit], [Total Revenue]) * 100

-- Total Orders
Total Orders = DISTINCTCOUNT(ecommerce_sales[order_id])

-- Average Order Value
Avg Order Value = DIVIDE([Total Revenue], [Total Orders])

-- Total Customers
Total Customers = DISTINCTCOUNT(ecommerce_sales[customer_id])

-- Return Rate %
Return Rate % =
DIVIDE(
    CALCULATE(DISTINCTCOUNT(ecommerce_sales[order_id]),
              ecommerce_sales[status] = "Returned"),
    [Total Orders]
) * 100
```

---

### Step 4: Build the Dashboard Pages

#### 📄 Page 1: Executive Summary
| Visual | Fields |
|--------|--------|
| **Card** | Total Revenue |
| **Card** | Total Profit |
| **Card** | Total Orders |
| **Card** | Profit Margin % |
| **Line Chart** | Month → Total Revenue |
| **Bar Chart** | Category → Total Revenue |
| **Donut Chart** | Status → Count of Orders |

#### 📄 Page 2: Product Analysis
| Visual | Fields |
|--------|--------|
| **Bar Chart** | Product Name → Revenue (Top 10) |
| **Scatter Plot** | Rating vs Revenue |
| **Table** | Product, Category, Units Sold, Revenue, Profit |
| **Slicer** | Category filter |

#### 📄 Page 3: Customer Analysis
| Visual | Fields |
|--------|--------|
| **Map** | State → Revenue (Bubble Map) |
| **Bar Chart** | State → Orders |
| **Donut Chart** | Gender → Revenue |
| **Bar Chart** | Age Group → Orders |
| **Slicer** | City / State filter |

#### 📄 Page 4: Operations
| Visual | Fields |
|--------|--------|
| **Bar Chart** | Payment Method → Orders |
| **Line Chart** | Month → Return Rate % |
| **KPI Card** | Return Rate % |
| **Table** | Monthly orders, revenue, returns |

---

### Step 5: Format & Style
- **Theme**: Use "Executive" or "Innovation" theme
- **Colors**: Blue (#2196F3) for Revenue, Green (#4CAF50) for Profit
- **Font**: Segoe UI, size 12 for body, 16 for titles
- **Add your name** in the footer: "Dashboard by Chintan D S"

---

### Step 6: Publish
1. Click **File → Publish → Publish to Power BI**
2. Share the link on your resume/LinkedIn

---

## 🎯 Key Insights to Highlight in Interviews

1. **Electronics** is the highest revenue category
2. **85%+ orders** are delivered successfully
3. **UPI** is the most preferred payment method
4. Revenue peaks in **Q4** (festival season)
5. Customers aged **26-35** contribute the most revenue
