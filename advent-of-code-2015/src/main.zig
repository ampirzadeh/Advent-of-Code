const std = @import("std");
const Io = std.Io;

const root = @import("root.zig");
const helpText = root.helpText;

pub fn main(init: std.process.Init) !void {
    const io = init.io;
    var gpa: std.heap.DebugAllocator(.{}) = .init;
    const allocator = gpa.allocator();
    defer {
        const deinit_status = gpa.deinit();
        //fail test; can't try in defer as defer is executed after we return
        if (deinit_status == .leak) {
            @panic("boo");
        }
    }

    var stdout_file_writer: Io.File.Writer = .init(.stdout(), io, &.{});
    const stdout = &stdout_file_writer.interface;

    var stderr_file_writer: Io.File.Writer = .init(.stderr(), io, &.{});
    const stderr = &stderr_file_writer.interface;

    const args = try init.minimal.args.toSlice(allocator);
    defer allocator.free(args);

    if (args.len < 2 or args.len > 2) {
        try stdout.print(helpText, .{});
        return;
    }

    const firstArg = args[1];

    if (std.mem.containsAtLeast(u8, firstArg, 1, "help")) {
        try stdout.print(helpText, .{});
        return;
    }

    const day = std.fmt.parseInt(u8, firstArg, 10) catch {
        try stderr.print("Invalid <day> provided. See help for usage.", .{});
        return;
    };

    const input_path = try std.fmt.allocPrint(allocator, "inputs/day{d}.txt", .{day});
    defer allocator.free(input_path);

    const content = try Io.Dir.cwd().readFileAlloc(io, input_path, allocator, .unlimited);
    defer allocator.free(content);

    switch (day) {
        1 => try @import("day1.zig").run(stdout, allocator, day, content),
        2 => try @import("day2.zig").run(stdout, allocator, day, content),
        4 => try @import("day4.zig").run(stdout, allocator, day, content),
        5 => try @import("day5.zig").run(stdout, allocator, day, content),
        6 => try @import("day6.zig").run(stdout, allocator, day, content),
        7 => try @import("day7.zig").run(stdout, allocator, day, content),
        8 => try @import("day8.zig").run(stdout, allocator, day, content),
        9 => try @import("day9.zig").run(stdout, allocator, day, content),
        10 => try @import("day10.zig").run(stdout, allocator, day, content),
        11 => try @import("day11.zig").run(stdout, allocator, day, content),
        12 => try @import("day12.zig").run(stdout, allocator, day, content),
        else => {
            try stderr.print("Day {d} is not implemented.\n", .{day});
        },
    }
}
