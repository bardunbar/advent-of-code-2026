package main

import "core:os"
import "core:fmt"
import "core:strings"

WAYPOINT_COUNT :int: 6
WAYPOINTS :[WAYPOINT_COUNT]u8: {'r', 'o', 'y', 'g', 'b', 'v'}

get_current_waypoint_index :: proc(idx: int) -> int {
    return idx % WAYPOINT_COUNT
}

get_waypoint_count_index :: proc(char: u8) -> int {
    switch char {
        case 'r':
            return 0
        case 'o':
            return 5
        case 'y':
            return 4
        case 'g':
            return 3
        case 'b':
            return 2
        case 'v':
            return 1
    }

    fmt.printfln("Encountered invalid character: %[0]v", char)
    return -1
}

main :: proc() {
    data, err := os.read_entire_file("day-2/input.txt", context.allocator)
    if err != nil {
        fmt.printfln("Unable to open file: %[0]v", err)
        return
    }
    defer delete(data, context.allocator)

    program_counts : [WAYPOINT_COUNT]int = {}

    position: int = 0

    waypoints := WAYPOINTS
    for idx in 0..<len(data) {
        tgt := data[idx]

        // Assemble program data for part 2
        waypoint_idx := get_waypoint_count_index(tgt)
        program_counts[waypoint_idx] = program_counts[waypoint_idx] + 1

        // Calculate the jumps for part 1
        position += 1

        for waypoints[get_current_waypoint_index(position)] != tgt {
            position += 1
        }
    }

    fmt.printfln("Part 1 - Program Distance: %[0]d", position)

    position = 0
    // Increments when skipping to the next instruction, represents the inefficient partial jump when first moving to
    // the next command, accumulates across multiple skipped commands until consumed.
    offset := 0
    for instruction_count in program_counts {
        if instruction_count > 0 {
            position += instruction_count * 6 - offset
            offset = 0
        }
        offset += 1
    }

    fmt.printfln("Part 2 - Program Distance: %[0]d", position)
}