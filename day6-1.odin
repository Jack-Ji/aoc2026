#+feature dynamic-literals

package main

import "core:bytes"
import "core:fmt"
import "core:os"
import "core:strconv"
import "core:strings"

main :: proc() {
	data := os.read_entire_file("day6.txt", context.allocator) or_else panic("unable to open file")
	str := string(bytes.trim_right_space(data))

	Light :: struct {
		id:        int,
		neighbors: map[int]bool,
	}

	grid := map[int]Light{}
	lines := strings.split_lines(str) or_else panic("split lines failed")
	for s in lines {
		index_of_dash := strings.index(s, "-")
		assert(index_of_dash >= 0)

		id := strconv.parse_int(s[:index_of_dash]) or_else panic("parse id failed")
		if _, ok := grid[id]; !ok {
			grid[id] = Light {
				id        = id,
				neighbors = map[int]bool{},
			}
		}

		neighbors_str := string(s[index_of_dash + 1:])
		for n_str in strings.split_iterator(&neighbors_str, ",") {
			n := strconv.parse_int(n_str) or_else panic("parse neighbor failed")
			light := &grid[id]
			light.neighbors[n] = true
			if neighbor, ok := &grid[n]; ok {
				neighbor.neighbors[id] = true
			} else {
				grid[n] = Light {
					id = n,
					neighbors = map[int]bool{id = true},
				}
			}
		}
	}

	for len(grid) > 1 {
		need_delete := [dynamic]int{}
		for k, v in grid {
			if len(v.neighbors) < 4 {
				append(&need_delete, k)
			}
		}

		for id in need_delete {
			deleted_light := grid[id]
			delete_key(&grid, id)

			for n in deleted_light.neighbors {
				if neigh, ok := &grid[n]; ok {
					delete_key(&neigh.neighbors, id)
				}
			}
		}
	}

	center := 0
	for k in grid {
		center = k
	}
	fmt.println(center)
}
