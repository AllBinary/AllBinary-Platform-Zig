// Generated Code Do Not Modify
// package org.allbinary.graphics.opengles

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const Image = @import("javax/microedition/lcdui/Image.zig").Image;
const Runnable = @import("java/lang/Runnable.zig").Runnable;

pub const OpenGLUtil = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.graphics.opengles.OpenGLUtil";
    pub const java_virtual = true;
    jdynamic: ?Object = null,
    var instance: ?*OpenGLUtil = null;

    // Static fields with runtime initializers: call staticInit once at startup
    pub fn staticInit() void {
        instance = OpenGLUtil.create();
    }

    var jclinit_state: u8 = 0;
    pub fn jclinit() void {
        if (@atomicLoad(u8, &jclinit_state, .acquire) == 2) return;
        Inheritance.classInitEnter();
        if (jclinit_state != 0) {
            Inheritance.classInitExit();
            return;
        }
        jclinit_state = 1;
        defer {
            @atomicStore(u8, &jclinit_state, 2, .release);
            Inheritance.classInitExit();
        }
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
    

    pub fn getInstance() ?*OpenGLUtil {
        Self.jclinit();
        return Inheritance.upcast(?*OpenGLUtil, Inheritance.upcast(?*OpenGLUtil, OpenGLUtil.instance));
    }
    

    pub fn addImage(self: *Self, image: ?*Image) ?*Image {
        _ = &self;
        return Inheritance.upcast(?*Image, image);
    }
    

    pub fn clear(self: *Self) void {
        _ = &self;
    }
    

    pub fn addRunnable(self: *Self, runnable: ?*Runnable) void {
        _ = runnable;
        _ = &self;
    }
};

