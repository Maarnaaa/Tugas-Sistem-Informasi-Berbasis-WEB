package main

import "fmt"

// Cara Membuat Fungsi di Golang
func sapa() {
	fmt.Println("Halo dari fungsi!")
}

// Fungsi dengan Parameter
func halo(nama string) {
	fmt.Println("Halo", nama)
}

func tambah(a int, b int) {
	fmt.Println("Hasil:", a + b)
}

// Atau disingkat (dikomentari karena nama fungsi tambah sudah dipakai di atas)
// func tambah(a, b int) {
// 	fmt.Println("Hasil:", a + b)
// }

// Fungsi dengan Return Value
func kali(a, b int) int {
	return a * b
}

// Multiple Return Value
func hitung(a, b int) (int, int) {
	return a + b, a * b
}

// Fungsi dengan Return Bernama
func bagi(a, b int) (hasil int) {
	hasil = a / b
	return
}

func main() {
	// Cara Membuat Fungsi di Golang
	sapa()

	// Fungsi dengan Parameter
	halo("Golang")

	// Fungsi dengan Return Value
	hasil := kali(3, 4)
	fmt.Println(hasil) // Output: 12

	// Multiple Return Value
	jumlah, perkalian := hitung(2, 5)
	fmt.Println("Jumlah:", jumlah)
	fmt.Println("Perkalian:", perkalian)

	// Fungsi di dalam Fungsi (Function as Value)
	f := func(nama string) {
		fmt.Println("Hai", nama)
	}
	f("Golang")
}