CREATE TABLE teachers (
    id INT PRIMARY KEY,
    name VARCHAR(255),
    surname VARCHAR(255),
    email VARCHAR(255)
);

CREATE TABLE subjects (
    id INT PRIMARY KEY,
    name VARCHAR(255),
    description TEXT
);

CREATE TABLE classes (
    id INT PRIMARY KEY,
    name VARCHAR(255),
    description TEXT
);

CREATE TABLE schedules (
    id INT PRIMARY KEY,
    teacher_id INT,
    subject_id INT,
    class_id INT,
    start_time TIME,
    end_time TIME,
    day VARCHAR(10),
    FOREIGN KEY (teacher_id) REFERENCES teachers(id),
    FOREIGN KEY (subject_id) REFERENCES subjects(id),
    FOREIGN KEY (class_id) REFERENCES classes(id)
);

INSERT INTO teachers (id, name, surname, email) VALUES (1, 'John', 'Doe', 'john.doe@example.com');
INSERT INTO teachers (id, name, surname, email) VALUES (2, 'Jane', 'Doe', 'jane.doe@example.com');
INSERT INTO teachers (id, name, surname, email) VALUES (3, 'Bob', 'Smith', 'bob.smith@example.com');

INSERT INTO subjects (id, name, description) VALUES (1, 'Math', 'Mathematics');
INSERT INTO subjects (id, name, description) VALUES (2, 'Science', 'Natural sciences');
INSERT INTO subjects (id, name, description) VALUES (3, 'History', 'History of the world');

INSERT INTO classes (id, name, description) VALUES (1, 'Class 1', 'First class');
INSERT INTO classes (id, name, description) VALUES (2, 'Class 2', 'Second class');
INSERT INTO classes (id, name, description) VALUES (3, 'Class 3', 'Third class');

INSERT INTO schedules (id, teacher_id, subject_id, class_id, start_time, end_time, day) VALUES (1, 1, 1, 1, '09:00:00', '10:00:00', 'Monday');
INSERT INTO schedules (id, teacher_id, subject_id, class_id, start_time, end_time, day) VALUES (2, 2, 2, 2, '10:00:00', '11:00:00', 'Tuesday');
INSERT INTO schedules (id, teacher_id, subject_id, class_id, start_time, end_time, day) VALUES (3, 3, 3, 3, '11:00:00', '12:00:00', 'Wednesday');

SELECT * FROM schedules WHERE day = 'Monday';
SELECT * FROM teachers WHERE name = 'John';
SELECT * FROM subjects WHERE name = 'Math';
SELECT * FROM classes WHERE name = 'Class 1';

SELECT t.name, t.surname, s.name AS subject_name, c.name AS class_name 
FROM teachers t 
JOIN schedules sc ON t.id = sc.teacher_id 
JOIN subjects s ON sc.subject_id = s.id 
JOIN classes c ON sc.class_id = c.id;

SELECT s.name AS subject_name, COUNT(sc.id) AS schedule_count 
FROM subjects s 
JOIN schedules sc ON s.id = sc.subject_id 
GROUP BY s.name 
ORDER BY schedule_count DESC;

SELECT c.name AS class_name, COUNT(sc.id) AS schedule_count 
FROM classes c 
JOIN schedules sc ON c.id = sc.class_id 
GROUP BY c.name 
ORDER BY schedule_count DESC;

SELECT t.name, t.surname, COUNT(sc.id) AS schedule_count 
FROM teachers t 
JOIN schedules sc ON t.id = sc.teacher_id 
GROUP BY t.name, t.surname 
ORDER BY schedule_count DESC;