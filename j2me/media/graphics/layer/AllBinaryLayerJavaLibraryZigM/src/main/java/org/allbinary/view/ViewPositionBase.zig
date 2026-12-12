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
// package org.allbinary.view

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const GPoint = @import("org/allbinary/graphics/GPoint.zig").GPoint;

pub const ViewPositionBase = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.view.ViewPositionBase";
    pub const java_numeric_methods = .{ .{ "getX2", "getX2" }, .{ "getY2", "getY2" }, .{ "getZ2", "getZ2" }, };
    base: GPoint = undefined,
    pub var NULL_VIEW_POSITION: ?*ViewPositionBase = null;

    // Static fields with runtime initializers: call staticInit once at startup
    pub fn staticInit() void {
        NULL_VIEW_POSITION = Inheritance.callStatic(ViewPositionBase, "create3", .{ 0, 0, 0 });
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
        Inheritance.clinit(GPoint);
        staticInit();
    }
    

    pub fn create3(x: i32, y: i32, z: i32) *Self {
        Self.jclinit();
        const this = allocator.create(Self) catch unreachable;
        this.* = .{};
        Inheritance.setDynamic(this);
        this.jinit3(x, y, z);
        return this;
    }

    pub fn jinit3(this: *Self, x: i32, y: i32, z: i32) void {
        _ = &this;
        Inheritance.construct(&this.base, "create3", .{ x, y, z });
        Inheritance.bindOverrides(this);
    }
    

    pub fn getX2(self: *Self) i32 {
        return Inheritance.call(self, "getX", .{  });
    }
    

    pub fn getY2(self: *Self) i32 {
        return Inheritance.call(self, "getY", .{  });
    }
    

    pub fn getZ2(self: *Self) i32 {
        return Inheritance.call(self, "getZ", .{  });
    }
    

    pub fn setAllbinaryLayer(self: *Self, allbinaryLayer: ?Object) void {
        _ = allbinaryLayer;
        _ = &self;
    }
};

