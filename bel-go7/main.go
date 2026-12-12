package main

import "fmt"

// Contoh tanpa pointer (nilai tidak berubah)
func ubah(x int) {
	x = 100
}

// Contoh dengan pointer (nilai berubah)
func ubahPointer(x *int) {
	*x = 100
}

func main() {
	// Deklarasi dan Penggunaan Pointer

	// Mengambil Alamat Variabel (&)
	var angka int = 10
	var ptr *int = &angka

	fmt.Println("Nilai angka:", angka)
	fmt.Println("Alamat angka:", &angka)
	fmt.Println("Pointer ptr:", ptr)

	// Mengakses Nilai dari Pointer (*)
	fmt.Println("Nilai melalui pointer:", *ptr)

	// Pointer dan Fungsi

	// Contoh tanpa pointer (nilai tidak berubah)
	{
		a := 10
		ubah(a)
		fmt.Println(a) // Tetap 10
	}

	// Contoh dengan pointer (nilai berubah)
	{
		a := 10
		ubahPointer(&a)
		fmt.Println(a) // Jadi 100
	}

	// Pointer Default (new)
	{
		angka := new(int)
		*angka = 50
		fmt.Println(*angka) // Output: 50
	}
}