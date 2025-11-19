int sum(int a, int b) {
  return a + b;
}

void test() {
  var year = 1977;

  List<int> list = [1, 2, 3, 4, 5];
  for (int i = 0; i < list.length; i++) {
    print('number: ${list[i]}');
  }

  print('Hello, World!');
  print(sum(1, 2));
  print(year);
}
