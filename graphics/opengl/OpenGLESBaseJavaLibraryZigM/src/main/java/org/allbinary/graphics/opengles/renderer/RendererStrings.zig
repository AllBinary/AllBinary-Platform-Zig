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
// package org.allbinary.graphics.opengles.renderer

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");

pub const RendererStrings = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.graphics.opengles.renderer.RendererStrings";
    pub const java_virtual = true;
    jdynamic: ?Object = null,
    ON_SURFACE_CREATED: ?*String = null,
    ON_SURFACE_CHANGED: ?*String = null,
    ON_DRAW_FRAME: ?*String = null,
    ON_DRAW_FRAME_THREED: ?*String = null,
    ON_DRAW_FRAME_2D: ?*String = null,
    var instance: ?*RendererStrings = null;

    // Static fields with runtime initializers: call staticInit once at startup
    pub fn staticInit() void {
        instance = RendererStrings.create();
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
        this.ON_SURFACE_CREATED = String.literal("onSurfaceCreated");
        this.ON_SURFACE_CHANGED = String.literal("onSurfaceChanged");
        this.ON_DRAW_FRAME = String.literal("onDrawFrame");
        this.ON_DRAW_FRAME_THREED = String.literal("onDrawFrameThreed");
        this.ON_DRAW_FRAME_2D = String.literal("onDrawFrame2d");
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
    

    pub fn getInstance() ?*RendererStrings {
        Self.jclinit();
        return Inheritance.upcast(?*RendererStrings, Inheritance.upcast(?*RendererStrings, RendererStrings.instance));
    }
};

