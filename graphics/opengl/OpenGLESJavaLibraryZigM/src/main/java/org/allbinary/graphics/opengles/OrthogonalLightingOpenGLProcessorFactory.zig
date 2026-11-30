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
// package org.allbinary.graphics.opengles

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const NullOpenGLProcessorFactory = @import("org/allbinary/graphics/opengles/NullOpenGLProcessorFactory.zig").NullOpenGLProcessorFactory;
const OpenGLProcessor = @import("org/allbinary/graphics/opengles/OpenGLProcessor.zig").OpenGLProcessor;

pub const OrthogonalLightingOpenGLProcessorFactory = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.graphics.opengles.OrthogonalLightingOpenGLProcessorFactory";
    sceneLightingOrthogonalModeOpenGLProcessor: ?*OpenGLProcessor = null,
    sceneLightsOrthogonalModeOpenGLProcessor: ?*OpenGLProcessor = null,
    var instance: ?*OrthogonalLightingOpenGLProcessorFactory = null;

    // Static fields with runtime initializers: call staticInit once at startup
    pub fn staticInit() void {
        instance = OrthogonalLightingOpenGLProcessorFactory.create();
    }

    var jclinit_done: bool = false;
    pub fn jclinit() void {
        if (jclinit_done) return;
        jclinit_done = true;
        staticInit();
    }

    fn initFields(this: *Self) void {
        this.sceneLightingOrthogonalModeOpenGLProcessor = Inheritance.upcast(?*OpenGLProcessor, NullOpenGLProcessorFactory.getInstance());
        this.sceneLightsOrthogonalModeOpenGLProcessor = Inheritance.upcast(?*OpenGLProcessor, NullOpenGLProcessorFactory.getInstance());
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
    

    pub fn getInstance() ?*OrthogonalLightingOpenGLProcessorFactory {
        Self.jclinit();
        return Inheritance.upcast(?*OrthogonalLightingOpenGLProcessorFactory, Inheritance.upcast(?*OrthogonalLightingOpenGLProcessorFactory, OrthogonalLightingOpenGLProcessorFactory.instance));
    }
};

