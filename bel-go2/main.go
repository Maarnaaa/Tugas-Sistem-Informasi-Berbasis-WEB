package main

import "fmt"

// Variabel Global (di luar fungsi, harus pakai var)
var versi = "1.0.0"

func main() {
	// Deklarasi Variabel dengan Keyword var
	var nama string = "Golang"
	var umur int = 25
	fmt.Println(nama)
	fmt.Println(umur)

	// Deklarasi Tanpa Nilai (Zero Value)
	var status bool
	fmt.Println(status) // Output: false

	// Deklarasi Tanpa Tipe (Type Inference)
	var kota = "Jakarta" // otomatis bertipe string
	fmt.Println(kota)

	// Deklarasi Singkat (Short Declaration)
	judul := "Belajar Golang"
	nilai := 90
	fmt.Println(judul)
	fmt.Println(nilai)

	// Deklarasi Beberapa Variabel Sekaligus (Multiple Declaration)
	var a, b, c int = 1, 2, 3
	fmt.Println(a, b, c)

	x, y, z := "A", "B", "C"
	fmt.Println(x, y, z)

	// Mengganti Nilai Variabel
	var jumlah int = 10
	jumlah = 15
	fmt.Println(jumlah)

	// Menggunakan Variabel Global
	fmt.Println("Versi:", versi)
}
