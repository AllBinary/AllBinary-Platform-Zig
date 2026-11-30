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
// package javax.microedition.lcdui

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const PlatformImage = @import("javax/microedition/lcdui/PlatformImage.zig").PlatformImage;

//PlatformNullImageJavaLibrary
pub const PostLoadPlatformImage = struct {
    const Self = @This();
    pub const java_name = "javax.microedition.lcdui.PostLoadPlatformImage";
    base: PlatformImage = undefined,
    var instance: ?*PostLoadPlatformImage = null;

    // Static fields with runtime initializers: call staticInit once at startup
    pub fn staticInit() void {
        instance = PostLoadPlatformImage.create();
    }

    var jclinit_done: bool = false;
    pub fn jclinit() void {
        if (jclinit_done) return;
        jclinit_done = true;
        Inheritance.clinit(PlatformImage);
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
    

    pub fn getInstance() ?*PostLoadPlatformImage {
        Self.jclinit();
        return Inheritance.upcast(?*PostLoadPlatformImage, Inheritance.upcast(?*PostLoadPlatformImage, PostLoadPlatformImage.instance));
    }
};

