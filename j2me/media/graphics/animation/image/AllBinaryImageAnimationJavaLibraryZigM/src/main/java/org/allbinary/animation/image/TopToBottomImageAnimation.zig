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
const Sprite = @import("javax/microedition/lcdui/game/Sprite.zig").Sprite;
const AnimationBehavior = @import("org/allbinary/animation/AnimationBehavior.zig").AnimationBehavior;
const Anchor = @import("org/allbinary/graphics/Anchor.zig").Anchor;
const ImageSegmentAnimation = @import("org/allbinary/animation/image/ImageSegmentAnimation.zig").ImageSegmentAnimation;
const Exception = @import("java/lang/Exception.zig").Exception;

pub const TopToBottomImageAnimation = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.animation.image.TopToBottomImageAnimation";
    base: ImageSegmentAnimation = undefined,
    currentHeight: i32 = 0,
    anchor: i32 = 0,

    fn initFields(this: *Self) void {
        
        this.anchor = (jclinit_N66461: { Inheritance.clinit(Anchor); break :jclinit_N66461 Inheritance.Declaring(Anchor, "TOP_LEFT").TOP_LEFT; });
    }
    

    pub fn create3(image: ?*Image, sequenceArray: []i32, animationBehavior: ?*AnimationBehavior) *Self {
        const this = allocator.create(Self) catch unreachable;
        this.* = .{};
        Inheritance.setDynamic(this);
        this.jinit3(image, sequenceArray, animationBehavior);
        return this;
    }

    pub fn jinit3(this: *Self, image: ?*Image, sequenceArray: []i32, animationBehavior: ?*AnimationBehavior) void {
        _ = &this;
        Inheritance.construct(&this.base, "create3", .{ image, sequenceArray, animationBehavior });
        this.initFields();
        this.currentHeight = 0;
        if (Inheritance.receiver(this, "getSequence").getSequence()[@intCast(0)] == -1) {
            _ = Inheritance.call(this, "setFrame", .{ Inheritance.arithmetic(.subtract, Inheritance.receiver(this, "getSize").getSize(), 1) });
        }
        Inheritance.bindOverrides(this);
    }
    

    pub fn nextFrame(self: *Self) void {
        if (Inheritance.receiver(self, "getSequence").getSequence()[@intCast(0)] == -1) {
            _ = Inheritance.receiver(&self.base, "previousFrame").previousFrame();
        } else {
            _ = Inheritance.receiver(&self.base, "nextFrame").nextFrame();
        }
        _ = self.update();
    }
    

    pub fn previousFrame(self: *Self) void {
        if (Inheritance.receiver(self, "getSequence").getSequence()[@intCast(0)] == -1) {
            _ = Inheritance.receiver(&self.base, "nextFrame").nextFrame();
        } else {
            _ = Inheritance.receiver(&self.base, "previousFrame").previousFrame();
        }
        _ = self.update();
    }
    

    pub fn setFrame(self: *Self, index: i32) void {
        _ = Inheritance.callSuper(&self.base, "setFrame", .{ index });
        _ = self.update();
    }
    

    pub fn update(self: *Self) void {
        self.currentHeight = Inheritance.divide(Inheritance.arithmetic(.multiply, Inheritance.receiver(self, "getDrawHeight").getDrawHeight(), Inheritance.receiver(self, "getFrame").getFrame()), Inheritance.receiver(self, "getSize").getSize());
    }
    

    pub fn paintXY(self: *Self, graphics: ?*Graphics, x: i32, y: i32) void {
        _ = Inheritance.call(graphics.?, "drawRegion", .{ Inheritance.receiver(self, "getImage").getImage(), Inheritance.receiver(self, "getStartX").getStartX(), Inheritance.receiver(self, "getStartY").getStartY(), Inheritance.receiver(self, "getDrawWidth").getDrawWidth(), self.currentHeight, (jclinit_N66571: { Inheritance.clinit(Sprite); break :jclinit_N66571 Inheritance.Declaring(Sprite, "TRANS_NONE").TRANS_NONE; }), x, y, self.anchor });
    }
};

