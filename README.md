# USDA Agricultural Production Analysis

Final project for the SQL for Data Science course (UC Davis, Coursera). Grade: 90%.

## Scenario
In this case study I worked as a data scientist at the USDA (United States Department of Agriculture). The task was to use SQL to answer questions from managers about the production of milk, cheese, coffee, honey and yogurt across US states and years.

## Data
- `milk_production`, `cheese_production`, `coffee_production`, `honey_production`, `yogurt_production`
- `state_lookup`: state names and their ANSI codes

## Questions I answered
- Total milk production in 2023
- Which states produced more than 100 million of cheese in April 2023
- How coffee production changed over the years
- Average honey production in 2022
- Which states had no milk production data in 2023
- Average coffee production in the years when honey production was over 1 million

## What I used
- SQL (SQLite)
- DBeaver
- SUM, AVG, COUNT, GROUP BY
- JOIN and LEFT JOIN
- Subqueries

## What I learned
One row in the cheese data had no state code. At first I counted it as a state, which gave the wrong answer. Now I check for missing values before I count or group the data.

## Files
- `usda_production_analysis.sql`: all the queries, with a comment for each question
