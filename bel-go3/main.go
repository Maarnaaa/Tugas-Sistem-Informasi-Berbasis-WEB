package main

import "fmt"

func main() {
	// Cara Mendeklarasikan Konstanta
	const pi = 3.14
	const aplikasi = "Belajar Golang"
	fmt.Println(pi)
	fmt.Println(aplikasi)

	// Konstanta Bertipe dan Tanpa Tipe

	// Konstanta Tanpa Tipe
	const angka = 10 // Tipe akan disesuaikan saat digunakan
	fmt.Println(angka)

	// Konstanta Dengan Tipe Tertentu
	const umur int = 25
	fmt.Println(umur)

	// Grup Konstanta
	const (
		satu = 1
		dua  = 2
		tiga = 3
	)
	fmt.Println(satu, dua, tiga)

	// Keyword iota (Untuk Nilai Berurutan)
	const (
		A = iota // 0
		B        // 1
		C        // 2
	)
	fmt.Println(A, B, C)
}