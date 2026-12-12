// Generated Code Do Not Modify
// package org.platform.graphics

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const OpenGLImageUtilBase = @import("org/allbinary/image/opengles/OpenGLImageUtilBase.zig").OpenGLImageUtilBase;

pub const OpenGLImageUtil = struct {
    const Self = @This();
    pub const java_name = "org.platform.graphics.OpenGLImageUtil";
    base: OpenGLImageUtilBase = undefined,
    var instance: ?*OpenGLImageUtil = null;

    // Static fields with runtime initializers: call staticInit once at startup
    pub fn staticInit() void {
        instance = OpenGLImageUtil.create();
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
        Inheritance.clinit(OpenGLImageUtilBase);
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
        Inheritance.construct(&this.base, "create", .{});
        Inheritance.bindOverrides(this);
    }
    

    pub fn getInstance() ?*OpenGLImageUtil {
        Self.jclinit();
        return Inheritance.upcast(?*OpenGLImageUtil, Inheritance.upcast(?*OpenGLImageUtil, OpenGLImageUtil.instance));
    }
};

