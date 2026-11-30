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
// package org.allbinary.game.gd.resource

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");

pub const GDLazyResources = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.game.gd.resource.GDLazyResources";
    imageResourceWidthArray: []i32 = &.{},
    imageResourceHeightArray: []i32 = &.{},
    requiredResourcesBeforeLoadingArray: []?*String = &.{},
    var instance: ?*GDLazyResources = null;

    // Static fields with runtime initializers: call staticInit once at startup
    pub fn staticInit() void {
        instance = GDLazyResources.create();
    }

    var jclinit_done: bool = false;
    pub fn jclinit() void {
        if (jclinit_done) return;
        jclinit_done = true;
        staticInit();
    }

    fn initFields(this: *Self) void {
        this.imageResourceWidthArray = @constCast(&[_]i32{  })[0..];
        this.imageResourceHeightArray = @constCast(&[_]i32{  })[0..];
        this.requiredResourcesBeforeLoadingArray = @constCast(&[_]?*String{  })[0..];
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
    

    pub fn getInstance() ?*GDLazyResources {
        Self.jclinit();
        return Inheritance.upcast(?*GDLazyResources, Inheritance.upcast(?*GDLazyResources, GDLazyResources.instance));
    }
};

