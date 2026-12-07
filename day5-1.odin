#+feature dynamic-literals

package main

import "core:bytes"
import "core:fmt"
import "core:os"
import "core:strconv"
import "core:strings"

Append :: struct {
	a: int,
}

Multi :: struct {
	a: int,
}

Divide :: struct {
	a: int,
}

Replace :: struct {
	a, b: int,
}

Octal :: struct {}

Remove :: struct {}

Command :: union {
	Append,
	Multi,
	Divide,
	Replace,
	Octal,
	Remove,
}

main :: proc() {
	data := os.read_entire_file("day5.txt", context.allocator) or_else panic("unable to open file")
	str := string(bytes.trim_right_space(data))

	cmds: [dynamic]Command
	for s in strings.split_iterator(&str, " ") {
		switch s[1] {
		case '0' ..= '9':
			if s[2] == ']' {
				append(&cmds, Append{int(s[1] - '0')})
			} else {
				append(&cmds, Replace{int(s[1] - '0'), int(s[4] - '0')})
			}
		case '*':
			append(&cmds, Multi{int(s[2] - '0')})
		case '/':
			append(&cmds, Divide{int(s[2] - '0')})
		case 'o':
			append(&cmds, Octal{})
		case 'b':
			append(&cmds, Remove{})
		case:
			fmt.panicf("unexpected command: %s", s)
		}
	}

	State :: struct {
		sb: strings.Builder,
		n:  int,
	}

	apply_command :: proc(c: Command, st: ^State) {
		switch v in c {
		case Append:
			st.n = (st.n == 0 ? v.a : st.n * 10 + v.a)
		case Multi:
			st.n *= v.a
		case Divide:
			st.n /= v.a
		case Replace:
			strings.builder_reset(&st.sb)
			fmt.sbprintf(&st.sb, "%d", st.n)
			strings.builder_replace_all(
				&st.sb,
				string([]u8{u8(v.a) + '0'}),
				string([]u8{u8(v.b) + '0'}),
			)
			st.n =
				strconv.parse_int(string(st.sb.buf[:]), 10) or_else panic("parse decimal failed")
		case Octal:
			strings.builder_reset(&st.sb)
			s := fmt.sbprintf(&st.sb, "%o", st.n)
			st.n = strconv.parse_int(s, 10) or_else panic("parse octal failed")
		case Remove:
			st.n /= 10
		}
	}

	st := State {
		sb = strings.builder_make(10) or_else panic("create string builder failed"),
		n  = 0,
	}
	st0 := st
	numbers := make(map[int]bool, 10)
	for i in 0 ..< len(cmds) {
		st = st0
		apply_command(cmds[i], &st)
		st1 := st
		numbers[st.n] = true
		for j in 0 ..< len(cmds) {
			st = st1
			apply_command(cmds[j], &st)
			st2 := st
			numbers[st.n] = true
			for k in 0 ..< len(cmds) {
				st = st2
				apply_command(cmds[k], &st)
				numbers[st.n] = true
			}
		}
	}

	sum := 0
	for k in numbers {
		sum += k
	}
	fmt.println(sum)
}
