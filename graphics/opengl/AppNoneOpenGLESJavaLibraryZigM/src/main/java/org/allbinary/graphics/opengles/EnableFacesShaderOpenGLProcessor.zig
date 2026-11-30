// Generated Code Do Not Modify
// package org.allbinary.graphics.opengles

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const GL10 = @import("javax/microedition/khronos/opengles/GL10.zig").GL10;
const ObjectThreedOpenGLProcessor = @import("org/allbinary/graphics/threed/min3d/renderer/processor/ObjectThreedOpenGLProcessor.zig").ObjectThreedOpenGLProcessor;

pub const EnableFacesShaderOpenGLProcessor = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.graphics.opengles.EnableFacesShaderOpenGLProcessor";
    base: ObjectThreedOpenGLProcessor = undefined,
    var instance: ?*EnableFacesShaderOpenGLProcessor = null;

    // Static fields with runtime initializers: call staticInit once at startup
    pub fn staticInit() void {
        instance = EnableFacesShaderOpenGLProcessor.create();
    }

    var jclinit_done: bool = false;
    pub fn jclinit() void {
        if (jclinit_done) return;
        jclinit_done = true;
        Inheritance.clinit(ObjectThreedOpenGLProcessor);
        staticInit();
    }
    

    pub fn getInstance() ?*EnableFacesShaderOpenGLProcessor {
        Self.jclinit();
        return Inheritance.upcast(?*EnableFacesShaderOpenGLProcessor, Inheritance.upcast(?*EnableFacesShaderOpenGLProcessor, EnableFacesShaderOpenGLProcessor.instance));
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
    

    pub fn process(self: *Self, gl: ?*GL10, anyType: ?Object) void {
        _ = gl;
        _ = anyType;
        _ = &self;
    }
};

