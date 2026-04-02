-- Correlate Low Attendance with Academic Scores
SELECT 
    students.id AS student_id,
    students.full_name AS student_name,
    schoolacademicdetails.attendance AS attendance_percentage,
    ROUND((subjectscores.english + subjectscores.math + subjectscores.science + 
           subjectscores.social_science + subjectscores.art_culture) / 5.0, 2) AS average_score
FROM 
    students
JOIN 
    schoolacademicdetails 
ON 
    students.id = schoolacademicdetails.student_id
JOIN 
    subjectscores 
ON 
    students.id = subjectscores.student_id
WHERE 
    schoolacademicdetails.attendance < 50
ORDER BY 
    schoolacademicdetails.attendance ASC, average_score ASC;
