package main

import "fmt"

// Contoh Interface
type BisaBerjalan interface {
	Jalan()
}

type Manusia struct {
	Nama string
}

type Robot struct {
	Kode string
}

func (m Manusia) Jalan() {
	fmt.Println(m.Nama, "sedang berjalan")
}

func (r Robot) Jalan() {
	fmt.Println("Robot", r.Kode, "berjalan otomatis")
}

// Menggunakan Interface
func Gerakkan(b BisaBerjalan) {
	b.Jalan()
}

func main() {
	m := Manusia{Nama: "Andi"}
	r := Robot{Kode: "RX-01"}

	Gerakkan(m)
	Gerakkan(r)
}

// Interface Kosong (interface{})
func CetakData(data interface{}) {
	fmt.Println(data)
}
