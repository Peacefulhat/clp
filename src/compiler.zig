const std = @import("std");

const CompileProcess = struct {
    // flags are used to tell compiler how to compile a file.
    const CompileProcessInputFile = struct {
        fp: std.Io.File,
        abs_path: ?[]const u8,
    };
    flags: u8,
    outfile: std.Io.File,
    cfile: CompileProcessInputFile,
};
pub fn compileProcessCreate(io: std.Io, allocator: std.mem.Allocator, input_file_name: []const u8, output_file_name: []const u8, flags: u8) ?*CompileProcess {
    const opened_input_file = std.Io.Dir.cwd().openFile(io, input_file_name, .{ .mode = .read_only });
    errdefer (opened_input_file.close(io));

    // output file name exits.
    if (output_file_name.len <= 0) {
        return null;
    }
    const opened_output_file = std.Io.Dir.cwd().createFile(io, output_file_name, .{ .truncate = true });

    errdefer (opened_output_file.close(io));
    // Set up a buffered reader
    //    var read_buf: [1024]u8 = undefined;
    //    var file_reader = file.reader(io, &read_buf);
    //    const reader = &file_reader.interface;
    //
    //    // Read chunks until EOF
    //    while (true) {
    //        var chunk: [256]u8 = undefined;
    //        const n = try reader.readSliceShort(&chunk);
    //        if (n == 0) break;
    //        std.debug.print("{s}", .{chunk[0..n]});
    //    }

    const process = allocator.create(CompileProcess) catch null;
    errdefer (process);
    process.?.flags = flags;
    process.?.cfile.fp = opened_input_file catch unreachable;
    process.?.cfile.abs_path = null;
    process.?.outfile = opened_output_file catch unreachable;
    return (process);
}

const CompileFileError = enum {
    COMPILER_FILE_COMPILED_OK,
    COMPILER_FAILED_WITH_ERRORS,
};

pub fn compileFile(io: std.Io, allocator: std.mem.Allocator, input_file_name: []const u8, output_file_name: []const u8, flags: u8) CompileFileError {
    const process: ?*CompileProcess = compileProcessCreate(io, allocator, input_file_name, output_file_name, flags);
    if (process == null) {
        return (.COMPILER_FAILED_WITH_ERRORS);
    }
    // perform lexical analyisis.
    // perform parsing.
    return (.COMPILER_FILE_COMPILED_OK);
}
