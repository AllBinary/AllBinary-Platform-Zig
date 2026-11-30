// Generated Code Do Not Modify
// package java.util

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");

//J2SE to J2ME compatibility
pub const Objects = struct {
    const Self = @This();
    pub const java_name = "java.util.Objects";

    pub fn create() *Self {
        const this = allocator.create(Self) catch unreachable;
        this.* = .{};
        Inheritance.setDynamic(this);
        this.jinit();
        return this;
    }

    pub fn jinit(this: *Self) void {
        _ = &this;
    }
    

    pub fn requireNonNull(value: ?Object) ?Object {
        if (Object.isNull(value)) {
            std.debug.panic("{any}", .{error.NullPointerException});
        } else {
            return Inheritance.upcast(?Object, value);
        }
    }
    

    pub fn requireNonNull2(value: ?Object, message: ?*String) ?Object {
        if (Object.isNull(value)) {
            std.debug.panic("{any}", .{exception: { _ = .{ message }; break :exception error.NullPointerException; }});
        } else {
            return Inheritance.upcast(?Object, value);
        }
    }
};

