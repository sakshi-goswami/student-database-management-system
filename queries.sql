SELECT * FROM students;

SELECT s.name, s.course, m.subject, m.score
FROM students s
JOIN marks m ON s.student_id = m.student_id;

SELECT s.name, AVG(m.score) AS avg_score
FROM students s
JOIN marks m ON s.student_id = m.student_id
GROUP BY s.name;

SELECT s.name, SUM(m.score) AS total_marks
FROM students s
JOIN marks m ON s.student_id = m.student_id
GROUP BY s.name
ORDER BY total_marks DESC
LIMIT 1;

SELECT s.name, m.subject, m.score
FROM students s
JOIN marks m ON s.student_id = m.student_id
WHERE m.score > 85;

CREATE INDEX idx_student_id ON marks(student_id);