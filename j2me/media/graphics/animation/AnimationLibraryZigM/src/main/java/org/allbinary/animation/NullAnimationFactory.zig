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
const Graphics = @import("javax/microedition/lcdui/Graphics.zig").Graphics;
const ScaleProperties = @import("org/allbinary/media/ScaleProperties.zig").ScaleProperties;
const Animation = @import("org/allbinary/animation/Animation.zig").Animation;
const AnimationInterfaceFactoryInterface = @import("org/allbinary/animation/AnimationInterfaceFactoryInterface.zig").AnimationInterfaceFactoryInterface;
const ProceduralAnimationInterfaceFactoryInterface = @import("org/allbinary/animation/ProceduralAnimationInterfaceFactoryInterface.zig").ProceduralAnimationInterfaceFactoryInterface;
const Exception = @import("java/lang/Exception.zig").Exception;

pub const NullAnimationFactory = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.animation.NullAnimationFactory";
    pub const java_virtual = true;
    pub const java_interfaces = .{ AnimationInterfaceFactoryInterface, ProceduralAnimationInterfaceFactoryInterface };
    jdynamic: ?Object = null,
    NULL_ANIMATION: ?*Animation = null,
    EMPTY_ARRAY: []?*Animation = &.{},
    // Implements AnimationInterfaceFactoryInterface
    // Implements ProceduralAnimationInterfaceFactoryInterface
    pub var NULL_NOT_FOR_USE_ANIMATION_FACTORY: ?*NullAnimationFactory = null;
    var NULL_ANIMATION_FACTORY: ?*NullAnimationFactory = null;

    // Static fields with runtime initializers: call staticInit once at startup
    pub fn staticInit() void {
        NULL_NOT_FOR_USE_ANIMATION_FACTORY = NullAnimationFactory.create();
        NULL_ANIMATION_FACTORY = NullAnimationFactory.create();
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
        this.NULL_ANIMATION = Inheritance.upcast(?*Animation, Anonymous1.create(this));
        this.EMPTY_ARRAY = array_N65895: { const array_N65895_array = Inheritance.allocateArray(?*Animation, @intCast(0)) catch unreachable; @memset(array_N65895_array, null); break :array_N65895 array_N65895_array; };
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
    

    pub fn getFactoryInstance() ?*NullAnimationFactory {
        Self.jclinit();
        return Inheritance.upcast(?*NullAnimationFactory, Inheritance.upcast(?*NullAnimationFactory, NullAnimationFactory.NULL_ANIMATION_FACTORY));
    }
    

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

    // Java anonymous class body: new Animation() { ... }
    pub const Anonymous1 = struct {
        const Self1 = @This();
        pub const java_name = "org.allbinary.animation.NullAnimationFactory$1";
        base: Animation = undefined,
        jouter: ?*Self = null,

        pub fn create(jouter: ?*Self) *Self1 {
            const this = allocator.create(Self1) catch unreachable;
            this.* = .{};
            this.jouter = jouter;
            Inheritance.setDynamic(this);
            Inheritance.construct(&this.base, "create", .{ });
            Inheritance.bindOverrides(this);
            return this;
        }
        

        pub fn paintXY(jself: *Self1, graphics: ?*Graphics, x: i32, y: i32) void {
            const self = jself.jouter.?;
            _ = &self;
            _ = &jself;
            _ = graphics;
            _ = x;
            _ = y;
            _ = &self;
        }
    };
};

