package main

import "core:os"
import "core:fmt"
import "core:bytes"
import "core:strings"
import "core:strconv"
import "core:sort"

set : map[int]int

order_func :: proc(a, b: int) -> int {
	return set[a] - set[b]
}

main :: proc() {
	data := os.read_entire_file("day1.txt", context.allocator) or_else panic("unable to open file")
	str := string(bytes.trim_right_space(data))

	set  = make(map[int]int, 100)
	ns: [3]int
	for s in strings.split_lines_iterator(&str) {
		n := strconv.atoi(s)
		set[n] += 1

		if n == ns[0] || n == ns[1] || n == ns[2] {
			sort.quick_sort_proc(ns[:], order_func)
			continue
		}
		if set[n] > set[ns[0]] {
			ns[0] = n
			sort.quick_sort_proc(ns[:], order_func)
			continue
		}
	}

	a, b, c := ns[0], ns[1], ns[2]
	fmt.println(a,b,c, a*b*c)
}
