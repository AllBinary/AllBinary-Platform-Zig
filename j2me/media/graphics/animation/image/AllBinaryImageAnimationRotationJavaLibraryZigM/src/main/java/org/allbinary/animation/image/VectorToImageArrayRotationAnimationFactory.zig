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
const NullImage = @import("javax/microedition/lcdui/NullImage.zig").NullImage;
const Animation = @import("org/allbinary/animation/Animation.zig").Animation;
const AnimationBehaviorFactory = @import("org/allbinary/animation/AnimationBehaviorFactory.zig").AnimationBehaviorFactory;
const VectorAnimation = @import("org/allbinary/animation/VectorAnimation.zig").VectorAnimation;
const GameConfigurationCentral = @import("org/allbinary/game/configuration/GameConfigurationCentral.zig").GameConfigurationCentral;
const BasicColor = @import("org/allbinary/graphics/color/BasicColor.zig").BasicColor;
const AnimationFrameToImageUtil = @import("org/allbinary/image/AnimationFrameToImageUtil.zig").AnimationFrameToImageUtil;
const PrimitiveIntUtil = @import("org/allbinary/logic/math/PrimitiveIntUtil.zig").PrimitiveIntUtil;
const AngleFactory = @import("org/allbinary/math/AngleFactory.zig").AngleFactory;
const AngleInfo = @import("org/allbinary/math/AngleInfo.zig").AngleInfo;
const ScaleProperties = @import("org/allbinary/media/ScaleProperties.zig").ScaleProperties;
const ImageToRotationImageArrayUtil = @import("org/allbinary/media/image/ImageToRotationImageArrayUtil.zig").ImageToRotationImageArrayUtil;
const VectorInfo = @import("org/allbinary/vector/VectorInfo.zig").VectorInfo;
const AdjustedImageArrayRotationAnimation = @import("org/allbinary/animation/image/AdjustedImageArrayRotationAnimation.zig").AdjustedImageArrayRotationAnimation;
const BaseImageAnimationFactory = @import("org/allbinary/animation/image/BaseImageAnimationFactory.zig").BaseImageAnimationFactory;
const Exception = @import("java/lang/Exception.zig").Exception;

pub const VectorToImageArrayRotationAnimationFactory = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.animation.image.VectorToImageArrayRotationAnimationFactory";
    base: BaseImageAnimationFactory = undefined,
    imageArray: []?*Image = &.{},
    angleIncrement: i32 = 0,

    fn initFields(this: *Self) void {
        this.imageArray = (jclinit_N65979: { Inheritance.clinit(NullImage); break :jclinit_N65979 Inheritance.Declaring(NullImage, "NULL_IMAGE_ARRAY").NULL_IMAGE_ARRAY; });
        this.angleIncrement = 0;
    }
    

    pub fn create3(vectorInfo: ?*VectorInfo, basicColor: ?*BasicColor, animationBehaviorFactory: ?*AnimationBehaviorFactory) *Self {
        const this = allocator.create(Self) catch unreachable;
        this.* = .{};
        Inheritance.setDynamic(this);
        this.jinit3(vectorInfo, basicColor, animationBehaviorFactory);
        return this;
    }

    pub fn jinit3(this: *Self, vectorInfo: ?*VectorInfo, basicColor: ?*BasicColor, animationBehaviorFactory: ?*AnimationBehaviorFactory) void {
        _ = &this;
        Inheritance.construct(&this.base, "create7", .{ Inheritance.call(AnimationFrameToImageUtil.getInstance().?, "getInstanceTranslate", .{ vectorInfo.?.getWidth(), vectorInfo.?.getHeight(), Inheritance.callStatic(VectorAnimation, "createVectorAnimation", .{ vectorInfo.?.getPoints(), basicColor, animationBehaviorFactory.?.getOrCreateInstance() }) }), PrimitiveIntUtil.getArrayInstance(), 0, 0, 0, 0, animationBehaviorFactory });
        this.initFields();
        _ = this.init();
        Inheritance.bindOverrides(this);
    }
    

    // throws Exception
    pub fn init(self: *Self) void {
        const angleFactory: ?*AngleFactory = Inheritance.upcast(?*AngleFactory, AngleFactory.getInstance());
        self.angleIncrement = Inheritance.divide(Inheritance.fieldPointer(angleFactory.?, "TOTAL_ANGLE").*, Inheritance.receiverOf(GameConfigurationCentral.getInstance().?, "getGameControlFidelity").getGameControlFidelity());
        self.imageArray = Inheritance.upcast(@TypeOf(self.imageArray), Inheritance.call(ImageToRotationImageArrayUtil.getInstance().?, "generate", .{ Inheritance.receiver(self, "getImage").getImage(), self.getAngleIncrement(), Inheritance.number(i32, Inheritance.fieldPointer(angleFactory.?, "TOTAL_ANGLE").*) }));
    }
    

    // throws Exception
    pub fn getInstance(self: *Self, instanceId: i32) ?*Animation {
        _ = instanceId;
        if (Inheritance.fieldPointer(Inheritance.fieldPointer(self, "animationFactoryInitializationVisitor").*.?, "dx").* != 0 or Inheritance.fieldPointer(Inheritance.fieldPointer(self, "animationFactoryInitializationVisitor").*.?, "dy").* != 0) {
            return Inheritance.upcast(?*Animation, Inheritance.callStatic(AdjustedImageArrayRotationAnimation, "create6", .{ self.imageArray, Inheritance.callStatic(AngleInfo, "getInstance", .{ Inheritance.number(i16, self.getAngleIncrement()) }), Inheritance.number(i32, Inheritance.fieldPointer(AngleFactory.getInstance().?, "TOTAL_ANGLE").*), Inheritance.fieldPointer(Inheritance.fieldPointer(self, "animationFactoryInitializationVisitor").*.?, "dx").*, Inheritance.fieldPointer(Inheritance.fieldPointer(self, "animationFactoryInitializationVisitor").*.?, "dy").*, Inheritance.fieldPointer(self, "animationBehaviorFactory").*.?.getOrCreateInstance() }));
        } else {
            return Inheritance.upcast(?*Animation, Inheritance.callStatic(AdjustedImageArrayRotationAnimation, "createAnimation", .{ self.imageArray, Inheritance.callStatic(AngleInfo, "getInstance", .{ Inheritance.number(i16, self.angleIncrement) }), Inheritance.number(i32, Inheritance.fieldPointer(AngleFactory.getInstance().?, "TOTAL_ANGLE").*), Inheritance.fieldPointer(self, "animationBehaviorFactory").*.?.getOrCreateInstance() }));
        }
    }
    

    pub fn getAngleIncrement(self: *Self) i32 {
        return self.angleIncrement;
    }
    

    pub fn setInitialScale(self: *Self, scaleProperties: ?*ScaleProperties) void {
        _ = scaleProperties;
        _ = &self;
    }
};

