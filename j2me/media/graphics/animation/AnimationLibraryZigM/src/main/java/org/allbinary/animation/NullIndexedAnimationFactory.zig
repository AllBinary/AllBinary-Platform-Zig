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
// package org.allbinary.animation

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const ScaleProperties = @import("org/allbinary/media/ScaleProperties.zig").ScaleProperties;
const Animation = @import("org/allbinary/animation/Animation.zig").Animation;
const AnimationInterfaceFactoryInterface = @import("org/allbinary/animation/AnimationInterfaceFactoryInterface.zig").AnimationInterfaceFactoryInterface;
const IndexedAnimation = @import("org/allbinary/animation/IndexedAnimation.zig").IndexedAnimation;
const NullIndexedAnimationInner = @import("org/allbinary/animation/NullIndexedAnimationInner.zig").NullIndexedAnimationInner;
const ProceduralAnimationInterfaceFactoryInterface = @import("org/allbinary/animation/ProceduralAnimationInterfaceFactoryInterface.zig").ProceduralAnimationInterfaceFactoryInterface;
const Exception = @import("java/lang/Exception.zig").Exception;

pub const NullIndexedAnimationFactory = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.animation.NullIndexedAnimationFactory";
    pub const java_virtual = true;
    pub const java_interfaces = .{ AnimationInterfaceFactoryInterface, ProceduralAnimationInterfaceFactoryInterface };
    jdynamic: ?Object = null,
    NULL_ANIMATION: ?*Animation = null,
    // Implements AnimationInterfaceFactoryInterface
    // Implements ProceduralAnimationInterfaceFactoryInterface
    pub var NULL_INDEXED_ANIMATION_ARRAY: []?*IndexedAnimation = &.{};
    var NULL_INDEXED_ANIMATION_FACTORY: ?*NullIndexedAnimationFactory = null;

    // Static fields with runtime initializers: call staticInit once at startup
    pub fn staticInit() void {
        NULL_INDEXED_ANIMATION_ARRAY = array_N65645: { const array_N65645_array = Inheritance.allocateArray(?*IndexedAnimation, @intCast(0)) catch unreachable; @memset(array_N65645_array, null); break :array_N65645 array_N65645_array; };
        NULL_INDEXED_ANIMATION_FACTORY = NullIndexedAnimationFactory.create();
    }

    var jclinit_state: u8 = 0;
    pub fn jclinit() void {
        if (@atomicLoad(u8, &jclinit_state, .acquire) == 2) return;
        Inheritance.classInitEnter();
        if (jclinit_state != 0) {
            Inheritance.classInitExit();
            return;
        }
        jclinit_state = 1;
        defer {
            @atomicStore(u8, &jclinit_state, 2, .release);
            Inheritance.classInitExit();
        }
        staticInit();
    }

    fn initFields(this: *Self) void {
        this.NULL_ANIMATION = Inheritance.upcast(?*Animation, NullIndexedAnimationInner.create());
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
        this.initFields();
    }
    

    pub fn getFactoryInstance() ?*NullIndexedAnimationFactory {
        Self.jclinit();
        return Inheritance.upcast(?*NullIndexedAnimationFactory, Inheritance.upcast(?*NullIndexedAnimationFactory, NullIndexedAnimationFactory.NULL_INDEXED_ANIMATION_FACTORY));
    }
    

    // throws Exception
    pub fn getInstance(self: *Self, instanceId: i32) ?*Animation {
        _ = instanceId;
        return Inheritance.upcast(?*Animation, self.NULL_ANIMATION);
    }
    

    // throws Exception
    pub fn getInstanceAnimation(self: *Self, animationInterface: ?*Animation) ?*Animation {
        _ = animationInterface;
        return Inheritance.upcast(?*Animation, self.NULL_ANIMATION);
    }
    

    pub fn setInitialScale(self: *Self, scaleProperties: ?*ScaleProperties) void {
        _ = scaleProperties;
        _ = &self;
    }
};

