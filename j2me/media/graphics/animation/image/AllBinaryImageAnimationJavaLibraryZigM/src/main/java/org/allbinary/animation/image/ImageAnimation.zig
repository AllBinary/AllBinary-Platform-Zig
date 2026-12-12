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
const DisposalUtil = @import("org/allbinary/DisposalUtil.zig").DisposalUtil;
const AnimationBehavior = @import("org/allbinary/animation/AnimationBehavior.zig").AnimationBehavior;
const IndexedAnimation = @import("org/allbinary/animation/IndexedAnimation.zig").IndexedAnimation;
const Anchor = @import("org/allbinary/graphics/Anchor.zig").Anchor;
const PrimitiveIntUtil = @import("org/allbinary/logic/math/PrimitiveIntUtil.zig").PrimitiveIntUtil;
const Throwable = @import("java/lang/Throwable.zig").Throwable;
const Exception = @import("java/lang/Exception.zig").Exception;

pub const ImageAnimation = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.animation.image.ImageAnimation";
    base: IndexedAnimation = undefined,
    image: ?*Image = null,
    anchor: i32 = 0,

    fn initFields(this: *Self) void {
        
        this.anchor = (jclinit_N66335: { Inheritance.clinit(Anchor); break :jclinit_N66335 Inheritance.Declaring(Anchor, "TOP_LEFT").TOP_LEFT; });
    }
    

    pub fn create2(image: ?*Image, animationBehavior: ?*AnimationBehavior) *Self {
        const this = allocator.create(Self) catch unreachable;
        this.* = .{};
        Inheritance.setDynamic(this);
        this.jinit2(image, animationBehavior);
        return this;
    }

    pub fn jinit2(this: *Self, image: ?*Image, animationBehavior: ?*AnimationBehavior) void {
        _ = &this;
        Inheritance.construct(&this.base, "create1", .{ animationBehavior });
        this.initFields();
        this.image = image;
        Inheritance.bindOverrides(this);
    }
    

    // throws Exception
    pub fn getAnimationSize(self: *Self) i32 {
        return Inheritance.call(self, "getSize", .{  });
    }
    

    pub fn nextFrame(self: *Self) void {
        _ = &self;
    }
    

    pub fn previousFrame(self: *Self) void {
        _ = &self;
    }
    

    pub fn setFrame(self: *Self, index: i32) void {
        _ = index;
        _ = &self;
    }
    

    pub fn getFrame(self: *Self) i32 {
        _ = &self;
        return 0;
    }
    

    pub fn getSize(self: *Self) i32 {
        _ = &self;
        return 1;
    }
    

    pub fn setSequence(self: *Self, sequence: []i32) void {
        _ = sequence;
        _ = &self;
    }
    

    pub fn getSequence(self: *Self) []i32 {
        _ = &self;
        return PrimitiveIntUtil.getArrayInstance();
    }
    

    pub fn paintXY(self: *Self, graphics: ?*Graphics, x: i32, y: i32) void {
        _ = Inheritance.call(graphics.?, "drawImage", .{ self.image, x, y, self.anchor });
    }
    

    pub fn getImage(self: *Self) ?*Image {
        return Inheritance.upcast(?*Image, self.image);
    }
    

    // throws Exception
    pub fn close(self: *Self) void {
        _ = Inheritance.call(DisposalUtil.getInstance().?, "disposeImage", .{ self.image });
    }
    

    // throws Throwable
    pub fn finalize(self: *Self) void {
        _ = Inheritance.call(DisposalUtil.getInstance().?, "disposeImage", .{ self.image });
    }
};

