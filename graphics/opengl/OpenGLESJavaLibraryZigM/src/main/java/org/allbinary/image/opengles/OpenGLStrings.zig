// Generated Code Do Not Modify
// package org.allbinary.image.opengles

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");

pub const OpenGLStrings = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.image.opengles.OpenGLStrings";
    pub const java_virtual = true;
    jdynamic: ?Object = null,
    GL_ERROR_LABEL: ?*String = null,
    SET: ?*String = null,
    var instance: ?*OpenGLStrings = null;

    // Static fields with runtime initializers: call staticInit once at startup
    pub fn staticInit() void {
        instance = OpenGLStrings.create();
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

    fn initFields(this: *Self) void {
        this.GL_ERROR_LABEL = String.literal("GLError: ");
        this.SET = String.literal("set(GL10)");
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
        this.initFields();
    }
    

    pub fn getInstance() ?*OpenGLStrings {
        Self.jclinit();
        return Inheritance.upcast(?*OpenGLStrings, Inheritance.upcast(?*OpenGLStrings, OpenGLStrings.instance));
    }
};

