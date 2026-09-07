const std = @import("std");
const Allocator = std.mem.Allocator;
const Writer = *std.Io.Writer;

pub fn run(out: Writer, allocator: Allocator, day: u8, input: []const u8) !void {
    const p1 = try part1(allocator, input);
    const p2 = try part2(allocator, input);
    try out.print("Solution for day {d}:\nPart 1: {}\nPart 2: {}\n", .{ day, p1, p2 });
}

const Bracket = enum { Open, Close };

pub fn part1(_: Allocator, input: []const u8) !i32 {
    var currentFloor: i32 = 0;

    for (input) |char| {
        if (char == '(') {
            currentFloor += 1;
        } else if (char == ')') {
            currentFloor -= 1;
        }
    }

    return currentFloor;
}

pub fn part2(_: Allocator, input: []const u8) !usize {
    var currentFloor: i32 = 0;

    for (input, 0..input.len) |char, i| {
        if (char == '(') {
            currentFloor += 1;
        } else if (char == ')') {
            currentFloor -= 1;
        }

        if (currentFloor == -1) {
            return i + 1;
        }
    }

    @panic("Did not enter basement");
}
