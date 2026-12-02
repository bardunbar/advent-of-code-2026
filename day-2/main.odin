package main

import "core:os"
import "core:fmt"
import "core:strings"

WAYPOINT_COUNT :int: 6
WAYPOINTS :[WAYPOINT_COUNT]u8: {'r', 'o', 'y', 'g', 'b', 'v'}

get_current_waypoint_index :: proc(idx: int) -> int {
    return idx % WAYPOINT_COUNT
}

main :: proc() {
    data, err := os.read_entire_file("day-2/input.txt", context.allocator)
    if err != nil {
        fmt.printfln("Unable to open file: %[0]v", err)
        return
    }
    defer delete(data, context.allocator)

    position: int = 0
    pc: int = 0

    waypoints := WAYPOINTS
    for idx in 0..<len(data) {
        tgt := data[idx]
        position += 1
//        fmt.printfln("Current program step: %[0]v, Current waypoint: %[1]v", tgt, waypoints[get_current_waypoint_index(position)])

        for waypoints[get_current_waypoint_index(position)] != tgt {
            position += 1
//            fmt.printfln("Current program step: %[0]v, Current waypoint: %[1]v", tgt, waypoints[get_current_waypoint_index(position)])
        }
    }

    fmt.printfln("Program Distance: %[0]d", position)
}