const std = @import("std");

pub fn build(b: *std.Build) void {
    const target = b.resolveTargetQuery(.{
        .cpu_arch = .wasm32,
        .os_tag = .freestanding,
    });

    _ = b.addModule("typ", .{
        .root_source_file = b.path("src/typ.zig"),
        .target = target,
        .optimize = .small,
    });
}
