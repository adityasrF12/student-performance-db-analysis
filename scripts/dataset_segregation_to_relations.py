import pandas as pd
import os
# Load the main CSV file
file_path = "data/cleaned_bd_students.csv"  # Replace with your local file path
data = pd.read_csv(file_path)
folder_name = "Relations Data"
if not os.path.exists(folder_name):
    os.makedirs(folder_name)
# Define relational tables
students = data[["id", "full_name", "age", "gender", "location", "family_size" ]]
parental_details = data[["id", "mother_education", "father_education", "mother_job", "father_job", 
                       "parental_involvement"]]
school_academic_details = data[["id", "internet_access", "studytime", "tutoring", "school_type", 
                            "attendance", "extra_curricular_activities"]]
subject_scores = data[["id", "english", "math", "science", "social_science", "art_culture"]]
# Save each table to a CSV file
students.to_csv("Relations Data/students.csv", index=False)
parental_details.to_csv("Relations Data/parental_details.csv", index=False)
school_academic_details.to_csv("Relations Data/school_academic_details.csv", index=False)
subject_scores.to_csv("Relations Data/subject_scores.csv", index=False)
