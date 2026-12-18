//
// AllBinary Open License Version 1
// Copyright (c) 2011 AllBinary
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
// package org.allbinary.image

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const GL = @import("javax/microedition/khronos/opengles/GL.zig").GL;
const Graphics = @import("javax/microedition/lcdui/Graphics.zig").Graphics;
const Image = @import("javax/microedition/lcdui/Image.zig").Image;

pub const PreResourceImageUtil = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.image.PreResourceImageUtil";
    pub const java_virtual = true;
    jdynamic: ?Object = null,
    var instance: ?*PreResourceImageUtil = null;

    // Static fields with runtime initializers: call staticInit once at startup
    pub fn staticInit() void {
        instance = PreResourceImageUtil.create();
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
    

    pub fn getInstance() ?*PreResourceImageUtil {
        Self.jclinit();
        return Inheritance.upcast(?*PreResourceImageUtil, Inheritance.upcast(?*PreResourceImageUtil, PreResourceImageUtil.instance));
    }
    

    pub fn encapsulate(self: *Self, image: ?*Image) ?*Image {
        _ = &self;
        return Inheritance.upcast(?*Image, image);
    }
    

    pub fn updateGL(self: *Self, gl: ?*GL, image: ?*Image) void {
        _ = gl;
        _ = image;
        _ = &self;
    }
    

    pub fn update(self: *Self, graphics: ?*Graphics, image: ?*Image) void {
        _ = graphics;
        _ = image;
        _ = &self;
    }
};

