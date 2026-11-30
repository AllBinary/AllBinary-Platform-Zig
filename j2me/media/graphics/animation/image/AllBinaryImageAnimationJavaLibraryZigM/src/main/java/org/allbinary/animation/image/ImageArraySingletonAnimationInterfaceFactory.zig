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
const Image = @import("javax/microedition/lcdui/Image.zig").Image;
const Animation = @import("org/allbinary/animation/Animation.zig").Animation;
const AnimationBehavior = @import("org/allbinary/animation/AnimationBehavior.zig").AnimationBehavior;
const IndexedAnimation = @import("org/allbinary/animation/IndexedAnimation.zig").IndexedAnimation;
const SingletonAnimationInterfaceFactory = @import("org/allbinary/animation/SingletonAnimationInterfaceFactory.zig").SingletonAnimationInterfaceFactory;
const IndexedAnimationToImageArrayUtil = @import("org/allbinary/image/IndexedAnimationToImageArrayUtil.zig").IndexedAnimationToImageArrayUtil;
const ImageArrayAnimation = @import("org/allbinary/animation/image/ImageArrayAnimation.zig").ImageArrayAnimation;
const Exception = @import("java/lang/Exception.zig").Exception;

pub const ImageArraySingletonAnimationInterfaceFactory = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.animation.image.ImageArraySingletonAnimationInterfaceFactory";
    base: SingletonAnimationInterfaceFactory = undefined,
    

    pub fn create1(imageArray: []?*Image) *Self {
        const this = allocator.create(Self) catch unreachable;
        this.* = .{};
        Inheritance.setDynamic(this);
        this.jinit1(imageArray);
        return this;
    }

    pub fn jinit1(this: *Self, imageArray: []?*Image) void {
        _ = &this;
        Inheritance.construct(&this.base, "create1", .{ Inheritance.callStatic(ImageArrayAnimation, "create2", .{ imageArray, AnimationBehavior.getInstance() }) });
        Inheritance.bindOverrides(this);
    }
};

