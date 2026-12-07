#+feature dynamic-literals

package main

import "core:bytes"
import "core:fmt"
import "core:os"
import "core:strconv"
import "core:strings"

main :: proc() {
	data := os.read_entire_file("day7.txt", context.allocator) or_else panic("unable to open file")
	str := string(bytes.trim_right_space(data))

	Between :: struct {
		a, b: string,
	}
	From :: struct {
		off: [2]int,
		a:   string,
	}
	Unknown :: union {
		Between,
		From,
	}

	unresolved := map[string]Unknown{}
	locations := map[string][2]int{}
	lines := strings.split_lines(str) or_else panic("split lines failed")
	for s in lines {
		words := strings.split(s, " ") or_else panic("split words failed")
		if words[2] == "at" {
			comma_index := strings.index(words[3], ",")
			locations[words[0]] = {
				strconv.parse_int(words[3][:comma_index]) or_else panic("parse int failed"),
				strconv.parse_int(words[3][comma_index + 1:]) or_else panic("parse int failed"),
			}
		} else if words[2] == "between" {
			unresolved[words[0]] = Between{words[3], words[5]}
		} else {
			comma_index := strings.index(words[2], ",")
			unresolved[words[0]] = From {
				off = {
					strconv.parse_int(words[2][:comma_index]) or_else panic("parse int failed"),
					strconv.parse_int(words[2][comma_index + 1:]) or_else panic(
						"parse int failed",
					),
				},
				a   = words[4],
			}
		}
	}

	// cope with unresolved locations
	queue := [dynamic]string{"SHOVEL"}
	for len(queue) > 0 {
		name := queue[len(queue) - 1]
		switch v in unresolved[name] {
		case Between:
			loc_a, ok_a := locations[v.a]
			loc_b, ok_b := locations[v.b]
			if ok_a && ok_b {
				locations[name] = (loc_a + loc_b) / 2
				pop(&queue)
			} else {
				if !ok_a {
					append(&queue, v.a)
				}
				if !ok_b {
					append(&queue, v.b)
				}
			}
		case From:
			loc_a, ok_a := locations[v.a]
			if ok_a {
				locations[name] = loc_a + v.off
				pop(&queue)
			} else {
				append(&queue, v.a)
			}
		}
	}

	fmt.println(locations["SHOVEL"])
}
