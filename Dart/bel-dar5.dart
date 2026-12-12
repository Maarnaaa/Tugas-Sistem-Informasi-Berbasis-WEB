// Belajar Dart Dasar 5#: Control Flow

void main() {
  // 1. Struktur Kontrol: if, else, else if
  int umur = 17;

  if (umur >= 18) {
    print('Sudah dewasa');
  } else if (umur >= 13) {
    print('Remaja');
  } else {
    print('Anak-anak');
  }

  // 2. Struktur Pemilihan: switch-case
  int hari = 3;

  switch (hari) {
    case 1:
      print('Senin');
      break;
    case 2:
      print('Selasa');
      break;
    case 3:
      print('Rabu');
      break;
    case 4:
      print('Kamis');
      break;
    case 5:
      print('Jumat');
      break;
    default:
      print('Akhir pekan!');
      break;
  }

  // 3. Struktur Perulangan: for

  // for loop
  for (int i = 1; i <= 5; i++) {
    print(i);
  }

  // while loop
  int j = 1;
  while (j <= 5) {
    print(j);
    j++;
  }

  // do-while Loop
  int k = 1;
  do {
    print(k);
    k++;
  } while (k <= 5);

  // for-in Loop (untuk koleksi/data list)
  List<String> buah = ['apel', 'pisang', 'jeruk'];
  for (var b in buah) {
    print(b);
  }
}