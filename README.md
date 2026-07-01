# 🛒 AI-Powered E-Commerce Analytics Dashboard

An end-to-end business intelligence project built using **MySQL, SQL, Power BI, Power Query, and DAX** to analyze e-commerce sales, delivery performance, customer experience, seller risk, and AI-driven business alerts.

The project converts raw transactional data into actionable insights through a clean, interactive three-page Power BI dashboard.

---

## 🖼️ Dashboard Preview

### Executive Overview
![Executive Overview](assets/executive-overview.png)

### Delivery Operations
![Delivery Operations](assets/delivery-operations.png)

### Seller Risk & AI Insights
![Seller Risk and AI Insights](assets/seller-risk-ai-insights.png)

---

## 📌 Project Overview

E-commerce businesses generate large volumes of data across customers, products, orders, sellers, payments, deliveries, and reviews. This project brings those datasets together into a structured analytics solution that helps management answer questions such as:

- Which product categories generate the most revenue?
- How is revenue changing over time?
- Which regions have the highest delivery delays?
- How do delivery delays affect customer experience?
- Which sellers are considered high risk?
- What operational issues require immediate attention?

The final report is divided into three focused dashboard pages:

1. **Executive Overview**
2. **Delivery Operations**
3. **Seller Risk & AI Insights**

---

## 🎯 Business Objective

The main objective of this project is to help an e-commerce company improve:

- Revenue performance
- Delivery efficiency
- Customer satisfaction
- Seller quality
- Risk monitoring
- Operational decision-making

---

## 🧰 Tools & Technologies

| Tool | Purpose |
|---|---|
| **MySQL** | Database creation, storage, joins, views, and analytical queries |
| **SQL** | Data extraction, aggregation, KPI preparation, and business analysis |
| **Power BI** | Interactive dashboard development and business visualization |
| **Power Query** | Data cleaning, transformation, and model preparation |
| **DAX** | Measures and calculated columns for KPIs and trend analysis |
| **Python / AI Concepts** | Sentiment classification, seller-risk scoring, and alert generation |
| **GitHub** | Project documentation and version control |

---

## 🗂️ Data Model

The project uses a relational e-commerce data model containing:

- `customers`
- `sellers`
- `products`
- `orders`
- `order_items`
- `payments`
- `reviews`
- `review_ai_analysis`
- `seller_risk_predictions`
- `ai_alerts`

Key relationships include:

- Customers → Orders
- Orders → Order Items
- Products → Order Items
- Sellers → Order Items
- Orders → Payments
- Orders → Reviews
- Reviews → AI Review Analysis
- Sellers → Seller Risk Predictions

---

## 📊 Dashboard Pages

### 1️⃣ Executive Overview

This page gives management a high-level view of overall business performance.

**Key KPIs**

- Total Revenue
- Total Orders
- Total Customers
- Average Order Value
- Average Review Score
- Late Delivery Rate

**Main Visuals**

- Monthly Revenue Trend
- Orders by Status
- Revenue by Product Category
- Revenue by Shipping State
- Interactive slicers for month, category, state, and order status

![Executive Overview](assets/executive-overview.png)

---

### 2️⃣ Delivery Operations

This page focuses on logistics performance and identifies delivery-related issues.

**Key KPIs**

- Delivered Orders
- Late Orders
- Late Delivery Rate
- Average Delivery Days

**Main Visuals**

- Late Delivery Rate by Shipping State
- Orders by Delivery Status
- Monthly Late Delivery Trend
- Order-level Delivery Details

This page helps identify delayed regions and monitor whether delivery performance is improving or declining.

![Delivery Operations](assets/delivery-operations.png)

---

### 3️⃣ Seller Risk & AI Insights

This page combines seller-risk scoring with AI-style operational alerts.

**Key KPIs**

- Total AI Alerts
- High-Risk Sellers
- Medium-Risk Sellers
- High-Severity Alerts
- Average Risk Probability

**Main Visuals**

- Alerts by Severity
- Sellers by Risk Category
- Main Risk Drivers
- Alerts by Type
- Top Sellers by Risk Probability

This page helps management prioritize sellers and operational issues that require immediate attention.

![Seller Risk and AI Insights](assets/seller-risk-ai-insights.png)

---

## 🤖 AI-Related Features

### Customer Review Sentiment Analysis

Customer feedback is classified into:

- Positive
- Neutral
- Negative

Complaint categories include:

- Late Delivery
- Damaged Packaging
- Wrong Product
- Refund Issue
- Product Quality
- General Feedback

### Seller Risk Scoring

Seller risk is calculated using indicators such as:

- Late-delivery rate
- Cancellation rate
- Negative-review rate
- Average review score
- Revenue contribution

Sellers are grouped into:

- Low Risk
- Medium Risk
- High Risk

### AI Business Alerts

Operational alerts are generated for issues such as:

- Delivery delays
- Seller risk
- Revenue anomalies
- Negative sentiment
- Cancellation spikes
- Freight cost issues
- Customer retention risks

> Note: In the current version, AI outputs are represented through prepared sentiment, risk, and alert tables. A production version can automate these outputs using Python NLP and machine-learning pipelines.

---

## 📈 Important DAX Measures

```DAX
Total Revenue =
SUMX(
    order_items,
    order_items[quantity] * order_items[unit_price]
        + order_items[freight_value]
        - order_items[discount_value]
)
```

```DAX
Total Orders =
DISTINCTCOUNT(orders[order_id])
```

```DAX
Average Order Value =
DIVIDE(
    [Total Revenue],
    [Total Orders]
)
```

```DAX
Late Delivery Rate =
DIVIDE(
    [Late Orders],
    [Delivered Orders]
)
```

```DAX
Average Risk Probability =
AVERAGE(seller_risk_predictions[risk_probability])
```

---

## 🔍 Key Business Insights

The dashboard supports insights such as:

- Revenue concentration across major product categories
- Monthly fluctuations in sales performance
- Delivery delays across shipping regions
- The relationship between delivery performance and customer experience
- Identification of high-risk sellers
- Prioritization of critical operational alerts

These insights can help management improve logistics, seller monitoring, customer satisfaction, and revenue planning.

---

## 📁 Suggested Repository Structure

```text
ecommerce-analytics-dashboard/
│
├── README.md
├── assets/
│   ├── executive-overview.png
│   ├── delivery-operations.png
│   └── seller-risk-ai-insights.png
├── sql/
│   ├── database_schema.sql
│   ├── sample_records.sql
│   └── analysis_queries.sql
├── powerbi/
│   └── ecommerce_analytics_dashboard.pbix
└── docs/
    └── project_summary.pdf
```

---

## 🚀 How to Use This Project

1. Import the SQL script into MySQL.
2. Verify the database tables and records.
3. Open the Power BI file.
4. Update the MySQL connection credentials if required.
5. Refresh the dataset.
6. Use the slicers to explore revenue, delivery, seller risk, and alert trends.

---

## 📝 Brief Project Explanation

This project is an AI-enabled e-commerce analytics solution developed to monitor business performance, logistics efficiency, customer experience, and seller risk. MySQL and SQL were used to organize and analyze the data, while Power BI, Power Query, and DAX were used to build an interactive three-page dashboard.

The Executive Overview summarizes revenue, orders, customers, category performance, and regional sales. The Delivery Operations page identifies late orders, delayed regions, delivery trends, and order-level performance. The Seller Risk & AI Insights page highlights risky sellers, operational risk drivers, alert severity, and AI-style management alerts.

The project demonstrates practical skills in database design, SQL analysis, KPI development, dashboard storytelling, operational analytics, and AI-assisted decision support.

---

## 👤 Author

**K Gautham Nambiar**

- LinkedIn: [linkedin.com/in/kgnambiar](https://linkedin.com/in/kgnambiar)
- GitHub: [github.com/gauthamkn](https://github.com/gauthamkn)

---

⭐ If you found this project useful, consider starring the repository.
