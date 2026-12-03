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
			size := min(w - i, h - j)
			for s in 1 ..< size {
				for rotate_off in 0 ..= s - 1 {
					if lines[i][j + rotate_off] == '#' &&
					   lines[i + rotate_off][j + s] == '#' &&
					   lines[i + s - rotate_off][j] == '#' &&
					   lines[i + s][j + s - rotate_off] == '#' {
						grids += 1
					}
				}
			}
		}
	}

	fmt.println(grids)
}
