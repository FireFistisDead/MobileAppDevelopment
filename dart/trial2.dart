import 'dart:io';

void main() {
  stdout.write("Enter Marks Out of 100\n");
  stdout.write("Enter Marks.1 :- ");
  dynamic a = int.parse(stdin.readLineSync()!);

  stdout.write("Enter Marks.2 :- ");
  dynamic b = int.parse(stdin.readLineSync()!);

  stdout.write("Enter Marks.3 :- ");
  dynamic c = int.parse(stdin.readLineSync()!);

  stdout.write("Enter Marks.4 :- ");
  dynamic d = int.parse(stdin.readLineSync()!);

  stdout.write("Enter Marks.5 :- ");
  dynamic e = int.parse(stdin.readLineSync()!);

  dynamic total = a + b + c + d + e;
  dynamic percentage = (total / 500) * 100;
  print("Percentage: $percentage%");

  if (percentage >= 80) {
    print("A Grade");
  } else if (percentage >= 60 && percentage < 80) {
    print("B Grade");
  } else if (percentage >= 40 && percentage < 60) {
    print("C Grade");
  } else {
    print("FAIL");
  }

  dynamic avg = total / 5;
  print("Average Marks: $avg");
}