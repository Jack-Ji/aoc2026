#+feature dynamic-literals

package main

import "core:os"
import "core:fmt"
import "core:bytes"

waypoints :: "roygbv"
waypoints_values := map[rune]int{
	'r' = 0,
	'o' = 1,
	'y' = 2,
	'g' = 3,
	'b' = 4,
	'v' = 5,
}

main :: proc() {
	data := os.read_entire_file("day2.txt", context.allocator) or_else panic("unable to open file")
	str := string(bytes.trim_right_space(data))

	distance := 0
	last_wp_value := 0
	for c in str {
		wp_value := waypoints_values[c]
		if wp_value > last_wp_value {
			distance += wp_value - last_wp_value
		} else {
			distance += wp_value + 6 - last_wp_value
		}
		last_wp_value = wp_value
	}

	fmt.println(distance)
}
