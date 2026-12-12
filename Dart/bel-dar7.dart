// Belajar Dart Dasar 7#: Collection Data

void main() {
  // 1. List (Array)

  // Contoh deklarasi
  List<int> numbers = [1, 2, 3, 4]; // List dengan tipe int
  var names = ['Alice', 'Bob', 'Charlie']; // List dengan tipe inferred (String)
  List<dynamic> mixed = [1, 'Dart', true]; // List dengan berbagai tipe

  // Operasi Dasar pada List

  // Akses Elemen:
  print(names[0]); // Output: Alice

  // Menambah Elemen:
  names.add('Diana'); // Menambah di akhir
  names.insert(1, 'Eve'); // Menyisipkan di indeks 1

  // Menghapus Elemen:
  names.remove('Bob'); // Hapus berdasarkan nilai
  names.removeAt(0); // Hapus berdasarkan indeks

  // Spread Operator (...) untuk menggabungkan list:
  var newList = [...numbers, 5, 6]; // [1, 2, 3, 4, 5, 6]

  // Collection if dan for untuk list dinamis:
  bool isAdmin = true;
  var menuItems = [
    'Home',
    'Profile',
    if (isAdmin) 'Admin Panel', // Hanya ditambahkan jika isAdmin = true
  ];

  var squares = [for (var n in numbers) n * n]; // [1, 4, 9, 16]

  // 2. Map (Key-Value Pair)

  // Contoh Deklarasi Map
  Map<String, int> ages = {
    'Alice': 25,
    'Bob': 30,
    'Charlie': 22,
  };

  var person = {
    'name': 'Diana',
    'age': 28,
    'isStudent': false,
  };

  // Operasi Dasar pada Map

  // Akses Nilai:
  print(ages['Alice']); // Output: 25

  // Menambah/Update Entri:
  ages['Diana'] = 28; // Menambah key baru
  ages['Bob'] = 31; // Update nilai Bob

  // Menghapus Entri:
  ages.remove('Charlie');

  // Cek Key/Value:
  print(ages.containsKey('Alice')); // true
  print(ages.containsValue(30)); // true

  // 3. Set (Koleksi Unik)

  // Contoh Deklarasi Set
  Set<String> fruits = {'Apple', 'Banana', 'Orange'};
  var uniqueNumbers = {1, 2, 3, 3, 4}; // {1, 2, 3, 4} (duplikat dihapus)

  // Operasi Dasar pada Set

  // Menambah Elemen:
  fruits.add('Mango');

  // Menghapus Elemen:
  fruits.remove('Apple');

  // Operasi Himpunan (Union, Intersection, dll.):
  var setA = {1, 2, 3};
  var setB = {3, 4, 5};

  print(setA.union(setB)); // {1, 2, 3, 4, 5}
  print(setA.intersection(setB)); // {3}
}