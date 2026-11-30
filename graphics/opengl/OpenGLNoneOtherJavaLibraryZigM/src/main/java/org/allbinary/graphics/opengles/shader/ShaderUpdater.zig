// 
// AllBinary Open License Version 1 
// Copyright (c) 2025 AllBinary 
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
// package org.allbinary.graphics.opengles.shader

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const EGLConfig = @import("javax/microedition/khronos/egl/EGLConfig.zig").EGLConfig;
const GL10 = @import("javax/microedition/khronos/opengles/GL10.zig").GL10;
const RendererStrings = @import("org/allbinary/graphics/opengles/renderer/RendererStrings.zig").RendererStrings;
const CommonStrings = @import("org/allbinary/string/CommonStrings.zig").CommonStrings;

pub const ShaderUpdater = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.graphics.opengles.shader.ShaderUpdater";
    commonStrings: ?*CommonStrings = null,
    rendererStrings: ?*RendererStrings = null,
    var instance: ?*ShaderUpdater = null;

    // Static fields with runtime initializers: call staticInit once at startup
    pub fn staticInit() void {
        instance = ShaderUpdater.create();
    }

    var jclinit_done: bool = false;
    pub fn jclinit() void {
        if (jclinit_done) return;
        jclinit_done = true;
        staticInit();
    }

    fn initFields(this: *Self) void {
        this.commonStrings = Inheritance.upcast(?*CommonStrings, CommonStrings.getInstance());
        this.rendererStrings = Inheritance.upcast(?*RendererStrings, RendererStrings.getInstance());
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
    

    pub fn getInstance() ?*ShaderUpdater {
        Self.jclinit();
        return Inheritance.upcast(?*ShaderUpdater, Inheritance.upcast(?*ShaderUpdater, ShaderUpdater.instance));
    }
    

    pub fn onSurfaceCreated(self: *Self, gl: ?*GL10, eglConfig: ?*EGLConfig) void {
        _ = gl;
        _ = eglConfig;
        _ = &self;
    }
};

