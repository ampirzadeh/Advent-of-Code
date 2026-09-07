const std = @import("std");
const Allocator = std.mem.Allocator;
const Writer = *std.Io.Writer;

pub fn run(out: Writer, allocator: Allocator, day: u8, input: []const u8) !void {
    const p1 = try part1(allocator, input);
    const p2 = try part2(allocator, input);
    try out.print("Solution for day {d}:\nPart 1: {}\nPart 2: {}\n", .{ day, p1, p2 });
}

pub fn part1(_: Allocator, input: []const u8) !usize {
    var lines = std.mem.splitScalar(u8, input, '\n');

    var stringLiteralLength: usize = 0;
    var escapedStringLength: usize = 0;

    while (lines.next()) |line| {
        if (line.len == 0) continue;

        stringLiteralLength += line.len;

        var i: usize = 0;
        while (i < line.len) {
            switch (line[i]) {
                '"' => {
                    i += 1;
                    continue;
                },
                '\\' => {
                    // an escape sequence always results in one character being added
                    escapedStringLength += 1;

                    // skip ahead
                    i += switch (line[i + 1]) {
                        '\\' => 2,
                        '"' => 2,
                        'x' => 4,
                        else => unreachable,
                    };
                },
                else => {
                    escapedStringLength += 1;
                    i += 1;
                },
            }
        }
    }

    return stringLiteralLength - escapedStringLength;
}

pub fn part2(_: Allocator, input: []const u8) !u16 {
    _ = input;
    return 0;
}
