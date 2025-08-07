import 'dart:io';

void main() {
  dynamic a, b;
  stdout.write("Enter No.1 :");
  a = stdin.readLineSync();
  stdout.write("Enter No b");
  b = stdin.readLineSync();
  print("$a and $b");

  if (a == 50) {
    print("a is 50");
  } else if (a == 30) {
    print("a is 30");
  } else {
    print("$a");
  }
  for (int i = 0; i < 30; i++) {
    print("$i");
  }
}
