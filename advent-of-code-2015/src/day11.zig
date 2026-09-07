const std = @import("std");
const Allocator = std.mem.Allocator;
const Writer = *std.Io.Writer;

pub fn run(out: Writer, allocator: Allocator, day: u8, input: []const u8) !void {
    const p1 = try part1(allocator, input);
    const p2 = try part2(allocator, input);
    try out.print("Solution for day {d}:\nPart 1: {s}\nPart 2: {s}\n", .{ day, p1, p2 });
    allocator.free(p1);
    allocator.free(p2);
}

fn incrementString(allocator: std.mem.Allocator, num: *std.ArrayList(u8)) !void {
    // add one
    var carry: u8 = 1;

    var i = num.items.len - 1;
    while (i < num.items.len) : (i -%= 1) {
        num.items[i] += carry;
        carry = (num.items[i] - 'a') / 26;
        num.items[i] = (num.items[i] - 'a') % 26 + 'a';
    }

    if (carry > 0) {
        try num.insert(allocator, 0, 'a');
    }
}

fn isValid(num: *std.ArrayList(u8)) bool {
    var containsIncreasingTriple = false;
    var containsOnePair: ?u8 = null;
    var containsTwoPairs = false;

    for (0..num.items.len) |i| {
        if (num.items[i] == 'i' or num.items[i] == 'o' or num.items[i] == 'l') {
            return false;
        }

        if (i <= num.items.len - 2) {
            if (num.items[i] == num.items[i + 1]) {
                if (containsOnePair == null) {
                    containsOnePair = num.items[i];
                } else {
                    if (containsOnePair != num.items[i]) {
                        containsTwoPairs = true;
                    }
                }
            }
        }

        if (i <= num.items.len - 3) {
            if (num.items[i] + 1 == num.items[i + 1] and num.items[i] + 2 == num.items[i + 2]) {
                containsIncreasingTriple = true;
            }
        }
    }

    return containsIncreasingTriple and (containsOnePair != null) and containsTwoPairs;
}

fn nextPassword(allocator: Allocator, start: []const u8) ![]const u8 {
    var a: std.ArrayList(u8) = try .initCapacity(allocator, start.len + 1);
    try a.appendSlice(allocator, start);

    while (true) {
        _ = try incrementString(allocator, &a);
        if (isValid(&a)) break;
    }

    return try a.toOwnedSlice(allocator);
}

pub fn part1(allocator: Allocator, input: []const u8) ![]const u8 {
    const start = std.mem.trim(u8, input, " \r\t\n");
    return nextPassword(allocator, start);
}

pub fn part2(allocator: Allocator, input: []const u8) ![]const u8 {
    const p1 = try part1(allocator, input);
    defer allocator.free(p1);
    return nextPassword(allocator, p1);
}
