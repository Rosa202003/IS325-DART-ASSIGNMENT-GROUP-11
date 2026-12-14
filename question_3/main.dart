import 'dart:io';

double add(double a, double b) {
  return a + b;
}

double subtract(double a, double b) {
  return a - b;
}

double multiply(double a, double b) {
  return a * b;
}

double divide(double a, double b) {
  return a / b;
}

double? readNumber(String prompt) {
  stdout.write(prompt);
  return double.tryParse(stdin.readLineSync() ?? '');
}

void main() {
  double? first = readNumber('Enter the first number: ');
  double? second = readNumber('Enter the second number: ');

  if (first == null || second == null) {
    print('Invalid input. Please enter numbers only.');
    return;
  }

  print('\nResults:');
  print('$first + $second = ${add(first, second)}');
  print('$first - $second = ${subtract(first, second)}');
  print('$first * $second = ${multiply(first, second)}');

  if (second == 0) {
    print('$first / $second = Cannot divide by zero');
  } else {
    print('$first / $second = ${divide(first, second)}');
  }
}