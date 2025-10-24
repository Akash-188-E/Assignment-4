import 'dart:io';

void main() {
  File file = File('hello.txt');
  file.writeAsStringSync('Akash');
  print('Name written to hello.txt');
}
