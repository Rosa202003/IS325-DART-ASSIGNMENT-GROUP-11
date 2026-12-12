import 'dart:io';

void main() {
  // Store 10 student names in a List
  List<String> students = [
    'Rachel',
    'Amina',
    'Johnson',
    'Neema',
    'Baraka',
    'Rosada',
    'Hassan',
    'Grace',
    'Anifa',
    'Said',
  ];

  // 1. Display all student names
  print('--- All Students ---');
  for (int i = 0; i < students.length; i++) {
    print('${i + 1}. ${students[i]}');
  }

  // 2. Search for a particular student
  stdout.write('\nEnter a name to search: ');
  String? input = stdin.readLineSync();

  if (input != null && input.trim().isNotEmpty) {
    String searchName = input.trim().toLowerCase();
    int index = students.indexWhere((s) => s.toLowerCase() == searchName);

    if (index != -1) {
      print('Found: ${students[index]} at position ${index + 1}');
    } else {
      print('Student "$input" not found.');
    }
  }

  // 3. Sort names alphabetically
  students.sort((a, b) => a.toLowerCase().compareTo(b.toLowerCase()));

  print('\n--- Students Sorted Alphabetically ---');
  for (int i = 0; i < students.length; i++) {
    print('${i + 1}. ${students[i]}');
  }
}
