package main

import "core:os"
import "core:strings"
import "core:fmt"
import "core:strconv"
import "core:reflect"
import "core:slice"

main :: proc() {
    data, err := os.read_entire_file("day-1/input.txt", context.allocator)
    if err != nil {
        fmt.println(err)
        return
    }
    defer delete(data, context.allocator)

    occurrences := make(map[int]int)
    defer delete(occurrences)

    {
        it := string(data)
        for line in strings.split_lines_iterator(&it) {
            id, ok := strconv.parse_int(line)
            if !ok do continue

            elem := occurrences[id]
            occurrences[id] = elem + 1
        }
    }

    it := 0
    for k, v in reflect.iterate_map(&occurrences, &it) {
        fmt.printfln("%[0]d - %[1]d", k, v)
    }

    entries, e := slice.map_entries(occurrences)
    defer delete(entries)
    slice.reverse_sort_by(entries, sort_entries)

    fmt.printf("1st - %[0]d\n2nd - %[1]d\n3rd - %[2]d\n", entries[0].key, entries[1].key, entries[2].key)

    fmt.println(entries[0].key * entries[1].key * entries[2].key)
}

sort_entries :: proc(lhs, rhs: slice.Map_Entry(int, int)) -> bool {
    return lhs.value < rhs.value
}