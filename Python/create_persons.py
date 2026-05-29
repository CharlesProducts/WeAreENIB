"""
This script generates Person object declarations for iOS or Kotlin applications
from a CSV file containing person data. It reads from 'id_complet.csv' and outputs
formatted code to 'code.txt' ready to be used in iOS or Kotlin projects.
"""

import csv


def generate_person_code(input_file='id_complet.csv', output_file='code.txt'):
    """
    Reads person data from a CSV file and generates Person object declarations
    for both Kotlin (Android) and Swift (iOS).
    
    Args:
        input_file: Path to the input CSV file
        output_file: Path to the output text file
    """
    column_names = ['qr_code_ id', 'photo_id', 'firstName', 'name', 'department', 
                    'jobName', 'location', 'seniority', 'description']
    
    kotlin_objects = []
    swift_objects = []
    
    with open(input_file, mode='r', newline='', encoding='utf-8') as file:
        csv_reader = csv.DictReader(file)
        for row in csv_reader:
            # Kotlin/Android format
            kotlin_code = (
                f'Person(id= "{row[column_names[0]]}", '
                f'profilePicture = R.drawable.{row[column_names[1]].lower()}, '
                f'poster = R.drawable.{row[column_names[0]].lower()}_p, '
                f'firstName= "{row[column_names[2]]}", '
                f'name = "{row[column_names[3]]}", '
                f'department = "{row[column_names[4]]}", '
                f'jobName = "{row[column_names[5]]}", '
                f'location = "{row[column_names[6]]}", '
                f'seniority = "{row[column_names[7]]}", '
                f'quote = "{row[column_names[8]]}"),\n'
            )
            kotlin_objects.append(kotlin_code)
            
            # Swift/iOS format
            swift_code = (
                f'Person(id: "{row[column_names[0]]}", '
                f'profilePictureName: "{row[column_names[1]]}.png", '
                f'posterName: "{row[column_names[0]]}_p.png", '
                f'firstName: "{row[column_names[2]]}", '
                f'name: "{row[column_names[3]]}", '
                f'department: "{row[column_names[4]]}", '
                f'jobName: "{row[column_names[5]]}", '
                f'location: "{row[column_names[6]]}", '
                f'seniority: "{row[column_names[7]]}", '
                f'quote: "{row[column_names[8]]}"),\n'
            )
            swift_objects.append(swift_code)
    
    with open(output_file, mode='w', encoding='utf-8') as file:
        file.write("// KOTLIN/ANDROID\n")
        file.write(''.join(kotlin_objects))
        file.write("\n\n// SWIFT/iOS\n")
        file.write(''.join(swift_objects))


if __name__ == '__main__':
    generate_person_code()

