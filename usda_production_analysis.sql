-- USDA Agricultural Production Analysis
-- Final project for SQL for Data Science (UC Davis, Coursera)
-- Scenario: data scientist at the USDA, answering questions about
-- milk, cheese, coffee, honey and yogurt production across US states
-- Tables: milk_production, cheese_production, coffee_production,
--         honey_production, yogurt_production, state_lookup


-- 1. Total milk production for 2023
SELECT SUM(Value)
FROM milk_production
WHERE Year = 2023;


-- 2. States with cheese production over 100 million in April 2023
-- (State_ANSI IS NOT NULL leaves out the row that has no state code)
SELECT COUNT(*)
FROM cheese_production
WHERE Year = 2023 AND Period = 'APR'
  AND Value > 100000000
  AND State_ANSI IS NOT NULL;


-- 3. Coffee production by year
SELECT Year, SUM(Value)
FROM coffee_production
GROUP BY Year;


-- 4. Average honey production for 2022
SELECT AVG(Value)
FROM honey_production
WHERE Year = 2022;


-- 5. All state names with their ANSI codes
SELECT *
FROM state_lookup;


-- 6. All states with their cheese production in April 2023,
--    including states that produced none
SELECT s.State, c.Value
FROM state_lookup s
LEFT JOIN cheese_production c
  ON s.State_ANSI = c.State_ANSI AND c.Year = 2023 AND c.Period = 'APR';


-- 7. Total yogurt production in 2022 for states that also have
--    cheese production data in 2023
SELECT SUM(y.Value)
FROM yogurt_production y
WHERE y.Year = 2022 AND y.State_ANSI IN (
    SELECT DISTINCT c.State_ANSI FROM cheese_production c WHERE c.Year = 2023);


-- 8. States missing from milk_production in 2023
SELECT s.State
FROM state_lookup s
LEFT JOIN milk_production m ON s.State_ANSI = m.State_ANSI AND m.Year = 2023
WHERE m.State_ANSI IS NULL;


-- 9. Average coffee production for the years when honey production
--    was over 1 million
SELECT AVG(c.Value)
FROM coffee_production c
WHERE c.Year IN (
    SELECT h.Year FROM honey_production h WHERE h.Value > 1000000
);
