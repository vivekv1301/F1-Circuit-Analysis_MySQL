DROP DATABASE f1_data;
CREATE DATABASE f1_data;
USE f1_data;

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

LOAD DATA INFILE 'C:/ProgramData/MySQL/MySQL Server 8.0/Uploads/F1-Performance Analysis/circuits.csv'
INTO TABLE circuits
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS;

# Count circuits in a country
SELECT country, COUNT(*) AS total_circuits
FROM circuits
GROUP BY country
ORDER BY total_circuits DESC;

# Highest-Altitude Circuits
SELECT name, country, alt
FROM circuits
ORDER BY alt DESC
LIMIT 5;

# Search Circuits in a given country
SELECT * FROM circuits
WHERE country = 'Italy';

