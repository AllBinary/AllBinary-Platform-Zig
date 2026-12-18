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
// package org.allbinary.game.paint

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const Graphics = @import("javax/microedition/lcdui/Graphics.zig").Graphics;
const BasicColor = @import("org/allbinary/graphics/color/BasicColor.zig").BasicColor;
const BasicColorFactory = @import("org/allbinary/graphics/color/BasicColorFactory.zig").BasicColorFactory;
const ColorCompositeInterface = @import("org/allbinary/graphics/color/ColorCompositeInterface.zig").ColorCompositeInterface;
const Paintable = @import("org/allbinary/graphics/paint/Paintable.zig").Paintable;

pub const ColorFillBasePaintable = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.game.paint.ColorFillBasePaintable";
    pub const java_interfaces = .{ ColorCompositeInterface };
    base: Paintable = undefined,
    basicColor: ?*BasicColor = null,
    colorP: i32 = 0,
    // Implements ColorCompositeInterface

    fn initFields(this: *Self) void {
        this.basicColor = Inheritance.upcast(?*BasicColor, Inheritance.fieldPointer(BasicColorFactory.getInstance().?, "WHITE").*);
        this.colorP = 0;
    }
    

    pub fn create1(basicColor: ?*BasicColor) *Self {
        const this = allocator.create(Self) catch unreachable;
        this.* = .{};
        Inheritance.setDynamic(this);
        this.jinit1(basicColor);
        return this;
    }

    pub fn jinit1(this: *Self, basicColor: ?*BasicColor) void {
        _ = &this;
        Inheritance.construct(&this.base, "create", .{});
        this.initFields();
        _ = Inheritance.call(this, "setBasicColorP", .{ basicColor });
        Inheritance.bindOverrides(this);
    }
    

    pub fn setBasicColorP(self: *Self, basicColor: ?*BasicColor) void {
        self.basicColor = basicColor;
        _ = Inheritance.call(self, "setColor", .{ Inheritance.call(Inheritance.call(self, "getBasicColorP", .{  }).?, "intValue", .{  }) });
    }
    

    pub fn getBasicColorP(self: *Self) ?*BasicColor {
        return Inheritance.upcast(?*BasicColor, self.basicColor);
    }
    

    pub fn getColor(self: *Self) i32 {
        return self.colorP;
    }
    

    pub fn setColor(self: *Self, color: i32) void {
        self.colorP = color;
    }
    

    pub fn paint(self: *Self, graphics: ?*Graphics) void {
        _ = graphics;
        _ = &self;
    }
};

