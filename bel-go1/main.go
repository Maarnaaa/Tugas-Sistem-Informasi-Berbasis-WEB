package main

import "fmt"

func main() {
	// Tipe Data Angka (Number)

	// integer
	var usia int = 25
	fmt.Println(usia)

	// float
	var tinggi float32 = 175.5
	fmt.Println(tinggi)

	// Tipe Data String
	var nama string = "Marna"
	fmt.Println(nama)

	// kita juga bisa menggunakan tanda backtick (') untuk string multi-barius:
	pesan := `Halo,
	Ini adalah teks
	dengan banyak baris.`
	fmt.Println(pesan)

	// Tipe Data Booelan
	var aktif bool = true
	fmt.Println(aktif)

	// Tipe Data Default (Deskripsi Tanpa Tipe)
	umur := 20
	lulus := true
	fmt.Println(umur)
	fmt.Println(lulus)

	// Zero Value
	var angka int
	fmt.Println(angka) // Output: 0

	// Konversi Tipe Data
	var x int = 10
	var y float64 = float64(x)
	fmt.Println(x)
	fmt.Println(y)

}
