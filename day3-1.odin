#+feature dynamic-literals

package main

import "core:bytes"
import "core:fmt"
import "core:os"
import "core:strings"

main :: proc() {
	data := os.read_entire_file("day3.txt", context.allocator) or_else panic("unable to open file")
	str := string(bytes.trim_right_space(data))

	lines := strings.split_lines(str) or_else panic("unable to split lines")
	w, h := len(lines[0]), len(lines)

	grids := 0
	for i in 0 ..< h - 1 {
		for j in 0 ..< w - 1 {
			if lines[i][j] == '.' {
				continue
			}

			size := min(w - i, h - j)
			for s in 1 ..< size {
				if lines[i][j + s] == '#' && lines[i + s][j] == '#' && lines[i + s][j + s] == '#' {
					grids += 1
				}
			}
		}
	}

	fmt.println(grids)
}
