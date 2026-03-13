# 🛒 E-Commerce Sales Analysis

An end-to-end **E-Commerce Sales Analysis** project built using **SQL**, **Python**, and **Power BI**. This project covers data modeling, ETL pipeline, exploratory data analysis, and an interactive business dashboard — designed to derive actionable insights from e-commerce sales data.

---

## 👨‍💻 About This Project

Hi, I'm **Chintan D S**, a fresher passionate about data analytics. I built this project to demonstrate my ability to work across the full data analytics stack — from database design and ETL pipelines to visualization and business insights.

---

## 🛠️ Tech Stack

| Tool | Usage |
|------|-------|
| **SQL (PostgreSQL/SQL Server)** | Schema design, analytical queries, views |
| **Python (Pandas, Matplotlib, Seaborn)** | ETL pipeline, data cleaning, analysis, charts |
| **Power BI** | Interactive business dashboard |

---

## 📐 Project Architecture

```
Raw Data → Python ETL → SQL Database → Analytical Queries → Power BI Dashboard
```

---

## 📁 Project Structure

```
ecommerce-analysis/
├── sql/
│   ├── ddl/
│   │   ├── 01_create_tables.sql       # Schema design
│   │   └── 02_sample_data.sql         # Sample data
│   ├── queries/
│   │   └── analysis_queries.sql       # 10 analytical queries
│   └── views/
│       └── vw_ecommerce.sql           # Reusable views
├── python/
│   ├── etl/
│   │   └── etl_pipeline.py            # Extract, Transform, Load
│   └── analysis/
│       └── analysis.py                # Analysis & charts
├── powerbi/
│   └── dashboard_guide.md             # Power BI setup guide
├── data/                              # Generated CSV files
├── requirements.txt
└── README.md
```

---

## 📊 Key Business Questions Answered

1. 📈 What is the **monthly revenue trend**?
2. 🏆 Which **product categories** generate the most revenue?
3. 👥 Who are the **top customers** by lifetime value?
4. 🗺️ Which **states** have the highest sales?
5. 💳 What is the most **preferred payment method**?
6. 🔄 What is the **return & cancellation rate**?
7. 🛍️ What are the **top 10 best-selling products**?
8. 👫 How does **gender** affect buying behaviour?
9. 📅 What is the **week-over-week revenue growth**?
10. 💰 What is the **profit margin** by category?

---

## 🚀 Getting Started

### 1. Clone the repo
```bash
git clone https://github.com/CHINTANDS26/ecommerce-analysis.git
cd ecommerce-analysis
```

### 2. Install Python dependencies
```bash
pip install -r requirements.txt
```

### 3. Run ETL Pipeline
```bash
python python/etl/etl_pipeline.py
```

### 4. Run Analysis & Generate Charts
```bash
python python/analysis/analysis.py
```

### 5. Set up SQL Database
```bash
psql -U your_user -d your_db -f sql/ddl/01_create_tables.sql
psql -U your_user -d your_db -f sql/ddl/02_sample_data.sql
psql -U your_user -d your_db -f sql/views/vw_ecommerce.sql
```

### 6. Open Power BI
- Follow the guide in `/powerbi/dashboard_guide.md`
- Load CSVs from `/data` folder
- Build the 4-page dashboard

---

## 📈 Key Insights

- 🥇 **Electronics** is the top revenue-generating category
- ✅ **85%+** of orders are successfully delivered
- 📱 **UPI** is the most preferred payment method
- 👨‍💼 Customers aged **26–35** contribute the highest revenue
- 📦 **Laptop & Smartphone** are the best-selling products

---

## 📚 What I Learned

- Designing a **relational database schema** from scratch
- Building an **ETL pipeline** using Python and Pandas
- Writing **10 analytical SQL queries** with window functions, CTEs and aggregations
- Creating **data visualizations** using Matplotlib and Seaborn
- Building a **Power BI dashboard** with DAX measures
- Deriving **business insights** from raw data

---

## 📬 Connect With Me

- 🐙 GitHub: [CHINTANDS26](https://github.com/CHINTANDS26)

---

## 📄 License
MIT — feel free to use and learn from this project!
