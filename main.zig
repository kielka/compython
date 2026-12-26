const std = @import("std");
const builtin = @import("builtin");
const print = std.debug.print;

pub fn compile(code: []const u8) void {
    // lekser -> parser -> ast -> (semantics)? -> IR -> (optmalization)X -> IR to assembly -> (Asm i linker)X
    if (!(comptime builtin.os.tag == .macos)) {
        // code
    }
    _ = code;
}

pub fn main(init: std.process.Init) !void {
    const args = try init.minimal.args.toSlice(init.arena.allocator());

    // example use: ./main main.py > main.asm

    // std.debug.print("passed {d} argumnets\n", .{args.len});
    // for (args, 0..) |arg, i| {
    //     std.debug.print("  args[{d}] = {s}\n", .{ i, arg });
    // }

    if (args.len != 2) std.debug.print("invalid use, try: ./main exmaple.py > example.asm\n", .{});

    print("testing", .{});
}
