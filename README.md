# Sales & Customer Database Analysis (AdventureWorks2012)

Project Overview
This project demonstrates restoring and querying Microsoft's **AdventureWorks2012** relational database using **SQL Server Management Studio (SSMS)**. The goal is to extract unified customer contact details, analyze order headers and line-item sales, track monthly revenue trends for 2011, and calculate customer-specific lifetime spend.

## 🛠️ Tools & Technologies
* **Database Engine:** Microsoft SQL Server
* **IDE / Client:** SQL Server Management Studio (SSMS)
* **Language:** T-SQL
* **Database:** AdventureWorks2012 (restored from .bak backup)

## 🔍 Key Questions Answered
1. **Customer Contact Profiles:** Joined Person.Person, Person.EmailAddress, Person.PersonPhone, and Person.PhoneNumberType using LEFT JOIN to retrieve full person records along with email IDs, phone numbers, and phone number types.
2. **May 2011 Order Headers:** Filtered Sales.SalesOrderHeader to inspect all order-level details placed in May 2011.
3. **May 2011 Order Line Items:** Joined Sales.SalesOrderDetail with Sales.SalesOrderHeader to retrieve item-level sales details for May 2011.
4. **Total Sales in May 2011:** Aggregated TotalDue using SUM() for orders placed between May 1 and May 31, 2011.
5. **2011 Monthly Sales Trend:** Grouped Sales.SalesOrderHeader by month for the year 2011 and ordered results by ascending total sales.
6. **Customer Lifetime Spend:** Joined Sales.SalesOrderHeader, Sales.Customer, and Person.Person to calculate total sales for **Gustavo Achong**.

## 📊 Key Findings
* **Total Sales for Gustavo Achong:** $147,804.9208
* **Total Sales in May 2011:** 567020.9498
* **Lowest-Performing Month in 2011:** 6(June)
* **Highest-Performing Month in 2011:** 10(October)

## 📂 Repository Contents
AdventureWorks2012_Sales_Analysis — Complete SQL script containing commented business questions and final queries.

## 🚀 How to Run
1. Download the AdventureWorks2012.bak sample database from Microsoft's official SQL Server samples repository.
2. Restore the .bak file in **SQL Server Management Studio (SSMS)** via *Object Explorer → Databases → Restore Database...*
3. Open AdventureWorks2012_Sales_Analysis in SSMS, ensure the target database is set to AdventureWorks2012, and execute each query.
