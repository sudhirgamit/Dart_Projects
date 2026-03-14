import 'dart:io';

void main() {
  print("Simple Calculator");

  // Take first number
  stdout.write("Enter first number: ");
  double num1 = double.parse(stdin.readLineSync()!);

  // Take second number
  stdout.write("Enter second number: ");
  double num2 = double.parse(stdin.readLineSync()!);

  // Choose operation
  stdout.write("Choose operation (+, -, *, /): ");
  String operator = stdin.readLineSync()!;

  double result;

  switch (operator) {
    case "+":
      result = num1 + num2;
      break;

    case "-":
      result = num1 - num2;
      break;

    case "*":
      result = num1 * num2;
      break;

    case "/":
      if (num2 != 0) {
        result = num1 / num2;
      } else {
        print("Error: Division by zero is not allowed.");
        return;
      }
      break;

    default:
      print("Invalid operator.");
      return;
  }

  print("Result: $result");
}
