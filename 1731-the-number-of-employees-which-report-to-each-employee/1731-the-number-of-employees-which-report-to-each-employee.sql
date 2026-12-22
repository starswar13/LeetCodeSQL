# Write your MySQL query statement below
SELECT e.employee_id , e.name , COUNT(p.employee_id) AS reports_count , ROUND(AVG(p.age)) as average_age
FROM Employees AS e
JOIN Employees AS p
    ON e.employee_id = p.reports_to
GROUP BY e.employee_id, e.name
ORDER BY e.employee_id;