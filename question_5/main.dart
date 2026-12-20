class Student {
  String name;
  String regNumber;
  int age;
  String course;

  // Constructor
  Student(this.name, this.regNumber, this.age, this.course);

  // Method to display student information
  void displayInfo() {
    print('Name          : $name');
    print('Reg Number    : $regNumber');
    print('Age           : $age');
    print('Course        : $course');
    print('------------------------------');
  }
}

void main() {
  // Create at least five student objects
  Student student1 = Student('Amina Juma', 'IS/2026/001', 20, 'Computer Science');
  Student student2 = Student('Baraka Mwita', 'IS/2026/002', 22, 'Information Systems');
  Student student3 = Student('Neema Said', 'IS/2026/003', 19, 'Computer Science');
  Student student4 = Student('Juma Ally', 'IS/2026/004', 21, 'Software Engineering');
  Student student5 = Student('Zawadi Hassan', 'IS/2026/005', 20, 'Information Systems');

  // Display their information
  print('=== STUDENT INFORMATION ===\n');
  student1.displayInfo();
  student2.displayInfo();
  student3.displayInfo();
  student4.displayInfo();
  student5.displayInfo();
}