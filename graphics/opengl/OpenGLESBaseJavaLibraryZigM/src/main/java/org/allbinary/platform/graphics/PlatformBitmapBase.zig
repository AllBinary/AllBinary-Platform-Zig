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
// package org.allbinary.platform.graphics

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const Image = @import("javax/microedition/lcdui/Image.zig").Image;
const NullImage = @import("javax/microedition/lcdui/NullImage.zig").NullImage;
const BasicColor = @import("org/allbinary/graphics/color/BasicColor.zig").BasicColor;
const BasicColorFactory = @import("org/allbinary/graphics/color/BasicColorFactory.zig").BasicColorFactory;

pub const PlatformBitmapBase = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.platform.graphics.PlatformBitmapBase";
    pub const java_virtual = true;
    jdynamic: ?Object = null,
    alpha: i32 = 0,
    basicColor: ?*BasicColor = null,
    pub var NULL_PLATFORM_BITMAP_BASE: ?*PlatformBitmapBase = null;

    // Static fields with runtime initializers: call staticInit once at startup
    pub fn staticInit() void {
        NULL_PLATFORM_BITMAP_BASE = PlatformBitmapBase.create();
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
        this.alpha = 255;
        this.basicColor = Inheritance.upcast(?*BasicColor, Inheritance.fieldPointer(BasicColorFactory.getInstance().?, "NULL_COLOR").*);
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
    

    pub fn getWidth(self: *Self) i32 {
        _ = &self;
        return 0;
    }
    

    pub fn getHeight(self: *Self) i32 {
        _ = &self;
        return 0;
    }
    

    pub fn getImage(self: *Self) ?*Image {
        _ = &self;
        return Inheritance.upcast(?*Image, Inheritance.upcast(?*Image, (jclinit_N65910: { Inheritance.clinit(NullImage); break :jclinit_N65910 Inheritance.Declaring(NullImage, "NULL_IMAGE").NULL_IMAGE; })));
    }
};

