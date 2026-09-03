const std = @import("std");
const SolutionRunner = @import("root.zig").SolutionRunner;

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

pub fn part1(sr: SolutionRunner, input: []const u8) !u8 {
    var a: std.ArrayList(u8) = try .initCapacity(sr.allocator, input.len + 1);
    defer a.deinit(sr.allocator);

    for (input) |c| if (c != '\n')
        try a.append(sr.allocator, c);

    while (isValid(&a) == false) {
        _ = try incrementString(sr.allocator, &a);
    }

    std.debug.print("{s} \n", .{a.items});

    return 0;
}

pub fn part2(sr: SolutionRunner, input: []const u8) !usize {
    _ = input;
    _ = sr;
    return 0;
}
