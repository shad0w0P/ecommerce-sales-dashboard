# 🛒 E-commerce Sales & Customer Insights Dashboard

## 🚀 Overview
This project analyzes an e-commerce sales dataset to uncover key business insights such as sales trends, customer behavior, and product performance using Python, SQL, and Power BI.

## 🎯 Objectives
- Clean and preprocess raw sales data
- Analyze sales performance across categories and regions
- Identify top customers and products
- Build an interactive dashboard

## 🛠️ Tech Stack
- Python (Pandas, NumPy)
- SQL (MySQL)
- Power BI

## 📂 Dataset
- **Source:** [Superstore Sales Dataset (Kaggle)](https://www.kaggle.com/datasets/vivek468/superstore-dataset-final)
- **Features:**
  - Order Date
  - Sales
  - Profit
  - Category
  - Customer Name
  - Region

> ⚠️ Download the dataset from Kaggle and place it at `data/raw/superstore.csv`

## 📁 Project Structure
```
ecommerce-sales-dashboard/
├── data/
│   ├── raw/
│   │   └── superstore.csv        # (Download from Kaggle)
│   └── processed/
│       └── cleaned_data.csv      # Auto-generated after running cleaning script
├── notebooks/
│   └── analysis.ipynb            # EDA & analysis notebook
├── sql/
│   └── queries.sql               # SQL queries for business insights
├── dashboard/
│   └── ecommerce_dashboard.pbix  # Power BI dashboard file
├── images/
│   └── dashboard.png             # Dashboard screenshot
├── src/
│   └── cleaning.py               # Data cleaning script
├── README.md
├── requirements.txt
└── .gitignore
```

## 🔍 Key Analysis
- Total sales and profit
- Top-selling products
- Region-wise performance
- Monthly sales trends

## 📊 Dashboard
![Dashboard](images/dashboard.png)

## 🧠 Insights
- Technology category generated the highest revenue
- West region had the highest sales
- A small number of customers contributed to most revenue

## ⚙️ How to Run

1. **Clone this repository**
   ```bash
   git clone https://github.com/your-username/ecommerce-sales-dashboard.git
   cd ecommerce-sales-dashboard
   ```

2. **Install dependencies**
   ```bash
   pip install -r requirements.txt
   ```

3. **Download the dataset** from [Kaggle](https://www.kaggle.com/datasets/vivek468/superstore-dataset-final) and place it at:
   ```
   data/raw/superstore.csv
   ```

4. **Run the cleaning script**
   ```bash
   python src/cleaning.py
   ```

5. **Open the analysis notebook**
   ```bash
   jupyter notebook notebooks/analysis.ipynb
   ```

6. **Open the dashboard** in Power BI Desktop:
   ```
   dashboard/ecommerce_dashboard.pbix
   ```

## 📌 Future Improvements
- Add customer segmentation (RFM analysis)
- Build prediction model for sales forecasting

## 👤 Author
**Atul Pandey**
