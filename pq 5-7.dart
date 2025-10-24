import 'dart:io';

void main() {
  File file = File('students.csv');

  // Writing data
  List<List<String>> students = [
    ['Name', 'Age', 'Address'],
    ['Akash', '23', 'Sylhet'],
    ['Rahim', '22', 'Chittagong'],
    ['Karim', '21', 'Rajshahi'],
  ];

  String csvData = students.map((row) => row.join(',')).join('\n');
  file.writeAsStringSync(csvData);
  print('Student data written to students.csv');

  print('\nReading from CSV file:');
  String content = file.readAsStringSync();
  print(content);
}
