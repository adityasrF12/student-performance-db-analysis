# Student Academic Performance: Relational Database and Optimization
> **Course Project:** CIS 556 - Database Systems (University of Michigan-Dearborn)
> **Status:** Optimized for PostgreSQL Performance

## Project Overview
This project explores the factors influencing student academic success in Bangladesh using the **Student Performance-BD dataset**. By migrating a flat-file dataset into a structured **Relational Database Management System (RDBMS)**, I analyzed how behavioral and socio-economic factors correlate with grades.

## Database Architecture
I designed a normalized schema consisting of four entities to capture the multi-dimensional nature of student success:
* **Students**: Demographic core data including Age, Gender, and Location.
* **ParentalDetails**: Socio-economic influences such as Education, Job, and Involvement level.
* **SchoolAcademicDetails**: Behavioral metrics including Attendance, Study Time, and Internet Access.
* **SubjectScores**: Performance metrics across 5 core subjects: English, Math, Science, Social Science, and Art/Culture.

## Performance Optimization
A key focus of this project was improving query efficiency through advanced database management techniques:

1. **Strategic Indexing**: Implemented B-Tree indexes on high-frequency join and filter columns, such as `attendance` and `parental_involvement`.
2. **Calculated Field Denormalization**: To reduce CPU overhead during reporting, I pre-calculated `average_score` and assigned students to a `score_category` within the table schema.
3. **Results**: These optimizations reduced query execution time from **27.207ms** to **17.933ms**, representing a **~34% improvement**.

## Key Analytical Findings
* **Attendance Impact**: A strong positive correlation was identified between high attendance (90-100%) and top-tier academic scores.
* **Digital Access**: Students with home internet access showed higher representation in the top score brackets compared to those without.
* **At-Risk Identification**: Developed a predictive SQL query to flag students with **<50% attendance**, enabling early academic intervention.

## Repository Structure
* `/scripts`: Python (Pandas) scripts for data cleaning and relational segregation.
* `/sql`: DDL schema, baseline queries, optimization logic, and risk assessment scripts.
* `Final_Report_DBS.pdf`: Comprehensive project report including ER diagrams and heatmaps.

## How to Reproduce

1. **Environment Setup**: Ensure you have a PostgreSQL database and a Python environment with `pandas` installed.
2. **Download Data**: Obtain the raw `data_set.csv` from [Kaggle](https://www.kaggle.com/datasets/satayjit/student-performance-bd) and place it in your `/data` folder.
3. **Data Pre-processing**:
   - Run `scripts/dataset_cleanup.py` to handle missing values, normalize text, and validate score ranges.
   - Run `scripts/dataset_segregation_to_relations.py` to split the cleaned data into relational CSVs (Students, ParentalDetails, etc.).
4. **Database Initialization**:
   - Execute `sql/ddl_schema.sql` to create the table structures and import the segregated CSV files into PostgreSQL.
5. **Analysis and Optimization**:
   - Run `sql/queries.sql` to generate baseline performance metrics.
   - Execute `sql/performance_optimization.sql` to apply B-Tree indexes and pre-calculate denormalized fields.
   - Run `sql/optimized_queries.sql` to verify the execution time improvements.
6. **Risk Assessment**:
   - Run `sql/students_performance_at_risk.sql` to generate the final list of students requiring academic intervention based on low attendance.