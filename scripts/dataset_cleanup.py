def normalize_case(value):
    if value is None:
        return ""
    return value.strip().lower()
def validate_gender(gender):
    if gender is None:
        return "Unknown"
    
    normalized = gender.strip().lower()
    if normalized in ["male", "female"]:
        return normalized.capitalize()
    return "Unknown"
def validate_percentage(value):
    try:
        score = int(value.strip())
        if score < 0 or score > 100:
            return "0"
        return str(score)
    except (ValueError, AttributeError):
        return "0"
def clean_data(input_file, output_file):
    try:
        cleaned_data = []
        
        with open(input_file, 'r') as reader:
            is_header = True
            
            for line in reader:
                row = line.strip().split(',')
                
                if is_header:
                    cleaned_data.append(row)
                    is_header = False
                else:
                    # Clean specific columns
                    row[4] = normalize_case(row[4]) if row[4] and row[4].strip() else "Unknown"
                    row[3] = validate_gender(row[3])
                    row[16] = validate_percentage(row[16])
                    
                    # Clean percentage columns from index 18 to 22
                    for j in range(18, 23):
                        row[j] = validate_percentage(row[j])
                    
                    cleaned_data.append(row)
        
        # Write cleaned data to output file
        with open(output_file, 'w') as writer:
            for row_data in cleaned_data:
                writer.write(','.join(row_data) + '\n')
        
        print(f"Cleaned data written to {output_file}")
        
    except Exception as e:
        print(f"An error occurred: {str(e)}")
if __name__ == "__main__":
    input_file = "data/data_set.csv"
    output_file = "data/cleaned_bd_students.csv"
    clean_data(input_file, output_file)
