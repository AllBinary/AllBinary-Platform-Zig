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
// package org.allbinary.emulator.device

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const GL10 = @import("javax/microedition/khronos/opengles/GL10.zig").GL10;
const Image = @import("javax/microedition/lcdui/Image.zig").Image;
const BasicColor = @import("org/allbinary/graphics/color/BasicColor.zig").BasicColor;
const OpenGLESImage = @import("org/allbinary/image/opengles/OpenGLESImage.zig").OpenGLESImage;
const TrueTypeFontUtilBase = @import("org/allbinary/emulator/device/TrueTypeFontUtilBase.zig").TrueTypeFontUtilBase;
const RuntimeException = @import("java/lang/RuntimeException.zig").RuntimeException;

pub const TrueTypeFontUtil = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.emulator.device.TrueTypeFontUtil";
    base: TrueTypeFontUtilBase = undefined,
    fontImage: ?*OpenGLESImage = null,
    var instance: ?*TrueTypeFontUtil = null;

    // Static fields with runtime initializers: call staticInit once at startup
    pub fn staticInit() void {
        instance = TrueTypeFontUtil.create();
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
        Inheritance.clinit(TrueTypeFontUtilBase);
        staticInit();
    }

    fn initFields(this: *Self) void {
        this.fontImage = Inheritance.upcast(?*OpenGLESImage, (jclinit_N65828: { Inheritance.clinit(OpenGLESImage); break :jclinit_N65828 Inheritance.Declaring(OpenGLESImage, "NULL_OPENGL_IMAGE").NULL_OPENGL_IMAGE; }));
    }
    

    pub fn getInstance() ?*TrueTypeFontUtil {
        Self.jclinit();
        return Inheritance.upcast(?*TrueTypeFontUtil, Inheritance.upcast(?*TrueTypeFontUtil, TrueTypeFontUtil.instance));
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
        Inheritance.construct(&this.base, "create1", .{ 1 });
        this.initFields();
        Inheritance.bindOverrides(this);
    }
    

    pub fn getAsTextureSize(self: *Self, textureSize: i32) i32 {
        _ = textureSize;
        _ = &self;
        std.debug.panic("{any}", .{error.RuntimeException});
    }
    

    pub fn getCellSize(self: *Self, cellSize: i32) i32 {
        _ = cellSize;
        _ = &self;
        std.debug.panic("{any}", .{error.RuntimeException});
    }
    

    pub fn getFontBitmap(self: *Self, filename: ?*String, fontSize: i32, cellSize: i32, basicColor: ?*BasicColor) ?*Image {
        _ = filename;
        _ = fontSize;
        _ = cellSize;
        _ = basicColor;
        _ = &self;
        std.debug.panic("{any}", .{error.RuntimeException});
    }
    

    pub fn saveFontAtlasAsFile(self: *Self) void {
        _ = &self;
    }
    

    pub fn getFontBitmapGL(self: *Self, gl: ?*GL10, filename: ?*String, cellSize: i32, basicColor: ?*BasicColor) ?*Image {
        _ = gl;
        _ = filename;
        _ = cellSize;
        _ = basicColor;
        _ = &self;
        std.debug.panic("{any}", .{error.RuntimeException});
    }
    

    pub fn getFontWidths(self: *Self, filename: ?*String, fontSize: i32) []i32 {
        _ = filename;
        _ = fontSize;
        _ = &self;
        std.debug.panic("{any}", .{error.RuntimeException});
    }
};

