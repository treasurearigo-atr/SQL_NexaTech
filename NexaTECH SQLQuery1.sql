SELECT *
FROM EmployeePerformance
--The HR lead wants to see only employees who have completed more than 20 projects, but only display their staffID, 
--Number of Projects Completed, and Productivity Percent.

SELECT EmployeeID,ProjectsCompleted,ProductivityPercent
FROM EmployeePerformance
WHERE ProjectsCompleted > 20;

 --Some employees are earning high salaries but have low satisfaction levels.Find employees whose Satisfaction Rate
--is below 50 and whose Salary is above 100000

SELECT EmployeeID,SatisfactionRatePercent, Salary
FROM EmployeePerformance
WHERE SatisfactionRatePercent < 50
AND Salary > 100000

--The HR lead wants to see the list all employees who joined the company before 2021
SELECT JoiningDate, EmployeeID
FROM EmployeePerformance
WHERE JoiningDate < '2021'

--NexaTech’s leadership wants to reward the top 5 most productive employees.Sort employees by Productivity Percent
--from highest to lowest and show only the top 5

SELECT TOP 5 EmployeeID, ProductivityPercent
FROM EmployeePerformance
ORDER BY ProductivityPercent DESC;

--HR wants to identify which employees earn the least despite having high Projects Completed (above 10). Sort by
--Salary in ascending order.

SELECT EmployeeID, Salary,ProjectsCompleted
FROM EmployeePerformance
WHERE ProjectsCompleted > 20
ORDER BY Salary;

--HR wants to assess team performance.Show the average Productivity Percentand Satisfaction Rate Percent of all
--employees in the company.

SELECT AVG(SatisfactionRatePercent) AS AvgSatisfactionRate, 
       AVG (ProductivityPercent) AS AvgProductivityPercent
FROM EmployeePerformance

-- Management wants to know how salary levels vary across the company.
SELECT
AVG(Salary) AS Average_Salary,
MAX(Salary) AS Highest_Salary,
MIN(Salary) AS Lowest_Salary
FROM EmployeePerformance


--The HR manager wants two insights:
--1. See the total number of projects completed across the entire company.
--2. Create a simple table that displays each employee’s ID, number of 
--projects completed, and salary, using clearer column names

SELECT EmployeeID AS ID_Employee,
ProjectsCompleted AS CompletedProjects,
Salary AS TotalIncome
FROM EmployeePerformance

SELECT
SUM(ProjectsCompleted) AS TotalProjectCompleted
FROM EmployeePerformance


SELECT
AVG(Salary) AS Average_Salary,
MAX(Salary) AS Highest_Salary,
MIN(Salary) AS Lowest_Salary
FROM EmployeePerformance

--The average satisfaction rate for employees with fewer than 10 projects.
--The average satisfaction rate for employees with 10 or more projects.

SELECT AVG(SatisfactionRatePercent) AS above10
FROM EmployeePerformance
WHERE ProjectsCompleted >=10

SELECT AVG(SatisfactionRatePercent) AS below10
FROM EmployeePerformance
WHERE ProjectsCompleted < 10

--The HR director wants to understand if higher salaries come with higher performance.
--List employees who earn more than 120000, showing their EmployeeID, Salary, and Productivity Percent.
--Sort the list so the highest salary appears first
SELECT EmployeeID,Salary,ProductivityPercent
FROM EmployeePerformance
WHERE Salary > 120000
ORDER BY Salary DESC

--The HR manager wants to understand how employee feedback relates to performance.
--Calculate the total number of projects completed and the average Feedback Score for all employees whose average Feedback Score is above 4.5

SELECT SUM(ProjectsCompleted) AS Totalproject,
       AVG(FeedbackScore) AS Avgfeedbackscore
FROM EmployeePerformance
HAVING AVG(FeedbackScore) > 4.5;

--Find the top 3 most productive employees (based on Productivity Percent) and display
--their EmployeeID, Salary, and Feedback Score, sorted in descending order
SELECT TOP 3 ProductivityPercent,
EmployeeID, Salary, FeedbackScore
FROM EmployeePerformance
ORDER BY  EmployeeID, Salary, FeedbackScore DESC;

--CLASS 2
--Department Productivity Summary NexaTech wants to understand team output. For eachdepartment, show:
--•Department name•Total number of employees•Average productivity percent•Average feedback score
--Sort the results by the department with the highest productivity

SELECT *
FROM UpdatedEmployeeList
SELECT *
FROM EmployeePerformance
SELECT*
FROM [Department (1)]

SELECT D.Department AS Deptname,
COUNT(EP.EmployeeID) AS Total_employee ,
AVG(EP.ProductivityPercent) AS Avgproductivity,
ROUND(AVG(EP.FeedbackScore),2) AS Avgfeedback
FROM EmployeePerformance AS EP
INNER JOIN UpdatedEmployeeList AS UP
ON EP.EmployeeID = UP.EmployeeID
INNER JOIN [Department (1)] AS D
ON UP.DepartmentID = D.DepartmentID
GROUP BY D.Department
ORDER BY Avgproductivity DESC

--Rewarding High Performers
--Find departments where the average satisfaction rate is above 50%,
--and display the department name along with that average.
SELECT D.Department AS Deptname,
AVG(EP.SatisfactionRatePercent) AS Avgsatisfaction
FROM EmployeePerformance AS EP
INNER JOIN UpdatedEmployeeList AS UP
ON EP.EmployeeID = UP.EmployeeID
INNER JOIN [Department (1)] AS D
ON UP.DepartmentID = D.DepartmentID
GROUP BY Department
HAVING AVG(EP.SatisfactionRatePercent) > 50

--Salary vs. Project Performance
--List employees who earn above the average company salary and have completed more than 20 Projects
SELECT EmployeeID,Salary,ProjectsCompleted
FROM EmployeePerformance
WHERE Salary > (SELECT AVG(Salary) FROM EmployeePerformance)
AND ProjectsCompleted >20 

-- Company-Wide Data Consistency Check
--Create a complete table that displays:EmployeeID, Employee Name, DepartmentID,FeedbackScore
--Ensure the query shows all records from both tables, even if some employees don’t have
--performance data or some performance records don’t match any employee.
SELECT UP.EmployeeID AS Employee_ID,
UP.Name AS Employeename,
UP.DepartmentID AS DeptID,
EP.FeedbackScore AS Feedbackscore
FROM UpdatedEmployeeList AS UP
FULL JOIN EmployeePerformance AS EP
ON EP.EmployeeID=UP.EmployeeID

--Underperforming Departments
--The HR director suspects some departments are lagging.
--Show only departments whose average productivity is below 60%.

SELECT UP.DepartmentID AS Dept_id,
AVG(EP.ProductivityPercent) AS Productivtypercent,
D.Department AS Deptname
FROM UpdatedEmployeeList AS UP
INNER JOIN EmployeePerformance AS EP
ON UP.EmployeeID=EP.EmployeeID
INNER JOIN [Department (1)] AS D
ON D.DepartmentID = UP.DepartmentID
GROUP BY D.Department,UP.DepartmentID
HAVING AVG(Productivitypercent) < 60



--Most Consistent Departments
--Among all departments, identify those with more than 5 employees whose average feedback score is above 4.0
SELECT D.DepartmentID,
D.Department,
AVG(EP.FeedbackScore) AS Avgfeedback,
COUNT(UP.EmployeeID) AS Num_employees
FROM UpdatedEmployeeList AS UP
INNER JOIN [Department (1)] AS D
ON UP.DepartmentID=D.DepartmentID
INNER JOIN EmployeePerformance AS EP
ON UP.EmployeeID=EP.EmployeeID
GROUP BY D.DepartmentID,D.Department
HAVING COUNT(UP.EmployeeID) > 5
AND AVG(FeedbackScore) > 2.0
ORDER BY Avgfeedback DESC;


--Employee Recognition
--The HR team wants to identify employees whose productivity is at least twice the company’s average
SELECT UP.EmployeeID,
UP.Name AS EmployeeName,
AVG( EP.ProductivityPercent) AS Avg_productivity
FROM EmployeePerformance AS EP
INNER JOIN UpdatedEmployeeList AS UP
ON EP.EmployeeID = UP.EmployeeID
GROUP BY UP.EmployeeID,UP.Name
HAVING AVG(EP.ProductivityPercent) >= 2 *(SELECT AVG(ProductivityPercent) FROM EmployeePerformance)
ORDER BY Avg_productivity DESC

SELECT EmployeeID,
AVG(ProductivityPercent) AS Avg_productivity
FROM EmployeePerformance 
GROUP BY EmployeeID
HAVING AVG(ProductivityPercent) >= 2 *(SELECT AVG(ProductivityPercent) FROM EmployeePerformance)
ORDER BY Avg_productivity DESC


--New Hire Performance Check
--Create a report that identifies employees who have no recorded performance data, that is, employees who appear in
--the UpdatedEmployeeList table but do not exist in the EmployeePerformance table.
--The report should display:
--Employee ID, Employee Name, Department ID, Feedback Score, Projects Completed
--This report will help HR track which newly added employees are yet to receive their first performance evaluation.

SELECT UP.EmployeeID,
UP.Name AS EmployeeName,
UP.DepartmentID AS Dept_ID,
EP.FeedbackScore AS Feedback_score,
EP.ProjectsCompleted AS Total_projects
FROM UpdatedEmployeeList AS UP
FULL JOIN EmployeePerformance AS EP
ON EP.EmployeeID=UP.EmployeeID
WHERE EP.FeedbackScore IS NULL
AND EP.ProjectsCompleted IS NULL

--qUESTION 8:
SELECT 
    UP.EmployeeID,
    UP.Name AS EmployeeName,
    UP.DepartmentID,
    EP.FeedbackScore,
    EP.ProjectsCompleted
FROM 
    UpdatedEmployeeList AS UP
LEFT JOIN 
    EmployeePerformance EP
ON 
    UP.EmployeeID = EP.EmployeeID
WHERE 
    EP.EmployeeID IS NULL;

    SELECT UP.EmployeeID,
UP.Name AS EmployeeName,
UP.DepartmentID AS Dept_ID,
EP.FeedbackScore AS Feedback_score,
EP.ProjectsCompleted AS Total_projects
FROM UpdatedEmployeeList AS UP
LEFT JOIN EmployeePerformance AS EP
ON UP.EmployeeID=EP.EmployeeID
WHERE EP.EmployeeID IS NULL




--Practice Questions

--CLASS 3 
--NAME STANDARDIZATION
SELECT UPPER(Name) AS Employee_name
FROM UpdatedEmployeeList;

SELECT LOWER(Name) AS Employee_name
FROM UpdatedEmployeeList;

--2
SELECT UP.Name,
D.Department,
COALESCE(EP.FeedbackScore,0) AS FeedbackScore,
COALESCE(EP.ProjectsCompleted,0) AS ProjectsCompleted
FROM UpdatedEmployeeList AS UP
LEFT JOIN EmployeePerformance AS EP
ON EP.EmployeeID=UP.EmployeeID
LEFT JOIN [Department (1)] AS D
ON D.DepartmentID=UP.DepartmentID;
SELECT UP.Name,
D.Department,
ISNULL(EP.FeedbackScore,0) AS FeedbackScore,
ISNULL(EP.ProjectsCompleted,0) AS ProjectsCompleted
FROM UpdatedEmployeeList AS UP
LEFT JOIN EmployeePerformance AS EP
ON EP.EmployeeID=UP.EmployeeID
LEFT JOIN [Department (1)] AS D
ON D.DepartmentID=UP.DepartmentID;

--3
SELECT
UP.Name,
EP.JoiningDate, 
DATEDIFF(YEAR,EP.JoiningDate,GETDATE()) AS Years_of_Service
FROM UpdatedEmployeeList AS UP
INNER JOIN EmployeePerformance AS EP
ON UP.EmployeeID=EP.EmployeeID

SELECT
EmployeeID,
JoiningDate,
DATEDIFF(YEAR,JoiningDate,GETDATE()) AS Years_of_Service
FROM EmployeePerformance

--4
SELECT
UP.Name,
UP.DepartmentID,
EP.JoiningDate
FROM UpdatedEmployeeList AS UP
INNER JOIN EmployeePerformance AS EP
ON UP.EmployeeID=EP.EmployeeID
WHERE MONTH(EP.JoiningDate)= MONTH(GETDATE())

--5
SELECT EmployeeID,ProductivityPercent,
CASE 
WHEN ProductivityPercent > 80 THEN 'Top Performer'
WHEN ProductivityPercent < 60 THEN 'Needs Improvement'
WHEN ProductivityPercent BETWEEN 60 AND 80 THEN 'Average Performer'
END Performance_level
FROM EmployeePerformance


--6
SELECT EmployeeID,SatisfactionRatePercent,ProductivityPercent,
CASE
WHEN SatisfactionRatePercent > 80 AND ProductivityPercent > 80 THEN 'Highly Engaged'
WHEN SatisfactionRatePercent < 50 AND ProductivityPercent < 50 THEN 'At Risk'
ELSE 'Stable'
END Employee_Engagement
FROM EmployeePerformance

--7
SELECT EP.EmployeeID,UP.DepartmentID,EP.ProductivityPercent,EP.SatisfactionRatePercent,
CASE
WHEN ProductivityPercent > 75 AND SatisfactionRatePercent > 60 THEN 'Eligible for Bonus'
ELSE 'Not Eligible'
END Bonus_Status
FROM EmployeePerformance AS EP
INNER JOIN UpdatedEmployeeList AS UP
ON EP.EmployeeID=UP.EmployeeID

--Practice question

SELECT UP.EmployeeID,
UPPER(UP.Name) AS Employee_name,
D.Department,
EP.JoiningDate,
DATEDIFF(YEAR,JoiningDate,GETDATE()) AS Years_in_Company,
CASE
WHEN DATEDIFF(YEAR,JoiningDate,GETDATE()) > 5 THEN 'Senior Staff'
WHEN DATEDIFF(YEAR,JoiningDate,GETDATE()) BETWEEN 2 AND 5 THEN 'Mid Level'
WHEN DATEDIFF(YEAR,JoiningDate,GETDATE()) < 2 THEN 'New Staff'
END Employee_Tenure
FROM UpdatedEmployeeList AS UP
LEFT JOIN [Department (1)] AS D
ON UP.DepartmentID = D.DepartmentID
 JOIN EmployeePerformance AS EP
ON UP.EmployeeID=EP.EmployeeID

SELECT UP.Name,
D.Department,
EP.JoiningDate,
DATEDIFF(MONTH,JoiningDate,GETDATE()) AS Employee_Tenure
FROM UpdatedEmployeeList AS UP
LEFT JOIN [Department (1)] AS D
ON UP.DepartmentID = D.DepartmentID
LEFT JOIN EmployeePerformance AS EP
ON UP.EmployeeID=EP.EmployeeID
WHERE DATEDIFF(YEAR,JoiningDate,GETDATE()) <= 2






SELECT *
FROM UpdatedEmployeeList
SELECT *
FROM EmployeePerformance