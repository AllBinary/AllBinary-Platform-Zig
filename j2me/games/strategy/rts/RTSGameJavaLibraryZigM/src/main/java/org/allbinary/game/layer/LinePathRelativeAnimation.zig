// 
// AllBinary Open License Version 1 
// Copyright (c) 2022 AllBinary 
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
// package org.allbinary.game.layer

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const Graphics = @import("javax/microedition/lcdui/Graphics.zig").Graphics;
const GPoint = @import("org/allbinary/graphics/GPoint.zig").GPoint;
const Layer = @import("org/allbinary/layer/Layer.zig").Layer;
const LinePathAnimation = @import("org/allbinary/game/layer/LinePathAnimation.zig").LinePathAnimation;

pub const LinePathRelativeAnimation = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.game.layer.LinePathRelativeAnimation";
    base: LinePathAnimation = undefined,
    var instanceC: ?*LinePathRelativeAnimation = null;

    // Static fields with runtime initializers: call staticInit once at startup
    pub fn staticInit() void {
        instanceC = LinePathRelativeAnimation.create();
    }

    var jclinit_done: bool = false;
    pub fn jclinit() void {
        if (jclinit_done) return;
        jclinit_done = true;
        Inheritance.clinit(LinePathAnimation);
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
        Inheritance.construct(&this.base, "create", .{});
        Inheritance.bindOverrides(this);
    }
    

    pub fn getInstance() ?*LinePathAnimation {
        Self.jclinit();
        return Inheritance.upcast(?*LinePathAnimation, Inheritance.upcast(?*LinePathAnimation, LinePathRelativeAnimation.instanceC));
    }
    

    pub fn paint(self: *Self, graphics: ?*Graphics, point: ?*GPoint, nextPoint: ?*GPoint, tiledLayer: ?*Layer) void {
        _ = &self;
        _ = Inheritance.call(graphics.?, "drawLine", .{ Inheritance.arithmetic(.subtract, nextPoint.?.getX(), tiledLayer.?.getXP()), Inheritance.arithmetic(.subtract, nextPoint.?.getY(), tiledLayer.?.getYP()), Inheritance.arithmetic(.subtract, point.?.getX(), tiledLayer.?.getXP()), Inheritance.arithmetic(.subtract, point.?.getY(), tiledLayer.?.getYP()) });
    }
};

