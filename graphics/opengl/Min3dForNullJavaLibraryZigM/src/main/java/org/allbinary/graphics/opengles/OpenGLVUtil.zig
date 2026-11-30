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
const OpenGLVUtilBase = @import("org/allbinary/graphics/opengles/OpenGLVUtilBase.zig").OpenGLVUtilBase;

pub const OpenGLVUtil = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.graphics.opengles.OpenGLVUtil";
    base: OpenGLVUtilBase = undefined,
    var instance: ?*OpenGLVUtil = null;

    // Static fields with runtime initializers: call staticInit once at startup
    pub fn staticInit() void {
        instance = OpenGLVUtil.create();
    }

    var jclinit_done: bool = false;
    pub fn jclinit() void {
        if (jclinit_done) return;
        jclinit_done = true;
        Inheritance.clinit(OpenGLVUtilBase);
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
    

    pub fn getInstance() ?*OpenGLVUtil {
        Self.jclinit();
        return Inheritance.upcast(?*OpenGLVUtil, Inheritance.upcast(?*OpenGLVUtil, OpenGLVUtil.instance));
    }
};

