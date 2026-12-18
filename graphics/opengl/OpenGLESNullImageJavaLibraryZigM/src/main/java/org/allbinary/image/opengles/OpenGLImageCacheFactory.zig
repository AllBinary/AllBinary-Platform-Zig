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
// package org.allbinary.image.opengles

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const ImageCache = @import("org/allbinary/image/ImageCache.zig").ImageCache;

//OpenGLESNullImageJavaLibrary
pub const OpenGLImageCacheFactory = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.image.opengles.OpenGLImageCacheFactory";
    pub const java_virtual = true;
    jdynamic: ?Object = null,
    var IMAGE_CACHE: ?*ImageCache = null;

    // Static fields with runtime initializers: call staticInit once at startup
    pub fn staticInit() void {
        IMAGE_CACHE = Inheritance.upcast(?*ImageCache, (jclinit_N65631: { Inheritance.clinit(ImageCache); break :jclinit_N65631 Inheritance.Declaring(ImageCache, "NULL_IMAGE_CACHE").NULL_IMAGE_CACHE; }));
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
    

    pub fn getInstance() ?*ImageCache {
        Self.jclinit();
        return Inheritance.upcast(?*ImageCache, Inheritance.upcast(?*ImageCache, OpenGLImageCacheFactory.IMAGE_CACHE));
    }
    

    pub fn init() void {
        Self.jclinit();
        if (Object.isNull(OpenGLImageCacheFactory.IMAGE_CACHE)) {
        }
    }
};

