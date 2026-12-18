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
// package org.allbinary.graphics

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");

pub const RendererStateFactory = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.graphics.RendererStateFactory";
    pub const java_virtual = true;
    jdynamic: ?Object = null,
    loaded: bool = false,
    surfaceChanged: bool = false,
    var instance: ?*RendererStateFactory = null;

    // Static fields with runtime initializers: call staticInit once at startup
    pub fn staticInit() void {
        instance = RendererStateFactory.create();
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
        this.loaded = false;
        this.surfaceChanged = false;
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
    

    pub fn getInstance() ?*RendererStateFactory {
        Self.jclinit();
        return Inheritance.upcast(?*RendererStateFactory, Inheritance.upcast(?*RendererStateFactory, RendererStateFactory.instance));
    }
    

    pub fn setLoaded(self: *Self, loaded: bool) void {
        self.loaded = loaded;
    }
    

    pub fn isLoaded(self: *Self) bool {
        return self.loaded;
    }
    

    pub fn setSurfaceChanged(self: *Self, initialized: bool) void {
        self.surfaceChanged = initialized;
    }
    

    pub fn isSurfaceChanged(self: *Self) bool {
        return self.surfaceChanged;
    }
};

