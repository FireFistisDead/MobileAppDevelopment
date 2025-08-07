// 5 value -> list either insert or delete

import 'dart:io';

void main() {
  dynamic a, b, c, d, e, choice;
  print("Enter value 1: ");
  a = int.parse(stdin.readLineSync()!);
  print("Enter value 2: ");
  b = int.parse(stdin.readLineSync()!);
  print("Enter value 1: ");
  c = int.parse(stdin.readLineSync()!);
  print("Enter value 1: ");
  d = int.parse(stdin.readLineSync()!);
  print("Enter value 1: ");
  e = int.parse(stdin.readLineSync()!);

  List<int> num = [a, b, c, d, e];

  while (true) {
    print("The value of list is:- $num");
    print("Enter 1 to insert value or 2 to delete value or 3 to exit");
    choice = int.parse(stdin.readLineSync()!);
    if (choice == 1) {
      print("Which index you want to insert");
      dynamic inx = int.parse(stdin.readLineSync()!);
      print("Which number you want to insert");
      dynamic n = int.parse(stdin.readLineSync()!);
      num.insert(inx, n);
    } else if (choice == 2) {
      print("Which index you want to delete");
      dynamic inx = int.parse(stdin.readLineSync()!);
      num.removeAt(inx);
    } else {
      break;
    }
  }
}
