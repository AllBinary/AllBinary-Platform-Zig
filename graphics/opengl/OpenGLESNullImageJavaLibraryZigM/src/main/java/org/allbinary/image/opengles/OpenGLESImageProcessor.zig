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

pub const OpenGLESImageProcessor = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.image.opengles.OpenGLESImageProcessor";
    pub const java_virtual = true;
    jdynamic: ?Object = null,
    var instance: ?*OpenGLESImageProcessor = null;

    // Static fields with runtime initializers: call staticInit once at startup
    pub fn staticInit() void {
        instance = OpenGLESImageProcessor.create();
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
    

    pub fn getInstance() ?*OpenGLESImageProcessor {
        Self.jclinit();
        return Inheritance.upcast(?*OpenGLESImageProcessor, Inheritance.upcast(?*OpenGLESImageProcessor, OpenGLESImageProcessor.instance));
    }
    

    pub fn translate(self: *Self, gl: ?*GL10, translateX: f32, translateY: f32) void {
        _ = gl;
        _ = translateX;
        _ = translateY;
        _ = &self;
    }
    

    pub fn rotate(self: *Self, gl: ?*GL10, angle: f32) void {
        _ = gl;
        _ = angle;
        _ = &self;
    }
    

    pub fn scale(self: *Self, gl: ?*GL10, scaleX: f32, scaleY: f32) void {
        _ = gl;
        _ = scaleX;
        _ = scaleY;
        _ = &self;
    }
    

    pub fn colorMask(self: *Self, gl: ?*GL10, red: f32, green: f32, blue: f32, alpha: f32) void {
        _ = gl;
        _ = red;
        _ = green;
        _ = blue;
        _ = alpha;
        _ = &self;
    }
};

