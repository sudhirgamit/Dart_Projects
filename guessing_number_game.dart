import 'dart:io';
import 'dart:math';

void main() {
  print("Welcome to Number Guessing Game!");

  // Generate random number between 1 and 100
  Random random = Random();
  int secretNumber = random.nextInt(100) + 1;

  int guess = 0;

  while (guess != secretNumber) {
    stdout.write("Guess a number between 1 and 100: ");
    guess = int.parse(stdin.readLineSync()!);

    if (guess < secretNumber) {
      print("Too Low! Try again.\n");
    } 
    else if (guess > secretNumber) {
      print("Too High! Try again.\n");
    } 
    else {
      print("Congratulations! You guessed the correct number.");
    }
  }
}
