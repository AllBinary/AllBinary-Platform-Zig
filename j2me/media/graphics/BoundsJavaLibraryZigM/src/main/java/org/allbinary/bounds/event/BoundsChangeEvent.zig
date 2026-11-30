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
// package org.allbinary.bounds.event

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const Rectangle = @import("org/allbinary/graphics/Rectangle.zig").Rectangle;
const AllBinaryEventObject = @import("org/allbinary/logic/util/event/AllBinaryEventObject.zig").AllBinaryEventObject;

pub const BoundsChangeEvent = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.bounds.event.BoundsChangeEvent";
    base: AllBinaryEventObject = undefined,
    

    pub fn create1(rectangle: ?*Rectangle) *Self {
        const this = allocator.create(Self) catch unreachable;
        this.* = .{};
        Inheritance.setDynamic(this);
        this.jinit1(rectangle);
        return this;
    }

    pub fn jinit1(this: *Self, rectangle: ?*Rectangle) void {
        _ = &this;
        Inheritance.construct(&this.base, "create1", .{ rectangle });
        Inheritance.bindOverrides(this);
    }
    

    pub fn getRectangle(self: *Self) ?*Rectangle {
        return Inheritance.upcast(?*Rectangle, Inheritance.upcast(?*Rectangle, Inheritance.cast(?*Rectangle, Inheritance.receiver(self, "getSource").getSource())));
    }
};

