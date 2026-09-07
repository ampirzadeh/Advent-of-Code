const std = @import("std");
const Allocator = std.mem.Allocator;
const Writer = *std.Io.Writer;

pub fn run(out: Writer, allocator: Allocator, day: u8, input: []const u8) !void {
    const p1 = try part1(allocator, input);
    const p2 = try part2(allocator, input);
    try out.print("Solution for day {d}:\nPart 1: {d}\nPart 2: {d}\n", .{ day, p1, p2 });
}

pub fn part1(_: Allocator, input: []const u8) !i64 {
    var sum: i64 = 0;
    var num: i64 = 0;
    var is_negative: bool = false;

    for (input) |c| {
        if (c == '\n') break;

        if (c == '-') {
            is_negative = true;
        } else if (c >= '0' and c <= '9') {
            num = num * 10 + (c - '0');
        } else {
            if (is_negative) {
                sum -= num;
            } else {
                sum += num;
            }
            num = 0;
            is_negative = false;
        }
    }

    return sum;
}

pub fn part2(_: Allocator, _: []const u8) !u8 {
    return 0;
}
