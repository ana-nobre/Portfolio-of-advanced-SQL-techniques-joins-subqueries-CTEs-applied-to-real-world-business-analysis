# Project Overview (Work in Progress)
# Advanced SQL (joins, subqueries and CTEs): Business Insights with the Northwind Database

This repository demonstrates advanced SQL techniques applied to the **Northwind database**, treated here as a proxy for a real business environment.  

The queries are designed to simulate **real-world business scenarios** relevant to **fintech, technology consulting, and retail analytics**.

## 🎯 Project Focus

The goal of this project is to showcase how SQL can be used to solve complex business problems.  
It highlights advanced querying skills, including **subqueries** and **Common Table Expressions (CTEs)**, while producing insights that mirror real-world applications.

## 📊 Example Use Cases with Key SQL Snippets

Each query is stored in its own `.sql` file under `queries_enterprise/`.  
Below are **snippets of the most relevant parts** of each query to highlight technical depth without making the README too long.

### 👥 Customers

- **High-Value Clients**  
  Find top customers by spend. Shows use of `GROUP BY` and aggregation.  
  ```sql
  SELECT c.CustomerID, SUM(od.UnitPrice * od.Quantity) AS TotalSpent
  FROM Customers c
  JOIN Orders o ON c.CustomerID = o.CustomerID
  JOIN OrderDetails od ON o.OrderID = od.OrderID
  GROUP BY c.CustomerID;
  ```

- **Inactive Customers**  

- **Transaction Frequency**  

- **Above Average Spenders**  

### 💼 Sales

- **Employee Performance (CTE Example)**  

- **Late Payments Simulation**  

### 📦 Products

- **Product Insights**  

### 🛡️ Risk & Compliance

- **Fraud Detection**  

---

📌 **Note on Snippets:**  
The SQL examples shown here in the README are **snippets** — short highlights of the most relevant parts of each query (e.g., `GROUP BY`, `HAVING`, `CTE`).  
They are included to make this portfolio concise and recruiter-friendly.  
For the **complete queries**, please check the `.sql` files inside the [`queries_enterprise/`](queries_enterprise/) folder.  

## 🛠️ Technologies Used

- **Database:** Northwind (used here as a business data model)  
- **SQL Techniques:** Subqueries, CTEs, aggregations, anomaly detection, and advanced filtering  

## 🚀 How to Use This Repository

1. Clone the repository.  
2. Set up the **Northwind database** in your SQL environment (MySQL Workbench recommended).  
3. Navigate to the `queries_enterprise/` folder and run the SQL scripts individually.  
4. Review query outputs and logic to understand how insights are derived.  
