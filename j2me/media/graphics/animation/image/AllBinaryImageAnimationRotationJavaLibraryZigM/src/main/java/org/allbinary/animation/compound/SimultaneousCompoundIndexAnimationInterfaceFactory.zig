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
// package org.allbinary.animation.compound

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const Animation = @import("org/allbinary/animation/Animation.zig").Animation;
const AnimationBehaviorFactory = @import("org/allbinary/animation/AnimationBehaviorFactory.zig").AnimationBehaviorFactory;
const AnimationInterfaceFactoryInterface = @import("org/allbinary/animation/AnimationInterfaceFactoryInterface.zig").AnimationInterfaceFactoryInterface;
const IndexedAnimation = @import("org/allbinary/animation/IndexedAnimation.zig").IndexedAnimation;
const ForcedLogUtil = @import("org/allbinary/logic/communication/log/ForcedLogUtil.zig").ForcedLogUtil;
const ScaleProperties = @import("org/allbinary/media/ScaleProperties.zig").ScaleProperties;
const SimultaneousCompoundIndexAnimation = @import("org/allbinary/animation/compound/SimultaneousCompoundIndexAnimation.zig").SimultaneousCompoundIndexAnimation;
const Exception = @import("java/lang/Exception.zig").Exception;

pub const SimultaneousCompoundIndexAnimationInterfaceFactory = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.animation.compound.SimultaneousCompoundIndexAnimationInterfaceFactory";
    basicAnimationInterfaceFactoryInterfaceArray: []?*AnimationInterfaceFactoryInterface = &.{},
    animationBehaviorFactory: ?*AnimationBehaviorFactory = null,
    // Implements AnimationInterfaceFactoryInterface

    fn initFields(this: *Self) void {
        _ = this;
        
        
    }
    

    pub fn create2(basicAnimationInterfaceFactoryInterfaceArray: []?*AnimationInterfaceFactoryInterface, animationBehaviorFactory: ?*AnimationBehaviorFactory) *Self {
        const this = allocator.create(Self) catch unreachable;
        this.* = .{};
        Inheritance.setDynamic(this);
        this.jinit2(basicAnimationInterfaceFactoryInterfaceArray, animationBehaviorFactory);
        return this;
    }

    pub fn jinit2(this: *Self, basicAnimationInterfaceFactoryInterfaceArray: []?*AnimationInterfaceFactoryInterface, animationBehaviorFactory: ?*AnimationBehaviorFactory) void {
        _ = &this;
        this.initFields();
        this.basicAnimationInterfaceFactoryInterfaceArray = basicAnimationInterfaceFactoryInterfaceArray;
        this.animationBehaviorFactory = animationBehaviorFactory;
    }
    

    // throws Exception
    pub fn getInstance(self: *Self, instanceId: i32) ?*Animation {
        const size: i32 = @as(i32, @intCast(self.basicAnimationInterfaceFactoryInterfaceArray.len));
        const animationInterfaceArray: []?*IndexedAnimation = array_N66036: { const array_N66036_array = allocator.alloc(?*IndexedAnimation, @intCast(size)) catch unreachable; @memset(array_N66036_array, null); break :array_N66036 array_N66036_array; };
        {
            var index: i32 = 0;
            while (index < size) : (index += 1) {
            animationInterfaceArray[@intCast(index)] = Inheritance.upcast(@TypeOf(animationInterfaceArray[@intCast(index)]), Inheritance.cast(?*IndexedAnimation, Inheritance.call(self.basicAnimationInterfaceFactoryInterfaceArray[@intCast(index)].?, "getInstance", .{ instanceId })));
            }
        }
        return Inheritance.upcast(?*Animation, Inheritance.call(self, "getOrCreate", .{ animationInterfaceArray }));
    }
    

    pub fn getOrCreate(self: *Self, animationInterfaceArray: []?*IndexedAnimation) ?*Animation {
        return Inheritance.upcast(?*Animation, Inheritance.callStatic(SimultaneousCompoundIndexAnimation, "create2", .{ animationInterfaceArray, self.animationBehaviorFactory.?.getOrCreateInstance() }));
    }
    

    pub fn getBasicAnimationInterfaceFactoryInterfaceArray(self: *Self) []?*AnimationInterfaceFactoryInterface {
        return self.basicAnimationInterfaceFactoryInterfaceArray;
    }
    

    pub fn setInitialScale(self: *Self, scaleProperties: ?*ScaleProperties) void {
        _ = scaleProperties;
        _ = &self;
    }
};

