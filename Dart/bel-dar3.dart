// Belajar Dart Dasar 3#: Variabel dan Tipe Data

void main() {
  // Variabel Meyimpan Data

  // var
  var name = 'Faisal';
  var age = 20;
  print(name); // Output: Faisal
  print(age); // Output: 20

  // final
  final kota = 'jombang';
  print(kota); // Output: jombang

  // const
  const phi = 3.14;
  print(phi); // Output: 3.14

  // Tipe Data Dasar

  // String
  String job = 'Mobile Developer';
  print(job); // Output: Mobile Developer

  // String Multi-baris
  String kata = '''Halo,
  Ini adalah teks
  dengan banyak baris.''';
  print(kata);
  // Output:
  // Halo,
  //   Ini adalah teks
  //   dengan banyak baris.

  // int dan double
  int umur = 20;
  double berat = 56.3;
  print(umur); // Output: 20
  print(berat); // Output: 56.3

  // bool
  bool isLogin = true;
  print(isLogin); // Output: true

  // Null Safety
  String? nama; // variable boleh null
  nama = null; // ketika di isi data null
  print(nama); // Output: null
}