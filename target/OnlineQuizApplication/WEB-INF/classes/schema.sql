-- =============================================================
-- Online Quiz Application - MySQL 8.x Database Schema
-- Run this script once to set up the database.
-- =============================================================

CREATE DATABASE IF NOT EXISTS quiz_db
    CHARACTER SET utf8mb4
    COLLATE utf8mb4_unicode_ci;

USE quiz_db;

-- -------------------------------------------------------------
-- Table: students
-- -------------------------------------------------------------
CREATE TABLE IF NOT EXISTS students (
    id            INT          NOT NULL AUTO_INCREMENT,
    full_name     VARCHAR(100) NOT NULL,
    email         VARCHAR(150) NOT NULL UNIQUE,
    username      VARCHAR(50)  NOT NULL UNIQUE,
    password_hash VARCHAR(255) NOT NULL,
    created_at    TIMESTAMP    NOT NULL DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- -------------------------------------------------------------
-- Table: admins
-- -------------------------------------------------------------
CREATE TABLE IF NOT EXISTS admins (
    id            INT          NOT NULL AUTO_INCREMENT,
    username      VARCHAR(50)  NOT NULL UNIQUE,
    password_hash VARCHAR(255) NOT NULL,
    PRIMARY KEY (id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- -------------------------------------------------------------
-- Table: quizzes
-- -------------------------------------------------------------
CREATE TABLE IF NOT EXISTS quizzes (
    id                  INT          NOT NULL AUTO_INCREMENT,
    title               VARCHAR(200) NOT NULL,
    description         TEXT,
    time_limit_minutes  INT          NOT NULL DEFAULT 10,
    created_at          TIMESTAMP    NOT NULL DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- -------------------------------------------------------------
-- Table: questions
-- -------------------------------------------------------------
CREATE TABLE IF NOT EXISTS questions (
    id              INT          NOT NULL AUTO_INCREMENT,
    quiz_id         INT          NOT NULL,
    question_text   TEXT         NOT NULL,
    option_a        VARCHAR(500) NOT NULL,
    option_b        VARCHAR(500) NOT NULL,
    option_c        VARCHAR(500) NOT NULL,
    option_d        VARCHAR(500) NOT NULL,
    correct_option  CHAR(1)      NOT NULL COMMENT 'A, B, C, or D',
    question_order  INT          NOT NULL DEFAULT 1,
    PRIMARY KEY (id),
    CONSTRAINT fk_question_quiz FOREIGN KEY (quiz_id)
        REFERENCES quizzes(id) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- -------------------------------------------------------------
-- Table: quiz_attempts
-- -------------------------------------------------------------
CREATE TABLE IF NOT EXISTS quiz_attempts (
    id               INT            NOT NULL AUTO_INCREMENT,
    student_id       INT            NOT NULL,
    quiz_id          INT            NOT NULL,
    score            INT            NOT NULL DEFAULT 0,
    total_questions  INT            NOT NULL DEFAULT 0,
    percentage       DECIMAL(5,2)   NOT NULL DEFAULT 0.00,
    attempted_at     TIMESTAMP      NOT NULL DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (id),
    CONSTRAINT fk_attempt_student FOREIGN KEY (student_id)
        REFERENCES students(id) ON DELETE CASCADE ON UPDATE CASCADE,
    CONSTRAINT fk_attempt_quiz    FOREIGN KEY (quiz_id)
        REFERENCES quizzes(id)   ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- -------------------------------------------------------------
-- Table: attempt_details
-- -------------------------------------------------------------
CREATE TABLE IF NOT EXISTS attempt_details (
    id               INT     NOT NULL AUTO_INCREMENT,
    attempt_id       INT     NOT NULL,
    question_id      INT     NOT NULL,
    selected_option  CHAR(1) COMMENT 'NULL or empty = not answered',
    correct_option   CHAR(1) NOT NULL,
    is_correct       TINYINT(1) NOT NULL DEFAULT 0,
    PRIMARY KEY (id),
    CONSTRAINT fk_detail_attempt  FOREIGN KEY (attempt_id)
        REFERENCES quiz_attempts(id) ON DELETE CASCADE ON UPDATE CASCADE,
    CONSTRAINT fk_detail_question FOREIGN KEY (question_id)
        REFERENCES questions(id)     ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- =============================================================
-- SEED DATA
-- =============================================================

-- Admin user: username=admin, password=admin123
-- Hash generated with BCrypt work factor 10
-- $2a$10$N9qo8uLOickgx2ZMRZoMyeIjZAgcfl7p92ldGxad68LJZdL17lhWy = "admin123"
INSERT IGNORE INTO admins (username, password_hash) VALUES
('admin', '$2a$10$N9qo8uLOickgx2ZMRZoMyeIjZAgcfl7p92ldGxad68LJZdL17lhWy');

-- -------------------------------------------------------------
-- Quiz 1: Java Fundamentals
-- -------------------------------------------------------------
INSERT INTO quizzes (title, description, time_limit_minutes) VALUES
('Java Fundamentals', 'Test your knowledge of core Java concepts including OOP, data types, and control flow.', 15);

SET @q1 = LAST_INSERT_ID();

INSERT INTO questions (quiz_id, question_text, option_a, option_b, option_c, option_d, correct_option, question_order) VALUES
(@q1, 'Which keyword is used to define a constant in Java?',
 'constant', 'static', 'final', 'immutable', 'C', 1),

(@q1, 'What is the default value of an int instance variable in Java?',
 '-1', '0', 'null', '1', 'B', 2),

(@q1, 'Which of the following is NOT a primitive data type in Java?',
 'int', 'boolean', 'String', 'char', 'C', 3),

(@q1, 'What does JVM stand for?',
 'Java Virtual Memory', 'Java Verified Machine', 'Java Virtual Machine', 'Java Value Method', 'C', 4),

(@q1, 'Which access modifier makes a member accessible only within the same class?',
 'public', 'protected', 'default', 'private', 'D', 5),

(@q1, 'What is the correct way to declare a Java array of 5 integers?',
 'int arr = new int[5]', 'int[] arr = new int[5]', 'int arr[5]', 'array<int> arr = new array(5)', 'B', 6),

(@q1, 'Which Java class is the parent of all classes?',
 'Class', 'Base', 'Object', 'Super', 'C', 7),

(@q1, 'What is method overloading in Java?',
 'Having two methods with the same name in different classes',
 'Having two methods with the same name and same parameter list',
 'Having two methods with the same name but different parameter lists',
 'Overriding a parent method in a child class', 'C', 8),

(@q1, 'Which collection class allows duplicate elements and maintains insertion order?',
 'HashSet', 'TreeSet', 'ArrayList', 'HashMap', 'C', 9),

(@q1, 'What is the output of: System.out.println(10 / 3); in Java?',
 '3.33', '3', '3.0', 'Compilation error', 'B', 10);

-- -------------------------------------------------------------
-- Quiz 2: Java OOP Concepts
-- -------------------------------------------------------------
INSERT INTO quizzes (title, description, time_limit_minutes) VALUES
('Java OOP Concepts', 'Deep dive into Object-Oriented Programming: encapsulation, inheritance, polymorphism, and abstraction.', 12);

SET @q2 = LAST_INSERT_ID();

INSERT INTO questions (quiz_id, question_text, option_a, option_b, option_c, option_d, correct_option, question_order) VALUES
(@q2, 'Which OOP principle hides the internal implementation details of a class?',
 'Inheritance', 'Polymorphism', 'Encapsulation', 'Abstraction', 'C', 1),

(@q2, 'An abstract class in Java:',
 'Cannot have any methods',
 'Can be instantiated directly',
 'Can have both abstract and non-abstract methods',
 'Must have all methods abstract', 'C', 2),

(@q2, 'Which keyword is used to inherit a class in Java?',
 'implements', 'extends', 'inherits', 'super', 'B', 3),

(@q2, 'What is an interface in Java?',
 'A class with only private methods',
 'A blueprint with abstract methods and constants (prior to Java 8)',
 'A type of constructor',
 'A concrete class', 'B', 4),

(@q2, 'Method overriding occurs when:',
 'A subclass has a method with the same name but different parameters',
 'Two methods in the same class have the same name',
 'A subclass provides a specific implementation of a method defined in its superclass',
 'A method is marked static', 'C', 5),

(@q2, 'Which of the following correctly describes polymorphism?',
 'A class having multiple constructors',
 'An object taking many forms',
 'A class implementing multiple interfaces',
 'Calling methods on parent class', 'B', 6),

(@q2, 'The "super" keyword in Java is used to:',
 'Create a new object',
 'Call the parent class constructor or method',
 'Define an abstract method',
 'Create a singleton', 'B', 7),

(@q2, 'Which Java keyword prevents a class from being subclassed?',
 'static', 'abstract', 'sealed', 'final', 'D', 8);

-- -------------------------------------------------------------
-- Quiz 3: Java Collections & Generics
-- -------------------------------------------------------------
INSERT INTO quizzes (title, description, time_limit_minutes) VALUES
('Java Collections & Generics', 'Test your understanding of Java Collections Framework and Generics.', 10);

SET @q3 = LAST_INSERT_ID();

INSERT INTO questions (quiz_id, question_text, option_a, option_b, option_c, option_d, correct_option, question_order) VALUES
(@q3, 'Which interface does HashMap implement?',
 'List', 'Set', 'Map', 'Queue', 'C', 1),

(@q3, 'What is the time complexity for get() in a HashMap (average case)?',
 'O(n)', 'O(log n)', 'O(1)', 'O(n log n)', 'C', 2),

(@q3, 'Which collection does NOT allow null values as keys?',
 'HashMap', 'LinkedHashMap', 'TreeMap', 'Hashtable', 'D', 3),

(@q3, 'What does the diamond operator <> in Java Generics do?',
 'Performs type casting',
 'Enables type inference for generic types',
 'Restricts generics to Number types only',
 'Creates an anonymous class', 'B', 4),

(@q3, 'Which data structure is backed by a resizable array in Java?',
 'LinkedList', 'ArrayList', 'TreeMap', 'PriorityQueue', 'B', 5),

(@q3, 'The Iterator pattern in Java is used to:',
 'Sort a collection',
 'Traverse a collection without exposing its implementation',
 'Filter elements',
 'Map elements to new values', 'B', 6),

(@q3, 'Which statement about TreeSet is correct?',
 'It allows duplicate elements',
 'It maintains insertion order',
 'It sorts elements in natural order',
 'It is backed by a HashMap', 'C', 7);

-- =============================================================
-- END OF SCHEMA
-- =============================================================
