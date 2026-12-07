package main

import (
	"bufio"
	"fmt"
	"os"
	"strconv"
	"strings"
)

func tampilkanPapan(papan [9]string) {
	fmt.Println()
	fmt.Println("     TIC TAC TOE")
	fmt.Println("-------------------")

	for i := 0; i < 9; i += 3 {
		fmt.Printf("   %s | %s | %s\n",
			papan[i], papan[i+1], papan[i+2])

		if i < 6 {
			fmt.Println("  ---+---+---")
		}
	}

	fmt.Println("-------------------")
}

func cekMenang(p [9]string, simbol string) bool {
	kombinasi := [8][3]int{
		{0, 1, 2},
		{3, 4, 5},
		{6, 7, 8},
		{0, 3, 6},
		{1, 4, 7},
		{2, 5, 8},
		{0, 4, 8},
		{2, 4, 6},
	}

	for _, k := range kombinasi {
		if p[k[0]] == simbol &&
			p[k[1]] == simbol &&
			p[k[2]] == simbol {
			return true
		}
	}

	return false
}

func main() {
	reader := bufio.NewReader(os.Stdin)

	fmt.Println("================================")
	fmt.Println("       GAME TIC TAC TOE")
	fmt.Println("================================")

	for {
		papan := [9]string{
			"1", "2", "3",
			"4", "5", "6",
			"7", "8", "9",
		}

		pemain := "X"
		langkah := 0
		selesai := false

		for !selesai {
			tampilkanPapan(papan)

			fmt.Printf("Giliran pemain %s\n", pemain)
			fmt.Print("Pilih kotak (1-9): ")

			input, err := reader.ReadString('\n')
			if err != nil && len(input) == 0 {
				fmt.Println("\nPermainan selesai.")
				return
			}

			input = strings.TrimSpace(input)
			pilihan, err := strconv.Atoi(input)

			if err != nil || pilihan < 1 || pilihan > 9 {
				fmt.Println("Input tidak valid! Pilih angka 1-9.")
				continue
			}

			index := pilihan - 1

			if papan[index] == "X" || papan[index] == "O" {
				fmt.Println("Kotak sudah terisi! Pilih yang lain.")
				continue
			}

			papan[index] = pemain
			langkah++

			if cekMenang(papan, pemain) {
				tampilkanPapan(papan)
				fmt.Printf("SELAMAT! Pemain %s MENANG!\n", pemain)
				selesai = true
			} else if langkah == 9 {
				tampilkanPapan(papan)
				fmt.Println("PERMAINAN SERI!")
				selesai = true
			} else {
				if pemain == "X" {
					pemain = "O"
				} else {
					pemain = "X"
				}
			}
		}

		fmt.Print("\nMain lagi? (y/n): ")
		jawaban, _ := reader.ReadString('\n')

		if strings.ToLower(strings.TrimSpace(jawaban)) != "y" {
			fmt.Println("\nTerima kasih sudah bermain!")
			break
		}
	}
}
