package main

import "fmt"

// Cara Mendefinisikan Method
func (r ReceiverType) namaMethod() {
	// isi fungsi
}

// Contoh Method Sederhana
type Mahasiswa struct {
	Nama string
	Umur int
}

func (m Mahasiswa) Perkenalan() {
	fmt.Printf("Halo, nama saya %s dan umur saya %d\n", m.Nama, m.Umur)
}

// Penggunaan
func main() {
	mhs := Mahasiswa{Nama: "Adit", Umur: 21}
	mhs.Perkenalan()
}

// Method dengan Return Value
func (m Mahasiswa) TahunLahir(tahunSekarang int) int {
	return tahunSekarang - m.Umur
}

// Pointer Receiver vs Value Receiver

// Value Receiver (copy)
func (m Mahasiswa) UbahNamaBaru(nama string) {
	m.Nama = nama
}

// Pointer Receiver (langsung ubah)
func (m *Mahasiswa) UbahNama(nama string) {
	m.Nama = nama
}

func main() {
	mhs := Mahasiswa{Nama: "Rudi", Umur: 22}
	mhs.UbahNama("Santi")
	fmt.Println(mhs.Nama) // Output: Santi
}