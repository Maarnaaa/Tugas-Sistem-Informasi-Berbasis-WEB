// Belajar Dart Dasar 4#: Operator

void main() {
  // 1. Operator Aritmatika
  int a = 3;
  int b = 4;
  print(a + b); // hasil 7
  print(b - a); // hasil 1

  // 2. Operator Perbandingan (Relasional)
  int c = 2;
  int d = 5;
  print(c > d); // hasil false
  print(d > c); // hasil true

  // 7. Operator Kondisional / Ternary
  int nilai = 80;
  var hasil = (nilai > 75) ? 'Lulus' : 'Tidak Lulus';
  print(hasil); // Lulus
}