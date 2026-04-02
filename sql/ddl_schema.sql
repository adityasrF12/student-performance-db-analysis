DROP TABLE IF EXISTS students;
DROP TABLE IF EXISTS parentaldetails;
DROP TABLE IF EXISTS schoolacademicdetails;
DROP TABLE IF EXISTS subjectscores;

CREATE TABLE students (
      id SERIAL PRIMARY KEY,
      full_name VARCHAR(255) NOT NULL,
      age INT CHECK (age >= 0),
      gender VARCHAR(50) CHECK (gender IN ('Male', 'Female')),
      location VARCHAR(255),
      family_size INT CHECK (family_size >= 0)
);

COPY students(id,full_name, age, gender, location, family_size)
    FROM 'C:\Users\adity\Desktop\Relations Data\students.csv'
    DELIMITER ','
    CSV HEADER;

CREATE TABLE parentaldetails (
     parent_id SERIAL PRIMARY KEY,
     student_id INT NOT NULL REFERENCES Students(id) ON DELETE CASCADE,
     mother_education VARCHAR(100),
     father_education VARCHAR(100),
     mother_job VARCHAR(100) CHECK (mother_job IN ('Yes', 'No')),
     father_job VARCHAR(100) CHECK (father_job IN ('Yes', 'No')),
     parental_involvement  VARCHAR(4) CHECK (parental_involvement IN ('Yes', 'No'))
);

COPY parentaldetails(student_id, mother_education, father_education, mother_job, father_job, parental_involvement)
    FROM 'C:\Users\adity\Desktop\Relations Data\parental_details.csv'
    DELIMITER ','
    CSV HEADER;

CREATE TABLE schoolacademicdetails (
   school_id SERIAL PRIMARY KEY,
   student_id INT NOT NULL REFERENCES Students(id) ON DELETE CASCADE,
   school_type VARCHAR(50) CHECK (school_type IN ('Govt', 'Private','Semi_Govt')),
   internet_access BOOLEAN,
   studytime INT CHECK (studytime BETWEEN 0 AND 24),
   tutoring BOOLEAN,
   attendance INT CHECK (attendance BETWEEN 0 AND 100),
   extra_curricular_activities BOOLEAN
);

COPY schoolacademicdetails(student_id,internet_access,studytime,tutoring,school_type,attendance,extra_curricular_activities)
    FROM 'C:\Users\adity\Desktop\Relations Data\school_academic_details.csv'
    DELIMITER ','
    CSV HEADER;

CREATE TABLE subjectscores (
   scores_id SERIAL PRIMARY KEY,
   student_id INT NOT NULL REFERENCES Students(id) ON DELETE CASCADE,
   english INT CHECK (english BETWEEN 0 AND 100),
   math INT CHECK (math BETWEEN 0 AND 100),
   science INT CHECK (science BETWEEN 0 AND 100),
   social_science INT CHECK (social_science BETWEEN 0 AND 100),
   art_culture INT CHECK (art_culture BETWEEN 0 AND 100)
);

COPY subjectscores(student_id, english, math, science, social_science, art_culture)
    FROM 'C:\Users\adity\Desktop\Relations Data\subject_scores.csv'
    DELIMITER ','
    CSV HEADER;