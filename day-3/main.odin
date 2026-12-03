package main

import "core:os"
import "core:fmt"
import "core:strings"

row_count: int = 0
column_count: int = 0

plot_set :: proc(plot: ^[dynamic]bool, x, y: int, v: bool) {
    if x < 0 || x >= column_count || y < 0 || y >= row_count {
        fmt.printfln("Error - Bad Index (%[0]d, %[1]d)", x, y)
    }

    plot[column_count * y + x] = v
}

plot_get :: proc(plot: [dynamic]bool, x, y: int) -> bool {
    if x < 0 || x >= column_count || y < 0 || y >= row_count {
        fmt.printfln("Error - Bad Index (%[0]d, %[1]d)", x, y)
        return false
    }

    return plot[column_count * y + x]
}

search_for_square :: proc(plot: [dynamic]bool, x, y: int) -> int {
    found_squares := 0

    for nx in x+1..<column_count {
        delta := nx - x
        ny := y + delta
        if ny >= row_count {
            break
        }

        if plot_get(plot, nx, y) && plot_get(plot, x, ny) && plot_get(plot, nx, ny) {
            found_squares += 1
        }
    }

    return found_squares
}

main :: proc() {
    data: []u8 = {}
    err: os.Error = {}

    data, err = os.read_entire_file("day-3/input.txt", context.allocator)
    if err != nil {
        fmt.printfln("Unable to open file: %[0]v", err)
        return
    }
    defer delete(data, context.allocator)

    fmt.println("Input ingested, parsing to data structure.")

    lines: []string = {}
    lines, err = strings.split_lines(string(data))
    if err != nil {
        fmt.printfln("Unable to split lines: %[0]v", err)
    }
    defer delete(lines)

    row_count = len(lines)
    column_count = len(lines[0])

    plot: [dynamic]bool
    resize(&plot, row_count * column_count)
    defer delete(plot)

    for line, y in lines {
        for c, x in line {
            plot_set(&plot, x, y, c == '#')
        }
    }

    fmt.println("Data structure assembled, executing search.")
    found_squares := 0
    for x in 0..<column_count - 1 {
        for y in 0..<row_count - 1 {
            if plot_get(plot, x, y) {
                found_squares += search_for_square(plot, x, y)
            }
        }
    }

    fmt.printfln("Found %[0]d squares.", found_squares)
}


