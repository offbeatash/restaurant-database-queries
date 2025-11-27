# Restaurant Database Analysis

A comprehensive SQL project demonstrating advanced database operations and query techniques using the Jomato restaurant dataset.

## 📋 Overview

This repository contains SQL solutions for analyzing restaurant data including ratings, cuisines, locations, and customer preferences. The project showcases proficiency in SQL Server functions, stored procedures, and data manipulation techniques.

## 🗂️ Repository Structure

```
assignment-2/
├── restaurant_database_queries.sql    # Complete SQL solution file
├── Jomato.csv                        # Restaurant dataset
└── README.md                         # Project documentation
```

## 🎯 Features Implemented

### 1. **User-Defined Functions**
- Custom function `StuffChicken` to transform restaurant type data
- Dynamically modifies 'Quick Bites' to 'Quick Chicken Bites'

### 2. **Advanced Querying**
- Identification of top-rated restaurants by number of ratings
- Restaurant type and cuisine analysis

### 3. **Conditional Logic**
- Rating classification system:
  - **Excellent**: > 4 stars
  - **Good**: 3.5 - 4 stars
  - **Average**: 3 - 3.5 stars
  - **Bad**: < 3 stars

### 4. **Mathematical & Date Functions**
- `CEILING()`, `FLOOR()`, `ABS()` operations on ratings
- Date extraction (Year, Month, Day) using `GETDATE()`

### 5. **Data Aggregation**
- `ROLLUP` operation for hierarchical totals
- Sum of average costs by restaurant type

## 📊 Dataset

The `Jomato.csv` dataset contains information about restaurants including:
- Restaurant Name & Type
- Ratings & Number of Ratings
- Average Cost
- Online Order & Table Booking availability
- Cuisine Types
- Location (Area & Address)
- Delivery Time

## 🚀 Getting Started

### Prerequisites
- SQL Server 2016 or later
- SQL Server Management Studio (SSMS) or Azure Data Studio

### Setup Instructions

1. **Clone the repository**
   ```bash
   git clone https://github.com/offbeatash/restaurant-database-queries.git
   cd restaurant-database-queries
   ```

2. **Import the dataset**
   - Open SQL Server Management Studio
   - Import `Jomato.csv` into your database
   - Or let the script create the table structure automatically

3. **Execute the SQL file**
   ```sql
   -- Open restaurant_database_queries.sql in SSMS
   -- Execute the script (F5)
   ```

## 💻 Usage Examples

### Running Individual Queries

```sql
-- Example: Get top-rated restaurant with modified type
SELECT TOP 1 
    RestaurantName, 
    CuisinesType,
    dbo.StuffChicken(RestaurantType) AS ModifiedRestaurantType
FROM Jomato
ORDER BY NumberOfRatings DESC;
```

```sql
-- Example: View rating status for all restaurants
SELECT 
    RestaurantName,
    Rating,
    CASE 
        WHEN Rating > 4 THEN 'Excellent'
        WHEN Rating > 3.5 AND Rating <= 4 THEN 'Good'
        WHEN Rating > 3 AND Rating <= 3.5 THEN 'Average'
        ELSE 'Bad'
    END AS RatingStatus
FROM Jomato;
```

## 🔧 Technical Skills Demonstrated

- ✅ Table creation with constraints
- ✅ User-defined functions (UDF)
- ✅ Complex `CASE` statements
- ✅ Aggregate functions with `ROLLUP`
- ✅ Mathematical operations (`CEILING`, `FLOOR`, `ABS`)
- ✅ Date/time functions (`GETDATE`, `YEAR`, `DATENAME`, `DAY`)
- ✅ String manipulation (`STUFF`)
- ✅ Data retrieval and filtering

## 📝 Query Breakdown

| Task | Description | Key Functions |
|------|-------------|---------------|
| Task 1 | String transformation function | `STUFF()`, UDF |
| Task 2 | Top-rated restaurant query | `TOP`, `ORDER BY` |
| Task 3 | Rating classification | `CASE WHEN` |
| Task 4 | Mathematical & date operations | `CEILING()`, `FLOOR()`, `GETDATE()` |
| Task 5 | Aggregation with subtotals | `ROLLUP`, `SUM()` |

## 🤝 Contributing

Contributions, issues, and feature requests are welcome! Feel free to check the issues page.

## 📄 License

This project is created for educational purposes.

## 👨‍💻 Author

**Ashutosh**
- GitHub: [@offbeatash](https://github.com/offbeatash)
- LinkedIn: [Connect on LinkedIn](https://linkedin.com/in/offbeatash)

## ⭐ Acknowledgments

- Dataset: Jomato Restaurant Data
- Project conducted as part of SQL coursework

---

*If you found this project helpful, please consider giving it a star ⭐*
