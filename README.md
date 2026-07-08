# SQL Data Cleaning Project - Nashville Housing Dataset

## Project Overview

This project demonstrates the process of cleaning and preparing a real-world dataset using SQL.

The goal was to transform raw, inconsistent housing data into a cleaner and more structured dataset that can be used for further analysis and reporting.

The project was completed using **MySQL 8.0** while practicing real-world data cleaning techniques.

---

## Dataset

**Dataset Name:** Nashville Housing Dataset

The dataset contains information about property sales, including:

- Property addresses
- Owner information
- Sale dates
- Sale prices
- Land details
- Property characteristics

The original dataset contained several data quality issues such as:

- Missing values
- Duplicate records
- Inconsistent formatting
- Unstructured address fields
- Unnecessary columns

---

# Data Cleaning Process

## 1. Standardizing Date Formats

### Problem:
The original sale date column contained inconsistent date formats.

### Solution:
- Created a new date column.
- Converted the original values into a standard DATE format.

SQL techniques used:

- `ALTER TABLE`
- `UPDATE`
- `STR_TO_DATE()`

---

## 2. Handling Missing Property Addresses

### Problem:
Some records had missing property addresses.

### Solution:
Used self JOIN logic to find matching records using `ParcelID` and populate missing values.

SQL techniques used:

- Self JOIN
- `IFNULL()`
- UPDATE statements

---

## 3. Splitting Address Information

### Problem:
Address information was stored in a single column.

Example:

```
123 Main Street, Nashville
```

### Solution:
Separated the information into individual columns:

- Property Address
- City
- Owner Address
- Owner City
- Owner State

SQL techniques used:

- `SUBSTRING_INDEX()`
- `TRIM()`

---

## 4. Standardizing Categorical Values

### Problem:
The `SoldAsVacant` column contained inconsistent values:

```
Y
N
Yes
No
```

### Solution:

Converted:

```
Y → Yes

N → No
```

SQL techniques used:

- `CASE` statements
- UPDATE queries

---

## 5. Removing Duplicate Records

### Problem:
The dataset contained duplicate property records.

### Solution:

Identified duplicates using:

- `ROW_NUMBER()`
- Window functions
- Partitioning

Removed unnecessary duplicate records while keeping the original record.

---

## 6. Removing Unused Columns

### Problem:

Some columns were no longer required after cleaning.

### Solution:

Removed unnecessary columns to improve dataset structure.

SQL techniques used:

- `ALTER TABLE`
- `DROP COLUMN`

---

# SQL Skills Practiced

- SELECT statements
- Filtering data
- JOIN operations
- Self JOIN
- CTE (Common Table Expressions)
- Window Functions
- ROW_NUMBER()
- CASE statements
- String Functions
- Data Transformation
- Data Cleaning
- Table Alteration

---

# Project Structure

```
SQL-Data-Cleaning-Project
│
├── README.md
│
├── data
│   └── NashvilleHousing.csv
│
├── sql
│   └── data_cleaning_mysql.sql
│
└── screenshots
    ├── before_cleaning.png
    └── after_cleaning.png
```

---

# Before Cleaning

The raw dataset contained:

- Missing addresses
- Duplicate records
- Unformatted dates
- Combined address fields
- Inconsistent values

---

# After Cleaning

The final dataset:

- Contains standardized dates
- Has separated address columns
- Has consistent category values
- Has duplicate records removed
- Is ready for analysis

---

# Key Learnings

Through this project, I improved my understanding of how SQL is used in real-world data preparation workflows.

I learned that before performing analysis, data quality is one of the most important steps because accurate insights depend on clean and reliable data.

---

# Tools Used

- MySQL 8.0
- MySQL Workbench
- Git & GitHub

---

# Future Improvements

Possible next steps:

- Perform Exploratory Data Analysis (EDA)
- Create visualizations using Power BI
- Build dashboards from the cleaned dataset

---

## Author

Kanishka Dilhara

BSc Management Information Systems (MIS) Student

Interested in Data Analytics, SQL, and Data Science