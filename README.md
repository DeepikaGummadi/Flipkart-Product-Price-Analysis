# 🛒 Flipkart Product Price Analysis

![Python](https://img.shields.io/badge/Python-3776AB?style=for-the-badge&logo=python&logoColor=white)
![MySQL](https://img.shields.io/badge/MySQL-4479A1?style=for-the-badge&logo=mysql&logoColor=white)
![Power BI](https://img.shields.io/badge/Power%20BI-F2C811?style=for-the-badge&logo=powerbi&logoColor=black)

## 📌 Project Overview

An end-to-end data analytics project analyzing 19,922 Flipkart products using Python, SQL and Microsoft Power BI.

This project explores product pricing, discount patterns, brand performance, category distribution and customer ratings to generate meaningful business insights and data-driven recommendations.

The project includes data cleaning, exploratory data analysis, SQL-based analysis, data modeling and interactive dashboard development.

## 🎯 Project Objectives

- Analyze product retail and selling prices.
- Identify discount patterns across brands and categories.
- Identify leading brands based on product availability.
- Analyze product distribution across different price segments.
- Understand customer rating patterns.
- Compare retail prices with discounted selling prices.
- Identify data quality issues.
- Generate actionable business recommendations.

## 🛠️ Tools & Technologies

| Tool | Purpose |
|---|---|
| Python | Data cleaning and analysis |
| Pandas | Data manipulation |
| NumPy | Numerical operations |
| Matplotlib & Seaborn | Exploratory data visualization |
| Jupyter Notebook | Python development |
| MySQL | SQL-based data analysis |
| Power Query | Data transformation |
| DAX | Calculated measures and KPIs |
| Microsoft Power BI | Interactive dashboard development |
| GitHub | Project documentation and version control |

## 📊 Key Performance Indicators

| KPI | Value |
|---|---:|
| Total Products | 19,922 |
| Total Recorded Brands | 3,357 |
| Total Categories | 35 |
| Average Retail Price | ₹2.98K |
| Average Selling Price | ₹1.97K |
| Average Discount | 40.52% |
| Average Rating | 3.81 / 5 |
| Total Potential Savings | ₹20.04M |
| Highly Rated Products | 1,119 |
| Highly Rated Products Percentage | 61% |
| Unrated Products Percentage | 90.77% |
| Budget Segment Products | 75.4% |

*Values represent the unfiltered Power BI report. Potential savings represent the difference between listed retail and selling prices, not actual customer transaction savings. Highly rated products percentage is calculated among rated products.*

## 🔄 Project Workflow

1. Data collection and understanding
2. Data cleaning and preprocessing using Python
3. Handling missing values and duplicate records
4. Data type conversion and feature engineering
5. Exploratory Data Analysis (EDA)
6. SQL-based data analysis
7. Data transformation using Power Query
8. Data modeling and DAX measure creation
9. Interactive Power BI dashboard development
10. Business insights and recommendations

## 🧹 Data Cleaning & Preparation

The dataset was cleaned and transformed to improve consistency and analytical accuracy.

- Handled missing values and duplicate records.
- Standardized column names and data types.
- Cleaned product pricing and rating information.
- Corrected and consolidated product categories.
- Handled missing brand information.
- Created discount amount and discount percentage columns.
- Classified products into price segments.
- Created discount and rating categories.
- Prepared the cleaned dataset for SQL and Power BI analysis.

## 📈 Power BI Dashboard

The interactive Power BI report consists of six analytical pages.

### 1. Executive Overview

Provides a consolidated view of the product catalogue and key performance indicators.

**Visualizations:**

- Seven KPI cards
- Top 8 categories by product count
- Price segment distribution
- Average discount by price segment
- Top 5 brands by product count
- Rating distribution
- Highest discounted categories

### 2. Pricing Analysis

Explores product pricing, discount patterns and potential savings.

**Visualizations:**

- Total products
- Average selling price
- Average discount
- Total potential savings
- Average selling price and discount by category
- Price segment distribution
- Top 5 brands by average price
- Discount range distribution
- Retail price vs. selling price

### 3. Brand Analysis

Analyzes brand-wise product availability, pricing, discounts and ratings.

**Visualizations:**

- Top 10 brands by product count
- Top 5 brands by average selling price
- Top 5 brands by discount
- Top 5 brands by rating
- Brand performance matrix

Unknown brands are excluded from the leading-brand product count charts to highlight identifiable brands.

### 4. Category Analysis

Provides insights into product categories and their pricing characteristics.

**Visualizations:**

- Top 10 categories by product count
- Top 5 categories by average selling price
- Top 5 categories by discount
- Top 5 categories by rating
- Category performance matrix

### 5. Rating Analysis

Explores customer ratings and product rating distribution.

**Visualizations:**

- Total rated products
- Average rating
- Highly rated products
- Highly rated products percentage
- Rating distribution
- Average selling price by rating
- Average discount by rating
- Top 5 categories by rating
- Rating performance matrix

### 6. Insights & Recommendations

Summarizes important analytical findings and provides business recommendations related to pricing, discounts, product segments, customer ratings and data quality.

## 🎨 Interactive Dashboard Features

- Six interactive report pages
- 23 KPI cards
- 26 charts and analytical matrices
- 16 interactive slicers
- Page navigation buttons
- Clear all slicers functionality
- Back to Overview navigation
- Interactive cross-filtering
- Custom dashboard backgrounds
- Customized KPI icons
- Flipkart-inspired visual theme

## 💡 Key Business Insights

- The dataset contains 19,922 products distributed across 35 corrected categories.
- Clothing and Jewellery are the largest product categories by product count.
- Budget products account for approximately 75.4% of the product catalogue.
- The average product discount is 40.52%.
- The average selling price is ₹1.97K compared with an average retail price of ₹2.98K.
- Wearable Smart Devices have an average discount of approximately 57.29%.
- Approximately 90.77% of products have no recorded customer rating.
- Among rated products, approximately 61% are classified as highly rated.
- Missing and unknown brand information highlights opportunities for improving data quality.

## 🚀 Business Recommendations

| Area | Recommendation |
|---|---|
| Data Quality | Correct missing and unknown brand information. |
| Pricing Strategy | Compare competitor pricing to identify pricing opportunities. |
| Discount Optimization | Evaluate discounts alongside sales and profit margin data. |
| Customer Engagement | Encourage customers to submit genuine ratings and reviews. |
| Product Strategy | Evaluate demand before expanding premium and luxury product segments. |
| Category Strategy | Use category-level insights to support product assortment decisions. |

## 📁 Project Contents

The repository contains the following project resources:

- Original and cleaned datasets
- Category mapping files
- Python data cleaning and EDA notebooks
- SQL analysis queries
- Power BI dashboard (.pbix)
- Dashboard background images
- Custom KPI and navigation icons
- Project documentation

## ▶️ How to Run the Project

1. Clone or download this GitHub repository.
2. Open the Python notebook using Jupyter Notebook.
3. Install the required Python libraries.
4. Execute the data cleaning and analysis notebook.
5. Import the cleaned dataset into MySQL.
6. Execute the SQL analysis queries.
7. Open the `.pbix` file using Microsoft Power BI Desktop.
8. Update the dataset source path if required.
9. Refresh the data and explore the interactive dashboard.

## ⚠️ Data Limitations

- The dataset represents product catalogue information rather than actual sales transactions.
- A significant proportion of products have missing ratings.
- Some brand information is unavailable or unknown.
- Revenue, profit, inventory movement and customer demand cannot be directly measured using the available product data.

## 📝 Conclusion

This project demonstrates the practical application of Python, SQL and Power BI to solve real-world e-commerce data analytics problems.

It transforms raw product data into structured analytical information and interactive visualizations, enabling a better understanding of product pricing, discount strategies, brand performance, category distribution and customer ratings.

## 👩‍💻 Author

**Deepika Gummadi**

Aspiring Data Analyst | Python | SQL | Power BI | Excel | Data Visualization

GitHub: [DeepikaGummadi](https://github.com/DeepikaGummadi)

---

⭐ If you find this project useful, consider giving this repository a star!

*This project was developed for educational and portfolio purposes and is not officially affiliated with Flipkart.*
