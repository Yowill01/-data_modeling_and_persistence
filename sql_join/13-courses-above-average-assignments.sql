SELECT courses.title AS course_title
FROM courses
LEFT JOIN assignments ON assignments.course_id = courses.id
GROUP BY courses.id, courses.title
HAVING COUNT(assignments.id) > (
    SELECT COUNT(*) * 1.0 / (SELECT COUNT(*) FROM courses)
    FROM assignments
)
ORDER BY courses.title ASC;
