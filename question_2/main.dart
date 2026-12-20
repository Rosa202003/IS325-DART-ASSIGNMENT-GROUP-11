import 'dart:io';

class EvenOddLogic {
  static String? checkNumber(String input) {
    final number = int.tryParse(input);
    if (number == null) return null;
    return number.isEven
        ? "$number is an even number"
        : "$number is an odd number";
  }

  static List<int> getEvenNumbersUpTo100() {
    return [for (int i = 2; i <= 100; i += 2) i];
  }
}

void main() {
  // --- Part 1: Accept a number and check even/odd ---
  stdout.write('Enter a number: ');
  final input = stdin.readLineSync() ?? '';

  final result = EvenOddLogic.checkNumber(input);
  print(result ?? 'Please enter a valid whole number');

  // --- Part 2: Display all even numbers between 1 and 100 ---
  print('\nEven numbers from 1 to 100:');
  final evenNumbers = EvenOddLogic.getEvenNumbersUpTo100();
  for (final n in evenNumbers) {
    print(n);
  }
}