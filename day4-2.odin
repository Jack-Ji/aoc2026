#+feature dynamic-literals

package main

import "core:bytes"
import "core:fmt"
import "core:os"
import "core:strings"

main :: proc() {
	data := os.read_entire_file("day4.txt", context.allocator) or_else panic("unable to open file")
	str := string(bytes.trim_right_space(data))

	str, _ = strings.replace_all(str, "\n", "")

	instructions := 0
	search_pattern: for k in 1 ..= len(str) {
		for i in 0 ..< k {
			s := '_'
			for j := i; j < len(str); j += k {
				if str[j] == '?' {
					continue
				} else if s == '_' {
					s = rune(str[j])
					continue
				} else if s != rune(str[j]) {
					continue search_pattern
				}
			}
		}

		instructions += k
		break
	}

	fmt.println(instructions)
}
