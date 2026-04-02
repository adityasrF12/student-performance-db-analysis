-- Students performance based on Attendance

WITH avg_scores AS (
    SELECT
        schoolacademicdetails.attendance,
        ROUND((subjectscores.english + subjectscores.math + subjectscores.science +
               subjectscores.social_science + subjectscores.art_culture) / 5.0, 2) as avg_score
    FROM Students
             JOIN schoolacademicdetails ON Students.id = schoolacademicdetails.student_id
             JOIN subjectscores ON Students.id = subjectscores.student_id
)
SELECT
    CASE
        WHEN attendance >= 90 THEN '90-100%'
        WHEN attendance >= 75 THEN '75-89%'
        WHEN attendance >= 50 THEN '50-74%'
        ELSE '50% Below'
        END AS attendance_category,
    CASE
        WHEN avg_score >= 90 THEN '90-100'
        WHEN avg_score >= 75 THEN '75-89'
        WHEN avg_score >= 50 THEN '50-74'
        ELSE '50 Below'
        END AS score_category,
    COUNT(*) AS student_count
FROM avg_scores
GROUP BY
    CASE
        WHEN attendance >= 90 THEN '90-100%'
        WHEN attendance >= 75 THEN '75-89%'
        WHEN attendance >= 50 THEN '50-74%'
        ELSE '50% Below'
        END,
    CASE
        WHEN avg_score >= 90 THEN '90-100'
        WHEN avg_score >= 75 THEN '75-89'
        WHEN avg_score >= 50 THEN '50-74'
        ELSE '50 Below'
        END
ORDER BY
    attendance_category DESC,
    score_category DESC;

-- Students performance based on Internet Access

SELECT
    schoolacademicdetails.internet_access AS internet_access,
    CASE
        WHEN ROUND((subjectscores.english + subjectscores.math + subjectscores.science +
                    subjectscores.social_science + subjectscores.art_culture) / 5.0, 2) >= 90 THEN '90-100'
        WHEN ROUND((subjectscores.english + subjectscores.math + subjectscores.science +
                    subjectscores.social_science + subjectscores.art_culture) / 5.0, 2) >= 75 THEN '75-89'
        WHEN ROUND((subjectscores.english + subjectscores.math + subjectscores.science +
                    subjectscores.social_science + subjectscores.art_culture) / 5.0, 2) >= 50 THEN '50-74'
        ELSE '50 Below'
        END AS score_category,
    COUNT(*) AS student_count
FROM
    Students
        JOIN
    schoolacademicdetails
    ON
        students.id = schoolacademicdetails.student_id
        JOIN
    subjectscores
    ON
        students.id = subjectscores.student_id
GROUP BY
    schoolacademicdetails.internet_access,
    CASE
        WHEN ROUND((subjectscores.english + subjectscores.math + subjectscores.science +
                    subjectscores.social_science + subjectscores.art_culture) / 5.0, 2) >= 90 THEN '90-100'
        WHEN ROUND((subjectscores.english + subjectscores.math + subjectscores.science +
                    subjectscores.social_science + subjectscores.art_culture) / 5.0, 2) >= 75 THEN '75-89'
        WHEN ROUND((subjectscores.english + subjectscores.math + subjectscores.science +
                    subjectscores.social_science + subjectscores.art_culture) / 5.0, 2) >= 50 THEN '50-74'
        ELSE '50 Below'
        END
ORDER BY
    schoolacademicdetails.internet_access DESC, score_category DESC;

-- Students performance based on Parental Involvement

WITH avg_scores AS (
    SELECT
        parentaldetails.parental_involvement,
        ROUND((subjectscores.english + subjectscores.math + subjectscores.science +
               subjectscores.social_science + subjectscores.art_culture) / 5.0, 2) as avg_score
    FROM students
             JOIN parentaldetails ON students.id = parentaldetails.student_id
             JOIN subjectscores ON students.id = subjectscores.student_id
)
SELECT
    parental_involvement,
    CASE
        WHEN avg_score >= 90 THEN '90-100'
        WHEN avg_score >= 75 THEN '75-89'
        WHEN avg_score >= 50 THEN '50-74'
        ELSE '50 Below'
        END AS score_category,
    COUNT(*) AS student_count
FROM avg_scores
GROUP BY
    parental_involvement,
    CASE
        WHEN avg_score >= 90 THEN '90-100'
        WHEN avg_score >= 75 THEN '75-89'
        WHEN avg_score >= 50 THEN '50-74'
        ELSE '50 Below'
        END
ORDER BY
    parental_involvement DESC,
    score_category DESC;

-- Students performance based on Study time

WITH studentscores AS (
    SELECT
        students.id AS student_id,
        students.full_name AS student_name,
        schoolacademicdetails.studytime AS study_time_hours,
        ROUND((subjectscores.english + subjectscores.math + subjectscores.science +
               subjectscores.social_science + subjectscores.art_culture) / 5.0, 2) AS average_score,
        CASE
            WHEN ROUND((subjectscores.english + subjectscores.math + subjectscores.science +
                        subjectscores.social_science + subjectscores.art_culture) / 5.0, 2) >= 90 THEN '90-100'
            WHEN ROUND((subjectscores.english + subjectscores.math + subjectscores.science +
                        subjectscores.social_science + subjectscores.art_culture) / 5.0, 2) >= 75 THEN '75-89'
            WHEN ROUND((subjectscores.english + subjectscores.math + subjectscores.science +
                        subjectscores.social_science + subjectscores.art_culture) / 5.0, 2) >= 50 THEN '50-74'
            ELSE 'Below 50'
            END AS score_category,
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


-- Students performance based on Extra curricular activities

SELECT
    schoolacademicdetails.extra_curricular_activities AS participates_in_extracurricular,
    CASE
        WHEN ROUND((subjectscores.english + subjectscores.math + subjectscores.science +
                    subjectscores.social_science + subjectscores.art_culture) / 5.0, 2) >= 90 THEN '90-100'
        WHEN ROUND((subjectscores.english + subjectscores.math + subjectscores.science +
                    subjectscores.social_science + subjectscores.art_culture) / 5.0, 2) >= 75 THEN '75-89'
        WHEN ROUND((subjectscores.english + subjectscores.math + subjectscores.science +
                    subjectscores.social_science + subjectscores.art_culture) / 5.0, 2) >= 50 THEN '50-74'
        ELSE '50 Below '
        END AS score_category,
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
    CASE
        WHEN ROUND((subjectscores.english + subjectscores.math + subjectscores.science +
                    subjectscores.social_science + subjectscores.art_culture) / 5.0, 2) >= 90 THEN '90-100'
        WHEN ROUND((subjectscores.english + subjectscores.math + subjectscores.science +
                    subjectscores.social_science + subjectscores.art_culture) / 5.0, 2) >= 75 THEN '75-89'
        WHEN ROUND((subjectscores.english + subjectscores.math + subjectscores.science +
                    subjectscores.social_science + subjectscores.art_culture) / 5.0, 2) >= 50 THEN '50-74'
        ELSE '50 Below '
        END
ORDER BY
    schoolacademicdetails.extra_curricular_activities DESC, score_category DESC;



