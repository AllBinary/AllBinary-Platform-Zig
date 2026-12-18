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
// package org.allbinary.image

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const InputStream = @import("java/io/InputStream.zig").InputStream;
const Image = @import("javax/microedition/lcdui/Image.zig").Image;
const MIDPUtil = @import("org/allbinary/MIDPUtil.zig").MIDPUtil;
const Exception = @import("java/lang/Exception.zig").Exception;

//ImageCacheBaseJavaLibrary - J2ME
pub const ImageFactory = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.image.ImageFactory";
    pub const java_virtual = true;
    jdynamic: ?Object = null,
    var instance: ?*ImageFactory = null;

    // Static fields with runtime initializers: call staticInit once at startup
    pub fn staticInit() void {
        instance = ImageFactory.create();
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
    

    pub fn getInstance() ?*ImageFactory {
        Self.jclinit();
        return Inheritance.upcast(?*ImageFactory, Inheritance.upcast(?*ImageFactory, ImageFactory.instance));
    }
    

    // throws Exception
    pub fn createImageUrl(self: *Self, url: ?*String) ?*Image {
        _ = &self;
        return Inheritance.upcast(?*Image, Inheritance.callStatic(Image, "createImage", .{ url }));
    }
    

    // throws Exception
    pub fn createImage(self: *Self, caller: ?*String, width: i32, height: i32) ?*Image {
        _ = caller;
        _ = &self;
        return Inheritance.upcast(?*Image, Inheritance.call(MIDPUtil.getInstance().?, "createImageWH", .{ width, height }));
    }
    

    // throws Exception
    pub fn createImageFromInputStream2(self: *Self, key: ?Object, inputStream: ?*InputStream) ?*Image {
        _ = key;
        _ = &self;
        const image: ?*Image = Inheritance.upcast(?*Image, Inheritance.call(MIDPUtil.getInstance().?, "createImageFromInputStream", .{ inputStream }));
        return Inheritance.upcast(?*Image, image);
    }
    

    // throws Exception
    pub fn createImageFromInputStream(self: *Self, inputStream: ?*InputStream) ?*Image {
        _ = &self;
        return Inheritance.upcast(?*Image, Inheritance.call(MIDPUtil.getInstance().?, "createImageFromInputStream", .{ inputStream }));
    }
};

