import 'dart:io';

void main() {
  print('Enter student name:');
  String name = stdin.readLineSync()!;

  print('Enter registration number:');
  String regNumber = stdin.readLineSync()!;

  print('Enter student age:');
  int age = int.parse(stdin.readLineSync()!);

  List<double> marks = [];

  for (int i = 1; i <= 5; i++) {
    print('Enter marks for subject $i:');
    double mark = double.parse(stdin.readLineSync()!);

    marks.add(mark);
  }

  double total = 0;

  for (double mark in marks) {
    total += mark;
  }

  double average = total / 5;

  print('\n===== STUDENT EXAMINATION RESULTS =====');

  print('Student Name: $name');
  print('Registration Number: $regNumber');
  print('Age: $age');

  print('\nSubject Marks:');

  for (int i = 0; i < marks.length; i++) {
    print('Subject ${i + 1}: ${marks[i]}');
  }

  print('\nTotal Marks: $total');
  print('Average Marks: $average');
}
