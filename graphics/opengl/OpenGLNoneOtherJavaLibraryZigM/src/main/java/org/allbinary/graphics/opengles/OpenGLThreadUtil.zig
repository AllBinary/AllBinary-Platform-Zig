// Generated Code Do Not Modify
// package org.allbinary.graphics.opengles

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");

pub const OpenGLThreadUtil = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.graphics.opengles.OpenGLThreadUtil";
    var instance: ?*OpenGLThreadUtil = null;

    // Static fields with runtime initializers: call staticInit once at startup
    pub fn staticInit() void {
        instance = OpenGLThreadUtil.create();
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
    

    pub fn getInstance() ?*OpenGLThreadUtil {
        Self.jclinit();
        return Inheritance.upcast(?*OpenGLThreadUtil, Inheritance.upcast(?*OpenGLThreadUtil, OpenGLThreadUtil.instance));
    }
    

    pub fn set(self: *Self, glSurfaceView: ?Object) void {
        _ = glSurfaceView;
        _ = &self;
    }
    

    pub fn onPause(self: *Self) void {
        _ = &self;
    }
    

    pub fn onResume(self: *Self) void {
        _ = &self;
    }
};

