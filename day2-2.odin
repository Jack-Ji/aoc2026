#+feature dynamic-literals

package main

import "core:os"
import "core:fmt"
import "core:bytes"

waypoints := "roygbv"
waypoints_index := map[rune]int{
	'r' = 0,
	'o' = 1,
	'y' = 2,
	'g' = 3,
	'b' = 4,
	'v' = 5,
}
instructions := map[rune]int{}

main :: proc() {
	data := os.read_entire_file("day2.txt", context.allocator) or_else panic("unable to open file")
	str := string(bytes.trim_right_space(data))

	for c in str {
		instructions[c] += 1
	}

	distance := 0
	last_wp := 'r'
	for len(instructions) != 0 {
		if wp, ok := instructions[last_wp]; ok {
			distance += 6
		} else {
			index := waypoints_index[last_wp]
			wp := last_wp
			for {
				index = (index - 1 + 6) % 6
				wp = rune(waypoints[index])
				if  instructions[wp] > 0 {
					break
				}
			}

			wp_value, last_wp_value := waypoints_index[wp], waypoints_index[last_wp]
			if wp_value > last_wp_value {
				distance += wp_value - last_wp_value
			} else {
				distance += wp_value + 6 - last_wp_value
			}
			last_wp = wp
		}
		instructions[last_wp] -= 1
		if instructions[last_wp] == 0 {
			delete_key(&instructions, last_wp)
		}
	}

	fmt.println(distance)
}
