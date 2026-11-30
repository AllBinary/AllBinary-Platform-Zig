// Generated Code Do Not Modify
// package org.allbinary.device

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const OpenGLESGraphics = @import("org/allbinary/device/OpenGLESGraphics.zig").OpenGLESGraphics;

pub const OpenGLESNullGraphicsFactory = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.device.OpenGLESNullGraphicsFactory";
    var instance: ?*OpenGLESGraphics = null;

    // Static fields with runtime initializers: call staticInit once at startup
    pub fn staticInit() void {
        instance = OpenGLESGraphics.create();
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
    

    pub fn getInstance() ?*OpenGLESGraphics {
        Self.jclinit();
        return Inheritance.upcast(?*OpenGLESGraphics, Inheritance.upcast(?*OpenGLESGraphics, OpenGLESNullGraphicsFactory.instance));
    }
};

