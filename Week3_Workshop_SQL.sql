
-- =====================================================
-- WEEK 3 WORKSHOP
-- Student Learning Resource Platform
-- =====================================================


-- =====================================================
-- TASK 1: CREATE TABLES
-- =====================================================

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



-- =====================================================
-- TASK 2: INSERT SAMPLE DATA
-- =====================================================

-- Insert categories

INSERT IGNORE INTO Category (CategoryID, Topic)
VALUES
(1, 'Markup'),
(2, 'Styling'),
(3, 'Programming'),
(4, 'Networking');


-- Insert courses

INSERT IGNORE INTO Course
(CourseID, CategoryID, Description, ImageAlt, ImageURL, Length, Level, Title)
VALUES

(1, 1,
'Structure of the page using semantic elements, headings, lists, and media.',
'An elephant walking in the grass',
'https://interactive-examples.mdn.mozilla.net/media/cc0-images/elephant-660-480.jpg',
6, 'Beginner', 'HTML Basics'),

(2, 2,
'Style of the page with responsive grids, spacing, and media queries.',
'An elephant walking in the grass',
'https://interactive-examples.mdn.mozilla.net/media/cc0-images/elephant-660-480.jpg',
5, 'Beginner', 'CSS Layout & Grid'),

(3, 3,
'Action on the page and server-side arrays, loops, and reusable functions.',
'An elephant walking in the grass',
'https://interactive-examples.mdn.mozilla.net/media/cc0-images/elephant-660-480.jpg',
8, 'Intermediate', 'JavaScript & PHP Logic');



-- =====================================================
-- TASK 3: INNER JOIN
-- =====================================================

SELECT
    Course.CourseID,
    Course.Title,
    Course.Level,
    Course.Length,
    Category.Topic

FROM Course

INNER JOIN Category
    ON Course.CategoryID = Category.CategoryID;



-- =====================================================
-- TASK 4: LEFT JOIN
-- =====================================================

SELECT
    Category.CategoryID,
    Category.Topic,
    Course.CourseID,
    Course.Title

FROM Category

LEFT JOIN Course
    ON Category.CategoryID = Course.CategoryID;



-- =====================================================
-- TASK 5: CREATE VIEW
-- =====================================================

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



-- =====================================================
-- TASK 6: DISPLAY VIEW
-- =====================================================

SELECT * FROM course_details;



-- =====================================================
-- TASK 7: AGGREGATION AND GROUP BY
-- =====================================================

SELECT
    Category.Topic,
    COUNT(Course.CourseID) AS TotalCourses

FROM Category

LEFT JOIN Course
    ON Category.CategoryID = Course.CategoryID

GROUP BY
    Category.CategoryID,
    Category.Topic

ORDER BY
    Category.CategoryID;



-- =====================================================
-- TASK 8: COMMON TABLE EXPRESSION (CTE)
-- =====================================================

WITH CourseSummary AS (

    SELECT
        Title,
        Level,
        Length

    FROM Course

)

SELECT
    Title,
    Level,
    Length

FROM CourseSummary

WHERE Length >= 6;


-- =====================================================
-- END OF WEEK 3 WORKSHOP
-- =====================================================
