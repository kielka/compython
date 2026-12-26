const std = @import("std");
const builtin = @import("builtin");
const print = std.debug.print;

// lekser -> parser -> ast -> (semantics)? -> IR -> (optmalization)X -> IR to assembly -> (Asm i linker)X

const Lexer = struct {
    code: []const u8,
    pos: usize = 0,

    fn curr(self: *const Lexer) u8 {
        return if (self.pos < self.code.len) self.code[self.pos] else 0;
    }

    fn next(self: *Lexer) !Token {
        while (true) {
            switch (self.curr()) {
                ' ', '\t' => self.pos += 1,
                '#' => {
                    while (self.pos < self.code.len and self.code[self.pos] != '\n') {
                        self.pos += 1;
                    }
                },
                else => break,
            }
        }
        const start = self.pos;
    }
};

pub fn compile(code: []const u8) void {
    if (!(comptime builtin.os.tag == .macos)) {
        // code
    }
    _ = code;
}

pub fn main(init: std.process.Init) !void {
    const args = try init.minimal.args.toSlice(init.arena.allocator());

    // example use: ./main main.py > main.asm

    if (args.len != 2) std.debug.print("invalid use, try: ./main exmaple.py > example.asm\n", .{});

    print("testing", .{});
}
