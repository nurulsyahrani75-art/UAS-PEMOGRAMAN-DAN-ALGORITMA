package main

import (
	"bufio"
	"fmt"
	"os"
	"strconv"
	"strings"
)

const SIZE = 6
const WIN = 6

var board [36]string

// Menampilkan papan permainan
func displayBoard() {
	fmt.Println()
	fmt.Println("       TIC TAC TOE")
	fmt.Println("==========================================")

	for i := 0; i < 36; i += SIZE {
		fmt.Printf("     %3s | %3s | %3s | %3s | %3s | %3s\n",
			board[i], board[i+1],
			board[i+2], board[i+3],
			board[i+4], board[i+5])

		if i < SIZE*(SIZE-1) {
			fmt.Println("  -------+-----+-----+-----+-----+------")
		}
	}

	fmt.Println("==========================================")
	fmt.Println("  Posisi: 1 sampai 36")
	fmt.Println()
}

// Memeriksa pemenang
func checkWinner() string {
	directions := [][2]int{
		{0, 1},  // Horizontal
		{1, 0},  // Vertikal
		{1, 1},  // Diagonal kanan
		{1, -1}, // Diagonal kiri
	}

	for r := 0; r < SIZE; r++ {
		for c := 0; c < SIZE; c++ {

			player := board[r*SIZE+c]

			if player != "X" && player != "O" {
				continue
			}

			for _, d := range directions {
				count := 1

				for i := 1; i < WIN; i++ {
					nr := r + d[0]*i
					nc := c + d[1]*i

					if nr < 0 || nr >= SIZE ||
						nc < 0 || nc >= SIZE {
						break
					}

					if board[nr*SIZE+nc] == player {
						count++
					} else {
						break
					}
				}

				if count == WIN {
					return player
				}
			}
		}
	}

	return ""
}

// Memeriksa apakah papan penuh
func isDraw() bool {
	for _, cell := range board {
		if cell != "X" && cell != "O" {
			return false
		}
	}

	return true
}

// Memulai permainan
func playGame(reader *bufio.Reader) {
	for i := 0; i < SIZE*SIZE; i++ {
		board[i] = strconv.Itoa(i + 1)
	}

	player := "X"

	for {
		displayBoard()

		fmt.Printf("Giliran pemain %s\n", player)
		fmt.Print("Pilih posisi (1-36): ")

		input, err := reader.ReadString('\n')

		if err != nil {
			fmt.Println("Input tidak valid!")
			return
		}

		input = strings.TrimSpace(input)

		position, err := strconv.Atoi(input)

		if err != nil || position < 1 || position > 36 {
			fmt.Println("Masukkan angka 1 sampai 36!")
			continue
		}

		index := position - 1

		if board[index] == "X" || board[index] == "O" {
			fmt.Println("Posisi sudah terisi!")
			continue
		}

		board[index] = player

		// Periksa pemenang
		winner := checkWinner()

		if winner != "" {
			displayBoard()
			fmt.Printf("SELAMAT! PEMAIN %s MENANG! 🎉\n", winner)
			break
		}

		// Periksa seri
		if isDraw() {
			displayBoard()
			fmt.Println("PERMAINAN SERI! 🤝")
			break
		}

		// Ganti pemain
		if player == "X" {
			player = "O"
		} else {
			player = "X"
		}
	}
}

// Program utama
func main() {
	reader := bufio.NewReader(os.Stdin)

	for {
		fmt.Println()
		fmt.Println("************************")
		fmt.Println("    GAME TIC TAC TOE")
		fmt.Println("       6 X 6 KOTAK")
		fmt.Println("************************")
		fmt.Println("1. Mulai Game")
		fmt.Println("2. Keluar")
		fmt.Print("Pilih menu: ")

		input, _ := reader.ReadString('\n')
		input = strings.TrimSpace(input)

		switch input {
		case "1":
			playGame(reader)

		case "2":
			fmt.Println("Terima kasih sudah bermain!")
			return

		default:
			fmt.Println("Pilihan tidak tersedia!")
		}
	}
}
