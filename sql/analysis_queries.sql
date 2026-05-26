-- Query 1: Attrition by Department

SELECT Department,
COUNT(*) AS AttritionCount
FROM employees
WHERE Attrition='Yes'
GROUP BY Department
ORDER BY AttritionCount DESC;


-- Query 2: Overtime impact on attrition

SELECT OverTime,
Attrition,
COUNT(*) EmployeeCount
FROM employees
GROUP BY OverTime,Attrition;


-- Query 3: Attrition by Job Role

SELECT JobRole,
COUNT(*) AS AttritionCount
FROM employees
WHERE Attrition='Yes'
GROUP BY JobRole
ORDER BY AttritionCount DESC;


-- Query 4: Income level analysis

SELECT Income_Level,
COUNT(*) AS EmployeeCount
FROM employees
GROUP BY Income_Level;


-- Query 5: Work-life balance impact

SELECT WorkLifeBalance,
Attrition,
COUNT(*) EmployeeCount
FROM employees
GROUP BY WorkLifeBalance,Attrition;


-- Query 6: Attrition by Age Group

SELECT Age_Group,
COUNT(*) AS AttritionCount
FROM employees
WHERE Attrition='Yes'
GROUP BY Age_Group;


-- Query 7: Department salary analysis

SELECT Department,
AVG(MonthlyIncome)
FROM employees
GROUP BY Department;


-- Query 8: Experience level distribution

SELECT Experience_Level,
COUNT(*)
FROM employees
GROUP BY Experience_Level;


-- Query 9: Top risky roles

SELECT JobRole,
COUNT(*) AS AttritionCount
FROM employees
WHERE Attrition='Yes'
GROUP BY JobRole
ORDER BY AttritionCount DESC
LIMIT 5;


-- Query 10: Workforce summary

SELECT
COUNT(*) TotalEmployees,
AVG(MonthlyIncome) AvgSalary,
AVG(JobSatisfaction) AvgSatisfaction
FROM employees;