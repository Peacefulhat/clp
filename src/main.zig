const std = @import("std");
const compiler = @import("compiler.zig");

pub fn main(init: std.process.Init) void {
    const io = init.io;
    var gpa = std.heap.DebugAllocator(.{}){};
    const allocator = gpa.allocator();

    const cprocess = compiler.compileFile(io, allocator, "test.c", "../test.o", 0);
    std.debug.print("cprocess: {any}\n", .{cprocess});
}
