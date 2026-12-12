-- 5CS045 Full Stack Web Development
-- Week 3 Workshop: Student Learning Resource Platform
-- Select your own project database in phpMyAdmin before running this script.
-- This workshop uses SQL only. Do not connect the database to PHP yet.

-- -----------------------------------------------------
-- 1. CREATE TABLES
-- -----------------------------------------------------

CREATE TABLE IF NOT EXISTS Category (
    CategoryID INT AUTO_INCREMENT PRIMARY KEY,
    Topic VARCHAR(100) NOT NULL
) ENGINE=InnoDB;

CREATE TABLE IF NOT EXISTS Course (
    CourseID INT AUTO_INCREMENT PRIMARY KEY,
    CategoryID INT NULL,
    Description TEXT NULL,
    ImageAlt VARCHAR(255) NULL,
    ImageURL VARCHAR(255) NULL,
    Length INT NULL,
    Level VARCHAR(50) NULL,
    Title VARCHAR(150) NOT NULL,
    CONSTRAINT fk_course_category
        FOREIGN KEY (CategoryID)
        REFERENCES Category(CategoryID)
        ON UPDATE CASCADE
        ON DELETE SET NULL
) ENGINE=InnoDB;

-- -----------------------------------------------------
-- 2. INSERT SAMPLE DATA
-- Categories used in the Week 2 project:
-- Markup, Styling, Programming.
-- Networking is included as a category with no courses,
-- so the LEFT JOIN can demonstrate unmatched records.
-- -----------------------------------------------------

INSERT INTO Category (CategoryID, Topic) VALUES
(1, 'Markup'),
(2, 'Styling'),
(3, 'Programming'),
(4, 'Networking');

INSERT INTO Course
(CourseID, CategoryID, Title, Description, Level, Length, ImageURL, ImageAlt)
VALUES
(1, 1, 'HTML Basics',
 'Learn the structure of web pages using HTML elements and semantic markup.',
 'Beginner', 6, NULL, NULL),

(2, 2, 'CSS Layout & Grid',
 'Learn how to style web pages and create responsive layouts using CSS Grid.',
 'Beginner', 5, NULL, NULL),

(3, 3, 'JavaScript & PHP Logic',
 'Learn programming logic and basic interactive features using JavaScript and PHP.',
 'Intermediate', 8, NULL, NULL);

-- -----------------------------------------------------
-- 3. CHECK THE TABLE DATA
-- -----------------------------------------------------

SELECT * FROM Category;

SELECT * FROM Course;

-- -----------------------------------------------------
-- 4. INNER JOIN
-- Shows courses that have a matching category.
-- -----------------------------------------------------

SELECT
    Course.CourseID,
    Course.Title,
    Course.Level,
    Course.Length,
    Category.Topic
FROM Course
INNER JOIN Category
    ON Course.CategoryID = Category.CategoryID;

-- -----------------------------------------------------
-- 5. LEFT JOIN
-- Shows every category, including Networking,
-- even though Networking currently has no course.
-- Its Course columns will appear as NULL.
-- -----------------------------------------------------

SELECT
    Category.CategoryID,
    Category.Topic,
    Course.CourseID,
    Course.Title
FROM Category
LEFT JOIN Course
    ON Category.CategoryID = Course.CategoryID;

-- -----------------------------------------------------
-- 6. CREATE A VIEW
-- A reusable result containing course and category details.
-- -----------------------------------------------------

CREATE OR REPLACE VIEW course_details AS
SELECT
    Course.CourseID,
    Course.Title,
    Course.Description,
    Course.Level,
    Course.Length,
    Category.Topic
FROM Course
INNER JOIN Category
    ON Course.CategoryID = Category.CategoryID;

-- Check that the view works.
SELECT * FROM course_details;

-- -----------------------------------------------------
-- 7. AGGREGATION AND GROUP BY
-- Count the number of courses in each category.
-- LEFT JOIN also displays categories with zero courses.
-- -----------------------------------------------------

SELECT
    Category.Topic,
    COUNT(Course.CourseID) AS TotalCourses
FROM Category
LEFT JOIN Course
    ON Category.CategoryID = Course.CategoryID
GROUP BY Category.CategoryID, Category.Topic
ORDER BY Category.CategoryID;

-- -----------------------------------------------------
-- 8. COMMON TABLE EXPRESSION (CTE)
-- First count courses in each category, then show the result.
-- Requires MySQL 8.0 or later.
-- -----------------------------------------------------

WITH CourseCounts AS (
    SELECT
        Category.CategoryID,
        Category.Topic,
        COUNT(Course.CourseID) AS TotalCourses
    FROM Category
    LEFT JOIN Course
        ON Category.CategoryID = Course.CategoryID
    GROUP BY Category.CategoryID, Category.Topic
)
SELECT
    Topic,
    TotalCourses
FROM CourseCounts
ORDER BY CategoryID;

-- -----------------------------------------------------
-- NORMALISATION NOTES
-- 1NF: Each field stores one value; courses are separate rows.
-- 2NF: Each table has a single-column primary key.
-- 3NF: Category.Topic is stored once in Category, not repeated
--      in every Course row. Course refers to Category by CategoryID.
-- -----------------------------------------------------
