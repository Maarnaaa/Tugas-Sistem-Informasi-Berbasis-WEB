// Belajar Dart Dasar 6#: Fungsi

// Struktur Fungsi di Dart
// tipe_kembalian namaFungsi(parameter) {
//   // isi atau blok kode fungsi
//   return nilai;
// }

// Contoh
int tambah(int a, int b) {
  return a + b;
}

// Jenis - jenis Parameter

// 1. Parameter Posisi (Positional Parameters)
void sapa(String nama) {
  print("Halo, $nama!");
}

// 2. Parameter Opsional Posisi (Optional Positional). Gunakan tanda []
void sapa2(String nama, [String? sapaan]) {
  print("Halo, ${sapaan ?? 'teman'} $nama!");
}

// 3. Parameter Bernama (Named Parameters). Gunakan {}
void tampilkanProfil({required String nama, int umur = 0}) {
  print("Nama: $nama, Umur: $umur");
}

// Fungsi Tanpa Nilai Kembali (void)
void cetakHello() {
  print("Hello World");
}

// Fungsi Sebagai Objek
int hitung(int x, int y, int Function(int, int) operasi) {
  return operasi(x, y);
}

// Lambda (arrow function):
int kali(int a, int b) => a * b;

// Fungsi Rekursif
int faktorial(int n) {
  if (n <= 1) return 1;
  return n * faktorial(n - 1);
}

// Fungsi Utama (main)
void main() {
  print("Program dimulai di sini.");

  // Jadi kode di atas ketika kita panggil akan seperti berikut
  var hasilPenjumlahan = tambah(2, 3);
  print(hasilPenjumlahan); // Output: 5

  // Parameter Posisi
  sapa("Budi"); // Output: Halo, Budi!

  // Parameter Opsional Posisi
  sapa2("Budi"); // Output: Halo, teman Budi!
  sapa2("Budi", "Selamat pagi"); // Output: Halo, Selamat pagi Budi!

  // Parameter Bernama
  tampilkanProfil(nama: "Budi", umur: 25); // Output: Nama: Budi, Umur: 25

  // Fungsi Tanpa Nilai Kembali
  cetakHello(); // Output: Hello World

  // Fungsi Sebagai Objek
  var hasil = hitung(4, 5, (a, b) => a * b);
  print(hasil); // Output: 20

  // Fungsi anonim:
  var salam = () {
    print("Halo Dunia!");
  };
  salam(); // Output: Halo Dunia!

  // Lambda (arrow function):
  print(kali(3, 4)); // Output: 12

  // Fungsi Rekursif
  print(faktorial(5)); // Output: 120
}