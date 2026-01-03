import 'dart:io';

String encrypt(String text, int shift) {
  String result = '';

  for (int i = 0; i < text.length; i++) {
    var char = text.codeUnitAt(i);

    // Uppercase letters
    if (char >= 65 && char <= 90) {
      result += String.fromCharCode(
          ((char - 65 + shift) % 26) + 65);
    }
    // Lowercase letters
    else if (char >= 97 && char <= 122) {
      result += String.fromCharCode(
          ((char - 97 + shift) % 26) + 97);
    }
    // Other characters
    else {
      result += text[i];
    }
  }

  return result;
}

String decrypt(String text, int shift) {
  return encrypt(text, 26 - (shift % 26));
}

void main() {
  print(" Caesar Cipher Program");
  print("1. Encrypt");
  print("2. Decrypt");
  stdout.write("Choose an option: ");
  int choice = int.parse(stdin.readLineSync()!);

  stdout.write("Enter the message: ");
  String message = stdin.readLineSync()!;

  stdout.write("Enter shift key: ");
  int shift = int.parse(stdin.readLineSync()!);

  if (choice == 1) {
    print("Encrypted Message: ${encrypt(message, shift)}");
  } else if (choice == 2) {
    print("Decrypted Message: ${decrypt(message, shift)}");
  } else {
    print("Invalid choice!");
  }
}
