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
// package org.allbinary.input.automation

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");

pub const PointFactory = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.input.automation.PointFactory";
    var pointArray: [][]?*Point = &.{};

    // Static fields with runtime initializers: call staticInit once at startup
    pub fn staticInit() void {
        pointArray = array_N65617: { const array_N65617_array = allocator.alloc([]?*Point, @intCast(3000)) catch unreachable; for (array_N65617_array) |*array_N65617_row| { array_N65617_row.* = allocator.alloc(?*Point, @intCast(3000)) catch unreachable; @memset(array_N65617_row.*, null); } break :array_N65617 array_N65617_array; };
    }

    var jclinit_done: bool = false;
    pub fn jclinit() void {
        if (jclinit_done) return;
        jclinit_done = true;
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
    

    pub fn getInstance(x: i32, y: i32) ?*Point {
        Self.jclinit();
        var point: ?*Point = Inheritance.upcast(?*Point, PointFactory.pointArray[@intCast(x)][@intCast(y)]);
        if (Object.isNull(point)) {
            PointFactory.pointArray[@intCast(x)][@intCast(y)] = Inheritance.upcast(@TypeOf(PointFactory.pointArray[@intCast(x)][@intCast(y)]), Inheritance.callStatic(Point, "create2", .{ x, y }));
            point = PointFactory.pointArray[@intCast(x)][@intCast(y)];
        }
        return Inheritance.upcast(?*Point, point);
    }
};

