// Belajar Dart Dasar 9#: Async Programming (Future & Stream) dalam Dart

// 1. Future
Future<String> fetchData() async {
  await Future.delayed(Duration(seconds: 2));
  return "Data berhasil diambil!";
}

// Cara menggunakan Future

// Dengan await
void getData() async {
  print("Memulai pengambilan data...");
  String data = await fetchData();
  print(data);
}

// Dengan then
void getData2() {
  print("Memulai pengambilan data...");
  fetchData().then((data) {
    print(data);
  }).catchError((e) {
    print("Terjadi error: $e");
  });
}

// 2. Stream

// Contoh membuat stream
Stream<int> countNumbers(int max) async* {
  for (int i = 1; i <= max; i++) {
    await Future.delayed(Duration(seconds: 1));
    yield i; // Mengirim nilai ke stream
  }
}

void main() async {
  // Cara memanggil Future dengan await
  getData();
  await Future.delayed(Duration(seconds: 3));

  // Cara memanggil Future dengan then
  getData2();
  await Future.delayed(Duration(seconds: 3));

  // Cara memanggil menggunakan listen()
  countNumbers(5).listen((number) => print(number));
  // Output: 1, 2, 3, 4, 5 (per 1 detik)
  await Future.delayed(Duration(seconds: 6));

  // Cara memanggil menggunakan async / await for
  await for (int number in countNumbers(3)) {
    print("Angka: $number");
  }
}