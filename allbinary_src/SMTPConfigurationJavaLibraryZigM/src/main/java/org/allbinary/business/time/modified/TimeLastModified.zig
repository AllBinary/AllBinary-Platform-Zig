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
// package org.allbinary.business.time.modified

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const Time = @import("org/allbinary/business/time/Time.zig").Time;
const Long = @import("java/lang/Long.zig").Long;

pub const TimeLastModified = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.business.time.modified.TimeLastModified";
    base: Time = undefined,
    

    pub fn create1__String(time: ?*String) *Self {
        const this = allocator.create(Self) catch unreachable;
        this.* = .{};
        Inheritance.setDynamic(this);
        this.jinit1__String(time);
        return this;
    }

    pub fn jinit1__String(this: *Self, time: ?*String) void {
        _ = &this;
        Inheritance.construct(&this.base, "create1", .{ (std.fmt.parseInt(i64, time.?.bytes, 10) catch @panic("java.lang.NumberFormatException")) });
        Inheritance.bindOverrides(this);
    }
    

    // Java overloaded constructor with the same parameter count: Zig needs a different name
    pub fn create1__long(time: i64) *Self {
        const this = allocator.create(Self) catch unreachable;
        this.* = .{};
        Inheritance.setDynamic(this);
        this.jinit1__long(time);
        return this;
    }

    pub fn jinit1__long(this: *Self, time: i64) void {
        _ = &this;
        Inheritance.construct(&this.base, "create1", .{ time });
        Inheritance.bindOverrides(this);
    }
};

