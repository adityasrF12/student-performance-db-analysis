-- Student performance based on Attendance
SELECT
    CASE
        WHEN schoolacademicdetails.attendance >= 90 THEN '90-100%'
        WHEN schoolacademicdetails.attendance >= 75 THEN '75-89%'
        WHEN schoolacademicdetails.attendance >= 50 THEN '50-74%'
        ELSE '50% Below'
        END AS attendance_category,
    subjectscores.score_category,
    COUNT(*) AS student_count
FROM
    Students
        JOIN
    schoolacademicdetails ON Students.id = schoolacademicdetails.student_id
        JOIN
    subjectscores ON Students.id = subjectscores.student_id
GROUP BY
    CASE
        WHEN schoolacademicdetails.attendance >= 90 THEN '90-100%'
        WHEN schoolacademicdetails.attendance >= 75 THEN '75-89%'
        WHEN schoolacademicdetails.attendance >= 50 THEN '50-74%'
        ELSE '50% Below'
        END,
    subjectscores.score_category
ORDER BY
    attendance_category DESC,
    score_category DESC;

-- Student performance based on Internet Access
SELECT
    schoolacademicdetails.internet_access AS internet_access,
    subjectscores.score_category,
    COUNT(*) AS student_count
FROM
    Students
        JOIN
    schoolacademicdetails ON students.id = schoolacademicdetails.student_id
        JOIN
    subjectscores ON students.id = subjectscores.student_id
GROUP BY
    schoolacademicdetails.internet_access,
    subjectscores.score_category
ORDER BY
    schoolacademicdetails.internet_access DESC,
    score_category DESC;

-- Student performance based on Parental Involvement
SELECT
    parentaldetails.parental_involvement AS parental_involvement,
    subjectscores.score_category,
    COUNT(*) AS student_count
FROM
    students
        JOIN
    parentaldetails ON students.id = parentaldetails.student_id
        JOIN
    subjectscores ON students.id = subjectscores.student_id
GROUP BY
    parentaldetails.parental_involvement,
    subjectscores.score_category
ORDER BY
    parentaldetails.parental_involvement DESC,
    score_category DESC;

-- Student performance based on Study time
WITH studentscores AS (
    SELECT
        students.id AS student_id,
        students.full_name AS student_name,
        schoolacademicdetails.studytime AS study_time_hours,
        subjectscores.average_score,
        subjectscores.score_category,
        CASE
            WHEN schoolacademicdetails.studytime >= 8 THEN '8+ Hours'
            WHEN schoolacademicdetails.studytime >= 4 THEN '4-7 Hours'
            WHEN schoolacademicdetails.studytime >= 1 THEN '1-3 Hours'
            ELSE 'Less than 1 Hour'
            END AS study_time_category
    FROM
        students
            JOIN
        schoolacademicdetails ON students.id = schoolacademicdetails.student_id
            JOIN
        subjectscores ON students.id = subjectscores.student_id
)
SELECT
    study_time_category,
    score_category,
    COUNT(*) AS student_count
FROM
    studentscores
GROUP BY
    study_time_category,
    score_category
ORDER BY
    study_time_category DESC,
    score_category DESC;

-- Student performance based on Extra Curricular activities
SELECT
    schoolacademicdetails.extra_curricular_activities AS participates_in_extracurricular,
    subjectscores.score_category,
    COUNT(*) AS student_count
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
GROUP BY
    schoolacademicdetails.extra_curricular_activities,
    subjectscores.score_category
ORDER BY
    schoolacademicdetails.extra_curricular_activities DESC,
    subjectscores.score_category DESC;


