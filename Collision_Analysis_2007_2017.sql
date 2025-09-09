CREATE DATABASE TrafficCollisions

USE TrafficCollisions

-- Observation 1: Frequency of Accidents by Environmental Conditions

SELECT ENVIRONMENT_CONDITION, COUNT(*) AS ConditionAccidents
FROM Collisions
GROUP BY ENVIRONMENT_CONDITION
ORDER BY ConditionAccidents DESC;

-- Observation 2: Top 5 Accident Counts by Location

SELECT TOP 5 c.LOCATION, COUNT(*) AS LocationAccidents, c.COLLISION_TYPE, COUNT(*) AS CollisionTypeCount
FROM Collisions c
GROUP BY c.LOCATION, c.COLLISION_TYPE
ORDER BY LocationAccidents DESC, CollisionTypeCount DESC;

-- Advanced Observation of the relationship between environmental conditions and specific collision types
SELECT ENVIRONMENT_CONDITION, COLLISION_TYPE, COUNT(*) AS ConditionCollisionCount
FROM Collisions
GROUP BY ENVIRONMENT_CONDITION, COLLISION_TYPE
ORDER BY ConditionCollisionCount DESC;

-- The total accidents by year from 2007 to 2017

SELECT YEAR(ACCIDENTDATE) AS Year, COUNT(*) AS TotalAccidents
FROM Collisions
WHERE YEAR(ACCIDENTDATE) BETWEEN 2007 AND 2017
GROUP BY YEAR(ACCIDENTDATE)
ORDER BY Year;

-- The three most accident-prone locations

SELECT TOP 3 LOCATION, COUNT(*) AS LocationAccidents
FROM Collisions
GROUP BY LOCATION
ORDER BY LocationAccidents DESC;

-- The environmental conditions and lighting that might have impacted the higher volume of accidents in 2012

SELECT ENVIRONMENT_CONDITION, LIGHT, COUNT(*) AS AccidentsCount
FROM Collisions
WHERE YEAR(ACCIDENTDATE) = 2012
GROUP BY ENVIRONMENT_CONDITION, LIGHT
ORDER BY AccidentsCount DESC;

SELECT 
    YEAR(ACCIDENTDATE) AS Year,
    MONTH(ACCIDENTDATE) AS Month,
    COUNT(*) AS AccidentsCount
INTO #TempTable
FROM Collisions
WHERE YEAR(ACCIDENTDATE) BETWEEN 2007 AND 2017
GROUP BY YEAR(ACCIDENTDATE), MONTH(ACCIDENTDATE);

--  Perform a year-over-year analysis of accident data from 2007 to 2017

SELECT 
    Year,
    SUM(CASE WHEN Month = 1 THEN AccidentsCount ELSE 0 END) AS Jan,
    SUM(CASE WHEN Month = 2 THEN AccidentsCount ELSE 0 END) AS Feb,
    SUM(CASE WHEN Month = 3 THEN AccidentsCount ELSE 0 END) AS Mar,
    SUM(CASE WHEN Month = 4 THEN AccidentsCount ELSE 0 END) AS Apr,
    SUM(CASE WHEN Month = 5 THEN AccidentsCount ELSE 0 END) AS May,
    SUM(CASE WHEN Month = 6 THEN AccidentsCount ELSE 0 END) AS Jun,
    SUM(CASE WHEN Month = 7 THEN AccidentsCount ELSE 0 END) AS Jul,
    SUM(CASE WHEN Month = 8 THEN AccidentsCount ELSE 0 END) AS Aug,
    SUM(CASE WHEN Month = 9 THEN AccidentsCount ELSE 0 END) AS Sep,
    SUM(CASE WHEN Month = 10 THEN AccidentsCount ELSE 0 END) AS Oct,
    SUM(CASE WHEN Month = 11 THEN AccidentsCount ELSE 0 END) AS Nov,
    SUM(CASE WHEN Month = 12 THEN AccidentsCount ELSE 0 END) AS Dec,
    SUM(AccidentsCount) AS Total,
    AVG(AccidentsCount) AS Avg,
    MIN(AccidentsCount) AS Min,
    MAX(AccidentsCount) AS Max
FROM (
    SELECT 
        YEAR(ACCIDENTDATE) AS Year,
        MONTH(ACCIDENTDATE) AS Month,
        COUNT(*) AS AccidentsCount
    FROM Collisions
    WHERE YEAR(ACCIDENTDATE) BETWEEN 2007 AND 2017
    GROUP BY YEAR(ACCIDENTDATE), MONTH(ACCIDENTDATE)
) AS YearMonthCounts
GROUP BY Year
ORDER BY Year;

