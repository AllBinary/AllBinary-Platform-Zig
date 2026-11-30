// Generated Code Do Not Modify
// package org.allbinary.graph

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");

pub const E = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.graph.E";
    var e: ?*E = null;

    // Static fields with runtime initializers: call staticInit once at startup
    pub fn staticInit() void {
        e = E.create();
    }

    var jclinit_done: bool = false;
    pub fn jclinit() void {
        if (jclinit_done) return;
        jclinit_done = true;
        staticInit();
    }

    pub fn create() *Self {
        Self.jclinit();
        const this = allocator.create(Self) catch unreachable;
        this.* = .{};
        Inheritance.setDynamic(this);
        this.jinit();
        return this;
    }

    pub fn jinit(this: *Self) void {
        _ = &this;
    }
    

    pub fn newInstance(self: *Self) ?*E {
        _ = &self;
        return Inheritance.upcast(?*E, Inheritance.upcast(?*E, E.e));
    }
};

