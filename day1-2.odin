package main

import "core:os"
import "core:fmt"
import "core:bytes"
import "core:strings"
import "core:strconv"
import "core:slice/heap"

set : map[int]int

order_func :: proc(a, b: int) -> bool {
	return set[a] > set[b]
}

main :: proc() {
	data := os.read_entire_file("day1.txt", context.allocator) or_else panic("unable to open file")
	str := string(bytes.trim_right_space(data))

	set  = make(map[int]int, 100)
	for s in strings.split_lines_iterator(&str) {
		n := strconv.atoi(s)
		set[n] += 1
	}

	ds : [dynamic]int
	for k, v in set {
		append(&ds, k)
		heap.push(ds[:], order_func)
	}

	a := ds[0]
	heap.pop(ds[:len(ds)-1], order_func)
	b := ds[0]
	heap.pop(ds[:len(ds)-2], order_func)
	c := ds[0]

	fmt.println(a,b,c, a*b*c)
}
