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
// package org.allbinary.animation.image.sprite

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const Image = @import("javax/microedition/lcdui/Image.zig").Image;
const Sprite = @import("javax/microedition/lcdui/game/Sprite.zig").Sprite;
const AndroidUtil = @import("org/allbinary/AndroidUtil.zig").AndroidUtil;
const Animation = @import("org/allbinary/animation/Animation.zig").Animation;
const AnimationBehaviorFactory = @import("org/allbinary/animation/AnimationBehaviorFactory.zig").AnimationBehaviorFactory;
const ProceduralAnimationInterfaceFactoryInterface = @import("org/allbinary/animation/ProceduralAnimationInterfaceFactoryInterface.zig").ProceduralAnimationInterfaceFactoryInterface;
const BaseImageAnimationFactory = @import("org/allbinary/animation/image/BaseImageAnimationFactory.zig").BaseImageAnimationFactory;
const BasicColor = @import("org/allbinary/graphics/color/BasicColor.zig").BasicColor;
const BasicColorUtil = @import("org/allbinary/graphics/color/BasicColorUtil.zig").BasicColorUtil;
const AnimationFactorySpriteScaleUtil = @import("org/allbinary/image/sprite/AnimationFactorySpriteScaleUtil.zig").AnimationFactorySpriteScaleUtil;
const PrimitiveIntUtil = @import("org/allbinary/logic/math/PrimitiveIntUtil.zig").PrimitiveIntUtil;
const AdjustedSpriteIndexedAnimation = @import("org/allbinary/animation/image/sprite/AdjustedSpriteIndexedAnimation.zig").AdjustedSpriteIndexedAnimation;
const SpriteIndexedAnimation = @import("org/allbinary/animation/image/sprite/SpriteIndexedAnimation.zig").SpriteIndexedAnimation;
const Exception = @import("java/lang/Exception.zig").Exception;

pub const SpriteIndexedAnimationFactory = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.animation.image.sprite.SpriteIndexedAnimationFactory";
    pub const java_interfaces = .{ ProceduralAnimationInterfaceFactoryInterface };
    base: BaseImageAnimationFactory = undefined,
    animationFactorySpriteScaleUtil: ?*AnimationFactorySpriteScaleUtil = null,
    basicColorArray: []?*BasicColor = &.{},
    // Implements ProceduralAnimationInterfaceFactoryInterface

    fn initFields(this: *Self) void {
        this.animationFactorySpriteScaleUtil = Inheritance.upcast(?*AnimationFactorySpriteScaleUtil, AnimationFactorySpriteScaleUtil.getInstance());
        this.basicColorArray = Inheritance.fieldPointer(BasicColorUtil.getInstance().?, "ZERO_ARRAY").*;
    }
    

    // throws Exception
    pub fn createCWHDXY(image: ?*Image, basicColorArray: []?*BasicColor, width: i32, height: i32, dx: i32, dy: i32, animationBehaviorFactory: ?*AnimationBehaviorFactory) ?*SpriteIndexedAnimationFactory {
        return Inheritance.callStatic(SpriteIndexedAnimationFactory, "create8", .{ image, basicColorArray, PrimitiveIntUtil.getArrayInstance(), width, height, dx, dy, animationBehaviorFactory });
    }
    

    // throws Exception
    pub fn createCWH(image: ?*Image, basicColorArray: []?*BasicColor, width: i32, height: i32, animationBehaviorFactory: ?*AnimationBehaviorFactory) ?*SpriteIndexedAnimationFactory {
        const spriteIndexedAnimationFactory: ?*SpriteIndexedAnimationFactory = Inheritance.callStatic(SpriteIndexedAnimationFactory, "create8", .{ image, basicColorArray, PrimitiveIntUtil.getArrayInstance(), width, height, 0, 0, animationBehaviorFactory });
        _ = Inheritance.call(spriteIndexedAnimationFactory.?, "initHWH", .{  });
        return Inheritance.upcast(?*SpriteIndexedAnimationFactory, spriteIndexedAnimationFactory);
    }
    

    // throws Exception
    pub fn createWH(image: ?*Image, width: i32, height: i32, animationBehaviorFactory: ?*AnimationBehaviorFactory) ?*SpriteIndexedAnimationFactory {
        return Inheritance.callStatic(SpriteIndexedAnimationFactory, "create8", .{ image, Inheritance.fieldPointer(BasicColorUtil.getInstance().?, "ZERO_ARRAY").*, PrimitiveIntUtil.getArrayInstance(), width, height, 0, 0, animationBehaviorFactory });
    }
    

    pub fn create8(image: ?*Image, basicColorArray: []?*BasicColor, sequenceArray: []i32, width: i32, height: i32, dx: i32, dy: i32, animationBehaviorFactory: ?*AnimationBehaviorFactory) *Self {
        const this = allocator.create(Self) catch unreachable;
        this.* = .{};
        Inheritance.setDynamic(this);
        this.jinit8(image, basicColorArray, sequenceArray, width, height, dx, dy, animationBehaviorFactory);
        return this;
    }

    pub fn jinit8(this: *Self, image: ?*Image, basicColorArray: []?*BasicColor, sequenceArray: []i32, width: i32, height: i32, dx: i32, dy: i32, animationBehaviorFactory: ?*AnimationBehaviorFactory) void {
        _ = &this;
        Inheritance.construct(&this.base, "create7", .{ image, sequenceArray, width, height, dx, dy, animationBehaviorFactory });
        this.initFields();
        this.basicColorArray = basicColorArray;
        Inheritance.bindOverrides(this);
    }
    

    pub fn initHWH(self: *Self) void {
        Inheritance.fieldPointer(Inheritance.fieldPointer(self, "animationFactoryInitializationVisitor").*.?, "dx").* = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(Inheritance.fieldPointer(self, "animationFactoryInitializationVisitor").*.?, "dx").*), -(Inheritance.fieldPointer(Inheritance.fieldPointer(self, "animationFactoryInitializationVisitor").*.?, "width").* >> @intCast(2)));
        Inheritance.fieldPointer(Inheritance.fieldPointer(self, "animationFactoryInitializationVisitor").*.?, "dy").* = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(Inheritance.fieldPointer(self, "animationFactoryInitializationVisitor").*.?, "dy").*), -(Inheritance.fieldPointer(Inheritance.fieldPointer(self, "animationFactoryInitializationVisitor").*.?, "height").* >> @intCast(2)));
        if (AndroidUtil.isAndroid()) {
            Inheritance.fieldPointer(Inheritance.fieldPointer(self, "animationFactoryInitializationVisitor").*.?, "dx").* += 3;
        }
    }
    

    // throws Exception
    pub fn getInstance(self: *Self, instanceId: i32) ?*Animation {
        _ = instanceId;
        const sprite: ?*Sprite = Inheritance.upcast(?*Sprite, Inheritance.call(self.animationFactorySpriteScaleUtil.?, "createImage", .{ Inheritance.call(self, "getImage", .{  }), Inheritance.fieldPointer(Inheritance.fieldPointer(self, "animationFactoryInitializationVisitor").*.?, "width").*, Inheritance.fieldPointer(Inheritance.fieldPointer(self, "animationFactoryInitializationVisitor").*.?, "height").*, Inheritance.fieldPointer(Inheritance.fieldPointer(self, "scaleProperties").*.?, "scaleWidth").*, Inheritance.fieldPointer(Inheritance.fieldPointer(self, "scaleProperties").*.?, "scaleHeight").* }));
        if (Inheritance.fieldPointer(Inheritance.fieldPointer(self, "animationFactoryInitializationVisitor").*.?, "dx").* != 0 or Inheritance.fieldPointer(Inheritance.fieldPointer(self, "animationFactoryInitializationVisitor").*.?, "dy").* != 0) {
            return Inheritance.upcast(?*Animation, Inheritance.callStatic(AdjustedSpriteIndexedAnimation, "create6", .{ sprite, Inheritance.call(self, "getImage", .{  }), self.basicColorArray, Inheritance.fieldPointer(Inheritance.fieldPointer(self, "animationFactoryInitializationVisitor").*.?, "dx").*, Inheritance.fieldPointer(Inheritance.fieldPointer(self, "animationFactoryInitializationVisitor").*.?, "dy").*, Inheritance.call(Inheritance.fieldPointer(self, "animationBehaviorFactory").*.?, "getOrCreateInstance", .{  }) }));
        } else {
            return Inheritance.upcast(?*Animation, Inheritance.callStatic(SpriteIndexedAnimation, "create4", .{ sprite, Inheritance.call(self, "getImage", .{  }), self.basicColorArray, Inheritance.call(Inheritance.fieldPointer(self, "animationBehaviorFactory").*.?, "getOrCreateInstance", .{  }) }));
        }
    }
    

    // throws Exception
    pub fn getInstanceAnimation(self: *Self, animationInterface: ?*Animation) ?*Animation {
        _ = animationInterface;
        return Inheritance.upcast(?*Animation, Inheritance.call(self, "getInstance", .{ 0 }));
    }
};

