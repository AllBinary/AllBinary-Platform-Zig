// Generated Code Do Not Modify
// package org.platform.opengl

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const GL10 = @import("javax/microedition/khronos/opengles/GL10.zig").GL10;
const Image = @import("javax/microedition/lcdui/Image.zig").Image;
const PlatformTextureBaseFactory = @import("org/allbinary/platform/opengles/PlatformTextureBaseFactory.zig").PlatformTextureBaseFactory;
const OpenGLGLUUtils = @import("org/platform/opengl/OpenGLGLUUtils.zig").OpenGLGLUUtils;
const RuntimeException = @import("java/lang/RuntimeException.zig").RuntimeException;

pub const OpenGLTextureFactory = struct {
    const Self = @This();
    pub const java_name = "org.platform.opengl.OpenGLTextureFactory";
    base: PlatformTextureBaseFactory = undefined,
    gluUtils: ?*OpenGLGLUUtils = null,
    var instance: ?*OpenGLTextureFactory = null;

    // Static fields with runtime initializers: call staticInit once at startup
    pub fn staticInit() void {
        instance = OpenGLTextureFactory.create();
    }

    var jclinit_done: bool = false;
    pub fn jclinit() void {
        if (jclinit_done) return;
        jclinit_done = true;
        Inheritance.clinit(PlatformTextureBaseFactory);
        staticInit();
    }

    fn initFields(this: *Self) void {
        this.gluUtils = Inheritance.upcast(?*OpenGLGLUUtils, OpenGLGLUUtils.getInstance());
    }
    

    pub fn getInstance() ?*OpenGLTextureFactory {
        Self.jclinit();
        return Inheritance.upcast(?*OpenGLTextureFactory, Inheritance.upcast(?*OpenGLTextureFactory, OpenGLTextureFactory.instance));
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
        this.initFields();
        Inheritance.bindOverrides(this);
    }
    

    pub fn load(self: *Self, gl: ?*GL10, target: i32, level: i32, image: ?*Image, border: i32, flip: bool) void {
        _ = gl;
        _ = target;
        _ = level;
        _ = image;
        _ = border;
        _ = flip;
        _ = &self;
        std.debug.panic("{any}", .{error.RuntimeException});
    }
};

