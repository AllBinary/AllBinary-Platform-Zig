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
const AnimationBehaviorFactory = @import("org/allbinary/animation/AnimationBehaviorFactory.zig").AnimationBehaviorFactory;
const BaseImageAnimationFactory = @import("org/allbinary/animation/image/BaseImageAnimationFactory.zig").BaseImageAnimationFactory;
const TopToBottomImageAnimation = @import("org/allbinary/animation/image/TopToBottomImageAnimation.zig").TopToBottomImageAnimation;
const Exception = @import("java/lang/Exception.zig").Exception;

pub const TopToBottomImageAnimationFactory = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.animation.image.TopToBottomImageAnimationFactory";
    base: BaseImageAnimationFactory = undefined,
    

    pub fn create3(image: ?*Image, sequenceArray: []i32, animationBehaviorFactory: ?*AnimationBehaviorFactory) *Self {
        const this = allocator.create(Self) catch unreachable;
        this.* = .{};
        Inheritance.setDynamic(this);
        this.jinit3(image, sequenceArray, animationBehaviorFactory);
        return this;
    }

    pub fn jinit3(this: *Self, image: ?*Image, sequenceArray: []i32, animationBehaviorFactory: ?*AnimationBehaviorFactory) void {
        _ = &this;
        Inheritance.construct(&this.base, "create7", .{ image, sequenceArray, Inheritance.call(image.?, "getWidth", .{  }), Inheritance.call(image.?, "getHeight", .{  }), 0, 0, animationBehaviorFactory });
        Inheritance.bindOverrides(this);
    }
    

    // throws Exception
    pub fn getInstance(self: *Self, instanceId: i32) ?*Animation {
        _ = instanceId;
        const scaledImage: ?*Image = Inheritance.upcast(?*Image, Inheritance.call(Inheritance.fieldPointer(self, "animationFactoryImageScaleUtil").*.?, "createImage", .{ Inheritance.call(self, "getImage", .{  }), Inheritance.fieldPointer(Inheritance.fieldPointer(self, "animationFactoryInitializationVisitor").*.?, "width").*, Inheritance.fieldPointer(Inheritance.fieldPointer(self, "animationFactoryInitializationVisitor").*.?, "height").*, Inheritance.fieldPointer(Inheritance.fieldPointer(self, "scaleProperties").*.?, "scaleWidth").*, Inheritance.fieldPointer(Inheritance.fieldPointer(self, "scaleProperties").*.?, "scaleHeight").* }));
        return Inheritance.upcast(?*Animation, Inheritance.callStatic(TopToBottomImageAnimation, "create3", .{ scaledImage, Inheritance.call(self, "getSequenceArray", .{  }), Inheritance.call(Inheritance.fieldPointer(self, "animationBehaviorFactory").*.?, "getOrCreateInstance", .{  }) }));
    }
};

