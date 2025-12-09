package main

import (
	"flag"
	"fmt"
	"os"
	"path/filepath"
)

func main() {
	targetDir := flag.String("path", ".", "Path to organize")
	flag.Parse()

	files, err := os.ReadDir(*targetDir)
	if err != nil {
		fmt.Println("Error:", err)
		return
	}

	for _, file := range files {
		if file.IsDir() {
			continue
		}

		ext := filepath.Ext(file.Name())
		// ІГНОРУЄМО ВАЖЛИВІ ФАЙЛИ
		if ext == ".go" || ext == ".py" || ext == ".sh" || ext == ".log" || file.Name() == "pre-commit" {
			continue
		}
		if len(ext) < 2 {
			continue
		}

		folderName := ext[1:]
		os.MkdirAll(folderName, 0755)
		os.Rename(file.Name(), filepath.Join(folderName, file.Name()))
	}
}
