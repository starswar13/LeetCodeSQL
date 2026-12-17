# Write your MySQL query statement below
SELECT e.name 
FROM Employee AS e
JOIN Employee as e1
ON e.id = e1.managerId
GROUP BY e1.managerId
HAVING COUNT(*) >= 5;