package main

import "fmt"

// Membuat Struct
type Mahasiswa struct {
	Nama  string
	Umur  int
	Aktif bool
}

func main() {
	// Cara Menggunakan Struct

	// Membuat Variabel dari Struct
	var mhs1 Mahasiswa
	mhs1.Nama = "Budi"
	mhs1.Umur = 20
	mhs1.Aktif = true

	fmt.Println(mhs1)

	// Struct Literal (langsung isi)
	mhs2 := Mahasiswa{
		Nama:  "Ani",
		Umur:  22,
		Aktif: false,
	}

	// Akses Field
	fmt.Println("Nama:", mhs2.Nama)
	fmt.Println("Umur:", mhs2.Umur)

	// Struct di Dalam Struct
	{
		type Alamat struct {
			Kota  string
			Jalan string
		}

		type Mahasiswa struct {
			Nama   string
			Umur   int
			Alamat Alamat
		}

		// Penggunaan
		mhs := Mahasiswa{
			Nama: "Citra",
			Umur: 21,
			Alamat: Alamat{
				Kota:  "Bandung",
				Jalan: "Jl. Merdeka",
			},
		}

		fmt.Println(mhs.Alamat.Kota) // Output: Bandung
	}

	// Pointer ke Struct
	m := Mahasiswa{Nama: "Doni", Umur: 20}
	ubahUmur(&m)
	fmt.Println(m.Umur) // Output: 25
}

// Pointer ke Struct
func ubahUmur(m *Mahasiswa) {
	m.Umur = 25
}