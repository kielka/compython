const std = @import("std");
const builtin = @import("builtin");
const print = std.debug.print;

// lekser -> parser -> ast -> (semantics)? -> IR -> (optmalization)X -> IR to assembly -> (Asm i linker)X

const Kind = enum {
    number,
    name,
    plus,
    minus,
    times,
    divide,
    modulo,
    l_par,
    r_par,
    assign,
    nl,
    end,
};

const Token = struct {
    kind: Kind,
    text: []const u8,
};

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
        if (start == self.code.len) return .{ .kind = .end, .text = "" };
        self.pos += 1;

        const kind: Kind = switch (self.code[start]) {
            '0'...'9' => blk: {
                while (std.ascii.isDigit(self.curr())) self.pos += 1;
                break :blk .number;
            },
            'a'...'z', 'A'...'Z', '_' => blk: {
                while (std.ascii.isAlphanumeric(self.curr()) or self.curr() == '_') {
                    self.pos += 1;
                }
                break :blk .name;
            },
            // OP: [-+*%()=]
            '+' => .plus,
            '-' => .minus,
            '*' => .times,
            // no int division because of "cannot switch on strings"
            '/' => .divide,
            '%' => .modulo,
            '(' => .l_par,
            ')' => .r_par,
            '=' => .assign,
            // NL
            '\n' => .nl,
            else => return error.UnknownCharacter,
        };
        return .{ .kind = kind, .text = self.code[start..self.pos] };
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

    var lexer = Lexer{ .code = "wynik = a + 12 // b # comment" };

    while (true) {
        const t = try lexer.next();
        print("{s}: {s}\n", .{ @tagName(t.kind), t.text });
        if (t.kind == .end) break;
    }
}
