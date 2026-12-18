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
// package org.allbinary.graphics

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const GPoint = @import("org/allbinary/graphics/GPoint.zig").GPoint;

pub const CustomGPoint = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.graphics.CustomGPoint";
    pub const java_numeric_methods = .{ .{ "getInstance3", "getInstance3" }, };
    base: GPoint = undefined,
    cx: i32 = 0,
    cy: i32 = 0,
    cz: i32 = 0,
    pub var NULL_CUSTOM_POINT: ?*CustomGPoint = null;

    // Static fields with runtime initializers: call staticInit once at startup
    pub fn staticInit() void {
        NULL_CUSTOM_POINT = Inheritance.callStatic(CustomGPoint, "create3", .{ 0, 0, 0 });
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

    fn initFields(this: *Self) void {
        this.cx = 0;
        this.cy = 0;
        this.cz = 0;
    }
    

    pub fn getInstance(point: ?*GPoint) ?*CustomGPoint {
        Self.jclinit();
        return Inheritance.callStatic(CustomGPoint, "create3", .{ Inheritance.call(point.?, "getX", .{  }), Inheritance.call(point.?, "getY", .{  }), Inheritance.call(point.?, "getZ", .{  }) });
    }
    

    pub fn getInstance3(x: i32, y: i32) ?*CustomGPoint {
        Self.jclinit();
        return Inheritance.callStatic(CustomGPoint, "create3", .{ x, y, 3 });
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
        this.initFields();
        Inheritance.bindOverrides(this);
    }
    

    pub fn setX(self: *Self, x: i32) void {
        self.cx = x;
    }
    

    pub fn getX(self: *Self) i32 {
        return self.cx;
    }
    

    pub fn setY(self: *Self, y: i32) void {
        self.cy = y;
    }
    

    pub fn getY(self: *Self) i32 {
        return self.cy;
    }
    

    pub fn setZ(self: *Self, z: i32) void {
        self.cz = z;
    }
    

    pub fn getZ(self: *Self) i32 {
        return self.cz;
    }
};

