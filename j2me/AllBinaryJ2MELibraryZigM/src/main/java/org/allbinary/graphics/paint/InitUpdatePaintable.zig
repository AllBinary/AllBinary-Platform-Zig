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
// package org.allbinary.graphics.paint

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const InitUpdatePaintableInterface = @import("org/allbinary/graphics/paint/InitUpdatePaintableInterface.zig").InitUpdatePaintableInterface;
const Paintable = @import("org/allbinary/graphics/paint/Paintable.zig").Paintable;
const Exception = @import("java/lang/Exception.zig").Exception;

pub const InitUpdatePaintable = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.graphics.paint.InitUpdatePaintable";
    pub const java_interfaces = .{ InitUpdatePaintableInterface };
    base: Paintable = undefined,
    // Implements InitUpdatePaintableInterface
    

    pub fn create() *Self {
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
    

    // throws Exception
    pub fn init(self: *Self) void {
        _ = &self;
    }
    

    pub fn update(self: *Self) void {
        _ = &self;
    }
};

