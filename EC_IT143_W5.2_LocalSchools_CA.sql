/* 
File: EC_IT143_W5.2_LocalSchools_CA.sql
Author: Charles Adinyira
Course: EC IT143 - Final Project 5.2
Date: <today>
Purpose: Answers to 4 questions about Local Schools dataset.
Tables assumed:
 - Students(student_id, student_name, grade, school_id)
 - Schools(school_id, school_name, district, enrollment_capacity)
*/

/* ------------------------------------------------------------------
 Question 1
 How many students are enrolled in each school this year?
-------------------------------------------------------------------*/
SELECT 
  s.school_id,
  sc.school_name,
  COUNT(s.student_id) AS total_enrollment
FROM dbo.Students s
JOIN dbo.Schools sc
  ON s.school_id = sc.school_id
GROUP BY s.school_id, sc.school_name
ORDER BY total_enrollment DESC;

/* ------------------------------------------------------------------
 Question 2
 Which schools have exceeded their enrollment capacity?
-------------------------------------------------------------------*/
;WITH enrollment_cte AS (
  SELECT school_id, COUNT(student_id) AS current_enrollment
  FROM dbo.Students
  GROUP BY school_id
)
SELECT
  e.school_id,
  sc.school_name,
  e.current_enrollment,
  sc.enrollment_capacity,
  CASE 
    WHEN sc.enrollment_capacity IS NULL THEN 'Capacity missing'
    WHEN e.current_enrollment > sc.enrollment_capacity THEN 'Exceeded'
    ELSE 'Within capacity'
  END AS capacity_status
FROM enrollment_cte e
JOIN dbo.Schools sc ON e.school_id = sc.school_id
ORDER BY e.current_enrollment DESC;

/* ------------------------------------------------------------------
 Question 3
 What is the average grade per school?
-------------------------------------------------------------------*/
SELECT
  sc.school_id,
  sc.school_name,
  AVG(CAST(s.grade AS FLOAT)) AS avg_grade
FROM dbo.Students s
JOIN dbo.Schools sc ON s.school_id = sc.school_id
GROUP BY sc.school_id, sc.school_name
ORDER BY avg_grade DESC;

/* ------------------------------------------------------------------
 Question 4
 Are there disparities in enrollment between districts?
-------------------------------------------------------------------*/
SELECT
  sc.district,
  COUNT(s.student_id) AS total_enrollment
FROM dbo.Students s
JOIN dbo.Schools sc ON s.school_id = sc.school_id
GROUP BY sc.district
ORDER BY total_enrollment DESC;
