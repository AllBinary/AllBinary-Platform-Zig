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
// package org.allbinary.platform.opengles

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const GL10 = @import("javax/microedition/khronos/opengles/GL10.zig").GL10;
const Image = @import("javax/microedition/lcdui/Image.zig").Image;
const CommonStrings = @import("org/allbinary/string/CommonStrings.zig").CommonStrings;

pub const PlatformTextureBaseFactory = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.platform.opengles.PlatformTextureBaseFactory";
    pub const java_virtual = true;
    jdynamic: ?Object = null,
    commonStrings: ?*CommonStrings = null,
    pub var NULL_PLATFORM_TEXTURE_BASE_FACTORY: ?*PlatformTextureBaseFactory = null;

    // Static fields with runtime initializers: call staticInit once at startup
    pub fn staticInit() void {
        NULL_PLATFORM_TEXTURE_BASE_FACTORY = PlatformTextureBaseFactory.create();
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
        this.commonStrings = Inheritance.upcast(?*CommonStrings, CommonStrings.getInstance());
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
    

    pub fn load(self: *Self, gl: ?*GL10, target: i32, level: i32, image: ?*Image, border: i32, flip: bool) void {
        _ = gl;
        _ = target;
        _ = level;
        _ = image;
        _ = border;
        _ = flip;
        _ = &self;
    }
};

