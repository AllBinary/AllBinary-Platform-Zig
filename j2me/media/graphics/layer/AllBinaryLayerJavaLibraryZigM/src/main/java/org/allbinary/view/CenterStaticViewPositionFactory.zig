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
const DisplayInfoSingleton = @import("org/allbinary/graphics/displayable/DisplayInfoSingleton.zig").DisplayInfoSingleton;
const StaticViewPosition = @import("org/allbinary/view/StaticViewPosition.zig").StaticViewPosition;
const ViewPositionBase = @import("org/allbinary/view/ViewPositionBase.zig").ViewPositionBase;

pub const CenterStaticViewPositionFactory = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.view.CenterStaticViewPositionFactory";
    pub const java_virtual = true;
    jdynamic: ?Object = null,
    

    pub fn create() *Self {
        const this = allocator.create(Self) catch unreachable;
        this.* = .{};
        Inheritance.setDynamic(this);
        this.jinit();
        return this;
    }

    pub fn jinit(this: *Self) void {
        _ = &this;
    }
    

    pub fn getInstance(self: *Self, z: i32) ?*ViewPositionBase {
        _ = &self;
        const displayInfoSingleton: ?*DisplayInfoSingleton = Inheritance.upcast(?*DisplayInfoSingleton, DisplayInfoSingleton.getInstance());
        return Inheritance.upcast(?*ViewPositionBase, Inheritance.callStatic(StaticViewPosition, "create3", .{ (Inheritance.call(displayInfoSingleton.?, "getLastWidth", .{  }) >> @intCast(1)), (Inheritance.call(displayInfoSingleton.?, "getLastHeight", .{  }) >> @intCast(1)), z }));
    }
};

