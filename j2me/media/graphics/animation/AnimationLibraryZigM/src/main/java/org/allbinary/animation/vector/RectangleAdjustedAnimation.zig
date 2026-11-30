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
// package org.allbinary.animation.vector

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const Graphics = @import("javax/microedition/lcdui/Graphics.zig").Graphics;
const Animation = @import("org/allbinary/animation/Animation.zig").Animation;
const BasicColor = @import("org/allbinary/graphics/color/BasicColor.zig").BasicColor;
const ColorCompositeInterface = @import("org/allbinary/graphics/color/ColorCompositeInterface.zig").ColorCompositeInterface;

pub const RectangleAdjustedAnimation = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.animation.vector.RectangleAdjustedAnimation";
    pub const java_interfaces = .{ ColorCompositeInterface };
    base: Animation = undefined,
    width: i32 = 0,
    height: i32 = 0,
    offsetX: i32 = 0,
    offsetY: i32 = 0,
    // Implements ColorCompositeInterface

    fn initFields(this: *Self) void {
        _ = this;
        
        
        
        
    }
    

    pub fn create5(width: i32, height: i32, offsetX: i32, offsetY: i32, basicColor: ?*BasicColor) *Self {
        const this = allocator.create(Self) catch unreachable;
        this.* = .{};
        Inheritance.setDynamic(this);
        this.jinit5(width, height, offsetX, offsetY, basicColor);
        return this;
    }

    pub fn jinit5(this: *Self, width: i32, height: i32, offsetX: i32, offsetY: i32, basicColor: ?*BasicColor) void {
        _ = &this;
        Inheritance.construct(&this.base, "create", .{});
        this.initFields();
        this.width = width;
        this.height = height;
        this.offsetX = offsetX;
        this.offsetY = offsetY;
        _ = Inheritance.call(this, "setBasicColorP", .{ basicColor });
        Inheritance.bindOverrides(this);
    }
    

    pub fn nextFrame(self: *Self) void {
        _ = &self;
    }
    

    pub fn paintXY(self: *Self, graphics: ?*Graphics, x: i32, y: i32) void {
        _ = Inheritance.call(Inheritance.fieldPointer(self, "basicSetColorUtil").*.?, "setBasicColorP3", .{ graphics, Inheritance.call(self, "getBasicColorP", .{  }), Inheritance.call(self, "getColor", .{  }) });
        _ = Inheritance.call(graphics.?, "drawRect", .{ x + self.offsetX, y + self.offsetY, self.width, self.height });
    }
    

    pub fn setWidth(self: *Self, width: i32) void {
        self.width = width;
    }
    

    pub fn setHeight(self: *Self, height: i32) void {
        self.height = height;
    }
    

    pub fn setOffsetX(self: *Self, offsetX: i32) void {
        self.offsetX = offsetX;
    }
    

    pub fn setOffsetY(self: *Self, offsetY: i32) void {
        self.offsetY = offsetY;
    }
    

    pub fn getBasicColorP(self: *Self) ?*BasicColor {
        return Inheritance.upcast(?*BasicColor, Inheritance.callSuper(&self.base, "getBasicColorP", .{  }));
    }
    

    pub fn setBasicColorP(self: *Self, basicColor: ?*BasicColor) void {
        _ = Inheritance.callSuper(&self.base, "setBasicColorP", .{ basicColor });
    }
};

