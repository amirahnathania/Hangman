import 'dart:io';
import 'dart:math';

void main() {
  // Daftar kata yang mungkin dipilih
  List<String> words = [
    "Banana",
    "Ear",
    "Apple",
    "Blue",
    "Destruction",
    "Security",
    "Cat"
  ];
  // Pilih kata random
  Random random = Random();
  String randomWord = words[random.nextInt(words.length)].toLowerCase();

  // Variabel utama
  List<String>letterGuess = [];
  List<String>letterSpace = [];
  int lives = 6;
  int loopCheck = 0;

  // Inisialisasi letterGuess dengan "*"
  for (int i = 0; i < randomWord.length; i++) {
    letterGuess.add("*");   
  }

  print("Welcome to Hangman, let's start playing!");
  print(letterGuess.join(" "));

  // Gameplay loop
  while (letterGuess.join("") != randomWord && lives > 0) {
    stdout.write("Masukkan 1 huruf: ");
    String? userInput = stdin.readLineSync();

    // Validasi input
    if (userInput == null || userInput.length != 1){
      print("one letter at a time please, try again.");
      continue;
    }

    userInput = userInput.toLowerCase();

    if (!RegExp(r'^[a-z]$').hasMatch(userInput)) {
      print("Incorrect character, retry.");
      continue;
    }

    if (letterSpace.contains(userInput)) {
      print("You already chose this letter, try another one.");
      continue;
    }

    letterSpace.add(userInput);


    // Cek apakah huruf yang dimasukkan ada di dalam kata
    if (randomWord.contains(userInput)) {
      for (int i = 0; i < randomWord.length; i++) {
        if (randomWord[i] == userInput) {
          letterGuess[i] = userInput;
        }
      }
      print("Correct! Next letter.");
    } else {
      lives--;
      print("Incorrect guess, you have $lives lives left.");
    }
    print(letterGuess.join(" "));

    if(lives == 0) {
      print("No more lives, you lost");
    }
  }
}

   