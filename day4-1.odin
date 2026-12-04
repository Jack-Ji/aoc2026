#+feature dynamic-literals

package main

import "core:bytes"
import "core:fmt"
import "core:os"
import "core:strings"

main :: proc() {
	data := os.read_entire_file("day4.txt", context.allocator) or_else panic("unable to open file")
	str := string(bytes.trim_right_space(data))

	lines := strings.split_lines(str) or_else panic("unable to split lines")

	instructions := 0
	for l in lines {
		search_pattern: for k in 1 ..= len(l) {
			for i in 0 ..< k {
				s := '_'
				for j := i; j < len(l); j += k {
					if l[j] == '?' {
						continue
					} else if s == '_' {
						s = rune(l[j])
						continue
					} else if s != rune(l[j]) {
						continue search_pattern
					}
				}
			}

			instructions += k
			break
		}
	}

	fmt.println(instructions)
}
