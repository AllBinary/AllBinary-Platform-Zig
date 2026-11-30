// Generated Code Do Not Modify
// package org.apache.xmlrpc

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const Exception = @import("java/lang/Exception.zig").Exception;

pub const XmlRpcException = struct {
    const Self = @This();
    pub const java_name = "org.apache.xmlrpc.XmlRpcException";
    base: Exception = undefined,
    

    pub fn create2(code: i32, message: ?*String) *Self {
        const this = allocator.create(Self) catch unreachable;
        this.* = .{};
        Inheritance.setDynamic(this);
        this.jinit2(code, message);
        return this;
    }

    pub fn jinit2(this: *Self, code: i32, message: ?*String) void {
        _ = &this;
        _ = code;
        Inheritance.construct(&this.base, "create1", .{ message });
        Inheritance.bindOverrides(this);
    }
};

