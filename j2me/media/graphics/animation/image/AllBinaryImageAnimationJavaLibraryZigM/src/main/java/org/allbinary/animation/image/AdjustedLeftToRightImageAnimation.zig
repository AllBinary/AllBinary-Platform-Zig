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
// package org.allbinary.animation.image

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const Graphics = @import("javax/microedition/lcdui/Graphics.zig").Graphics;
const Image = @import("javax/microedition/lcdui/Image.zig").Image;
const AnimationBehavior = @import("org/allbinary/animation/AnimationBehavior.zig").AnimationBehavior;
const LeftToRightImageAnimation = @import("org/allbinary/animation/image/LeftToRightImageAnimation.zig").LeftToRightImageAnimation;
const Exception = @import("java/lang/Exception.zig").Exception;

pub const AdjustedLeftToRightImageAnimation = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.animation.image.AdjustedLeftToRightImageAnimation";
    base: LeftToRightImageAnimation = undefined,
    dx: i32 = 0,
    dy: i32 = 0,

    fn initFields(this: *Self) void {
        this.dx = 0;
        this.dy = 0;
    }
    

    pub fn create5(image: ?*Image, sequenceArray: []i32, dx: i32, dy: i32, animationBehavior: ?*AnimationBehavior) *Self {
        const this = allocator.create(Self) catch unreachable;
        this.* = .{};
        Inheritance.setDynamic(this);
        this.jinit5(image, sequenceArray, dx, dy, animationBehavior);
        return this;
    }

    pub fn jinit5(this: *Self, image: ?*Image, sequenceArray: []i32, dx: i32, dy: i32, animationBehavior: ?*AnimationBehavior) void {
        _ = &this;
        Inheritance.construct(&this.base, "create3", .{ image, sequenceArray, animationBehavior });
        this.initFields();
        _ = Inheritance.call(this, "init", .{ dx, dy });
        Inheritance.bindOverrides(this);
    }
    

    // throws Exception
    pub fn init(self: *Self, dx: i32, dy: i32) void {
        self.dx = dx;
        self.dy = dy;
    }
    

    pub fn paintXY(self: *Self, graphics: ?*Graphics, x: i32, y: i32) void {
        _ = Inheritance.callSuper(&self.base, "paintXY", .{ graphics, x + self.dx, y + self.dy });
    }
};

