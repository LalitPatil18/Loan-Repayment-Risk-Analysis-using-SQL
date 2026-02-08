# Loan Repayment Risk Analysis using SQL

## 📌 One‑Line Summary

This project uses SQL to analyze **loan repayment behavior** and identify **customers and loans showing early signs of risk** based on delayed EMI payments.

---

## 🎯 Why This Project Matters (Business Context)

Banks lose money when customers **default** on loans. However, default does not happen suddenly — customers usually start **paying EMIs late** before they stop paying completely.

This project focuses on:

> **Identifying repayment stress early, so banks can act before defaults happen.**

---

## 🧩 Problem Statement

* Banks already have loan data, customer data, and repayment history
* The challenge is to answer:

> **Which loans and customers are becoming risky based on their repayment behavior?**

---

## 🗂️ Data Used

The analysis is based on four related tables:

* **Customers** – basic customer information (income, city)
* **Credit Score** – credit score and score band
* **Loans** – loan type, amount, and loan status
* **Repayments** – EMI due date, paid date, and payment status

📌 The dataset represents an **early‑stage loan portfolio**, where payments are mostly *Paid* or *Delayed*.

---

## 🛠️ Tools & Skills

* SQL (MySQL)
* Joins and aggregations
* CASE statements
* Date difference calculations
* Business‑focused analysis

---

## 🔍 What Analysis Was Done (Simple)

### 1️⃣ Portfolio Health Check

* Total number of loans
* Overall default rate

👉 Shows how healthy the loan portfolio is.

---

### 2️⃣ Risk by Loan Type

* Compared default behavior across loan products

👉 Helps identify riskier loan products.

---

### 3️⃣ Credit Score & Income Analysis

* Checked how defaults vary by credit score and income group

👉 Confirms that lower credit score and lower income customers are riskier.

---

### 4️⃣ Delayed EMI Analysis (Early Warning)

* Identified loans with frequent delayed EMIs
* Measured how late customers pay on average

👉 Delayed payments are treated as **early warning signals**.

---

### 5️⃣ High‑Risk Customers

* Found customers with repeated delayed payments

👉 These customers are still paying but are under **repayment stress**.

---

### 6️⃣ Simple Risk Segmentation

Customers were classified into:

* **High Risk** – low credit score + many delayed EMIs
* **Medium Risk** – moderate credit score + some delays
* **Low Risk** – stable repayment behavior

👉 Converts raw data into **actionable risk categories**.

---

## 📊 Key Insights

* Defaults are not random; they are influenced by **credit score and income**
* **Delayed EMI behavior** is a strong early indicator of future default risk
* A small group of customers accounts for most delayed payments
* Simple rule‑based logic is effective for early risk detection

---

## 💡 Business Value

* Helps banks **monitor risky customers early**
* Reduces financial loss by enabling **proactive intervention**
* Supports data‑driven credit and monitoring decisions

---

## 🗣️ Project Explaination

> “I analyzed loan and repayment data using SQL to identify early warning signals of loan risk. Since defaults happen after prolonged stress, I focused on delayed EMI behavior and credit score to find risky loans and customers before default occurs.”

---

## ✅ Why this Project

* Clear business problem
* Simple and explainable SQL logic
* Real‑world relevance
* Focus on insights, not just queries

---

*This project is designed to be simple, realistic, and easy to explain in data analyst interviews.*
