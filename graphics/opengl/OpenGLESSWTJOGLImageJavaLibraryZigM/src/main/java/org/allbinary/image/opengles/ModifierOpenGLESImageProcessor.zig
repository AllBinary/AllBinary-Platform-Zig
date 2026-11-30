// 
// AllBinary Open License Version 1 
// Copyright (c) 2022 AllBinary 
//  
// By agreeing to this license you and any business entity you represent are 
// legally bound to the AllBinary Open License Version 1 legal agreement. 
//  
// You may obtain the AllBinary Open License Version 1 legal agreement from 
// AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
//  
// Created By: Travis Berthelot 
//   
// Generated Code Do Not Modify
// package org.allbinary.image.opengles

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const GL10 = @import("javax/microedition/khronos/opengles/GL10.zig").GL10;
const OpenGLESImageProcessor = @import("org/allbinary/image/opengles/OpenGLESImageProcessor.zig").OpenGLESImageProcessor;

pub const ModifierOpenGLESImageProcessor = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.image.opengles.ModifierOpenGLESImageProcessor";
    base: OpenGLESImageProcessor = undefined,
    var instanceC: ?*ModifierOpenGLESImageProcessor = null;

    // Static fields with runtime initializers: call staticInit once at startup
    pub fn staticInit() void {
        instanceC = ModifierOpenGLESImageProcessor.create();
    }

    var jclinit_done: bool = false;
    pub fn jclinit() void {
        if (jclinit_done) return;
        jclinit_done = true;
        Inheritance.clinit(OpenGLESImageProcessor);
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
    

    pub fn getInstance() ?*ModifierOpenGLESImageProcessor {
        Self.jclinit();
        return Inheritance.upcast(?*ModifierOpenGLESImageProcessor, Inheritance.upcast(?*ModifierOpenGLESImageProcessor, ModifierOpenGLESImageProcessor.instanceC));
    }
    

    pub fn colorMask(self: *Self, gl: ?*GL10, red: f32, green: f32, blue: f32, alpha: f32) void {
        _ = &self;
        _ = Inheritance.call(gl.?, "glColor4f", .{ red, green, blue, alpha });
    }
};

