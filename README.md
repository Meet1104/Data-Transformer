# 📊 SQL Project – Customers, Orders & Employees

## 📌 Overview
This project demonstrates SQL concepts using three relational tables:
- **Customer** – Customer information
- **Orders** – Order details
- **Employee** – Employee details

The project covers:
- Table creation with **Primary** & **Foreign Keys**
- **INSERT** statements for sample data
- **JOINs**, **Subqueries**, **Aggregate Functions**
- **String & Date Functions**
- **Window Functions** like `RANK()` and running totals

---

## 🗄 Database Schema

### **Customer**
| Column           | Type         | Description            |
|------------------|-------------|------------------------|
| CustomerID       | INT (PK)    | Unique customer ID     |
| FirstName        | VARCHAR(20) | First name             |
| LastName         | VARCHAR(20) | Last name              |
| Email            | VARCHAR(30) | Email address          |
| RegistrationDate | DATE        | Date registered        |

### **Orders**
| Column     | Type          | Description           |
|------------|--------------|-----------------------|
| OrderID    | INT (PK)     | Unique order ID        |
| CustomerID | INT (FK)     | Linked customer ID     |
| OrderDate  | DATE         | Date of the order      |
| TotalAmount| DECIMAL(10,2)| Total order amount     |

### **Employee**
| Column     | Type           | Description          |
|------------|---------------|----------------------|
| EmployeeID | INT (PK)      | Unique employee ID    |
| FirstName  | VARCHAR(20)   | First name            |
| LastName   | VARCHAR(20)   | Last name             |
| Department | VARCHAR(20)   | Department name       |
| HireDate   | DATE          | Date joined           |
| Salary     | DECIMAL(12,2) | Salary amount         |

### INNER JOIN (Orders + Customers)
<img width="430" height="80" alt="Screenshot 2025-08-12 at 11 13 45 PM" src="https://github.com/user-attachments/assets/b65c6922-c1a1-40b2-b2a2-7d6de0d13dc1" />

### LEFT JOIN between Customers and Orders
<img width="430" height="80" alt="Screenshot 2025-08-12 at 11 13 55 PM" src="https://github.com/user-attachments/assets/219dde06-d41e-463f-b880-125bf1d8bfc2" />

### RIGHT JOIN: Customers + Orders
<img width="427" height="78" alt="Screenshot 2025-08-12 at 11 41 21 PM" src="https://github.com/user-attachments/assets/93d1635b-dae3-40ed-8235-916d04212c3c" />

### FULL OUTER JOIN: Customers + Orders
<img width="427" height="75" alt="Screenshot 2025-08-12 at 11 43 04 PM" src="https://github.com/user-attachments/assets/38448cca-1e15-4f4e-b9f1-43cb3c396e78" />

### Customers with orders above average amount
<img width="556" height="73" alt="Screenshot 2025-08-12 at 11 16 00 PM" src="https://github.com/user-attachments/assets/ad607e34-7d49-400b-ba9c-01ad09544696" />

###  Employees with salary above average
<img width="520" height="67" alt="Screenshot 2025-08-12 at 11 16 14 PM" src="https://github.com/user-attachments/assets/74b6dc08-5383-4190-9ab5-03e9055ca711" />

### Extract Year & Month from OrderDate
<img width="263" height="82" alt="Screenshot 2025-08-12 at 11 16 30 PM" src="https://github.com/user-attachments/assets/6ce2a515-d8e3-4a75-99c1-0939229cee3a" />

### Days between OrderDate & today
<img width="204" height="82" alt="Screenshot 2025-08-12 at 11 16 51 PM" src="https://github.com/user-attachments/assets/cba31a84-8802-44f1-ab4c-d58bc4b27508" />

### Format OrderDate as DD-MMM-YYYY
<img width="191" height="82" alt="Screenshot 2025-08-12 at 11 17 01 PM" src="https://github.com/user-attachments/assets/40cf1b63-966e-4399-ba70-7374d2b39e61" />

### Concatenate FirstName + LastName
<img width="103" height="82" alt="Screenshot 2025-08-12 at 11 17 11 PM" src="https://github.com/user-attachments/assets/99039b4a-454a-4a65-a967-e67d5257532d" />

### Replace 'John' with 'Jonathan'
<img width="222" height="82" alt="Screenshot 2025-08-12 at 11 17 25 PM" src="https://github.com/user-attachments/assets/84a1fd2a-fa52-4cac-8bd1-301b380a8fac" />

### Uppercase FirstName, lowercase LastName
<img width="243" height="82" alt="Screenshot 2025-08-12 at 11 17 38 PM" src="https://github.com/user-attachments/assets/52aaa0df-5ff7-445c-8591-d7924745f0ec" />

### Trim spaces in Email
<img width="172" height="82" alt="Screenshot 2025-08-12 at 11 17 49 PM" src="https://github.com/user-attachments/assets/5140a1a1-69af-42b9-a817-3a0332086df7" />

### Running total of TotalAmount
<img width="378" height="82" alt="Screenshot 2025-08-12 at 11 18 03 PM" src="https://github.com/user-attachments/assets/4d224e6f-1814-4e39-85ea-b592e1c6c867" />

### Rank orders by TotalAmount
<img width="259" height="75" alt="Screenshot 2025-08-13 at 12 02 05 AM" src="https://github.com/user-attachments/assets/27659f1a-23f8-4784-830f-549c47b8cbf7" />

### Assign discount based on TotalAmount
<img width="273" height="75" alt="Screenshot 2025-08-13 at 12 03 07 AM" src="https://github.com/user-attachments/assets/970ec188-30a1-4932-97ca-f8b544925115" />

### Categorize employee salaries
<img width="456" height="75" alt="Screenshot 2025-08-13 at 12 04 10 AM" src="https://github.com/user-attachments/assets/0b511509-2628-4e25-9e99-e00ba6c5af28" />
















