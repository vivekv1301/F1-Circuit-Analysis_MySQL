# Formula 1 Circuits SQL Project

## 📌 Overview
This project demonstrates how to **create, load, and query** a Formula 1 circuits dataset using **MySQL**.  
It involves:
- Creating a structured database and table.
- Importing a CSV dataset into MySQL.
- Running analytical queries to extract insights.

Dataset contains details of **77 Formula 1 circuits worldwide**, including:
- Circuit name
- Location & country
- Latitude, longitude, and altitude
- Wikipedia URL

---

## 🛠️ Technologies Used
- **MySQL Server 8.0**
- **MySQL Workbench**
- CSV Data File (`circuits.csv`)

---

## 📂 Project Structure
```
F1-Performance Analysis/
│── circuits.csv              # Dataset (CSV format)
│── f1_circuits.sql            # SQL script with schema + queries
│── README.md                  # Project documentation
```

---

## 📄 Dataset Columns
| Column       | Type          | Description                          |
|--------------|--------------|--------------------------------------|
| circuit_id   | INT           | Unique ID for each circuit           |
| circuit_ref  | VARCHAR(50)   | Short reference name                  |
| name         | VARCHAR(100)  | Full name of the circuit              |
| location     | VARCHAR(100)  | City/town of the circuit              |
| country      | VARCHAR(50)   | Country where circuit is located      |
| lat          | DECIMAL(9,6)  | Latitude coordinate                   |
| lng          | DECIMAL(9,6)  | Longitude coordinate                  |
| alt          | INT           | Altitude in meters                    |
| url          | TEXT          | Wikipedia link                        |

---

## ⚙️ SQL Script

```sql
-- Drop and recreate the database
DROP DATABASE f1_data;
CREATE DATABASE f1_data;
USE f1_data;

-- Create the circuits table
CREATE TABLE circuits (
    circuit_id   SERIAL PRIMARY KEY,
    circuit_ref  VARCHAR(50) NOT NULL UNIQUE,
    name         VARCHAR(100) NOT NULL,
    location     VARCHAR(100),
    country      VARCHAR(50),
    lat          DECIMAL(9,6),
    lng          DECIMAL(9,6),
    alt          INT,
    url          TEXT
);

-- Load the dataset into the table
LOAD DATA INFILE 'C:/ProgramData/MySQL/MySQL Server 8.0/Uploads/F1-Performance Analysis/circuits.csv'
INTO TABLE circuits
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS;

-- Count circuits in each country
SELECT country, COUNT(*) AS total_circuits
FROM circuits
GROUP BY country
ORDER BY total_circuits DESC;

-- Top 5 highest-altitude circuits
SELECT name, country, alt
FROM circuits
ORDER BY alt DESC
LIMIT 5;

-- Search circuits in Italy
SELECT * FROM circuits
WHERE country = 'Italy';
```

---

## 📊 Example Insights
- **Most circuits** are located in the **USA** and **Italy**.
- **Highest circuit** is located in Mexico at over 2200 meters altitude.
- **Italy** has multiple historic F1 tracks.

---

## 🚀 How to Run
1. Move `circuits.csv` into your MySQL `secure_file_priv` folder.
   ```sql
   SHOW VARIABLES LIKE 'secure_file_priv';
   ```
2. Open MySQL Workbench and connect to your server.
3. Copy and paste the SQL script above into a query tab.
4. Execute the script to:
   - Create the database
   - Create the table
   - Load the dataset
   - Run the example queries
5. View query results in MySQL Workbench.

---

## 📝 Author
**Vivek T**  
Passionate about Data Engineering & SQL-based analytics.
