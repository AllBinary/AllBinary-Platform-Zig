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
// package org.allbinary.animation.special

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const Graphics = @import("javax/microedition/lcdui/Graphics.zig").Graphics;
const AnimationBehavior = @import("org/allbinary/animation/AnimationBehavior.zig").AnimationBehavior;
const IndexedAnimation = @import("org/allbinary/animation/IndexedAnimation.zig").IndexedAnimation;
const IndexedAnimationBehavior = @import("org/allbinary/animation/IndexedAnimationBehavior.zig").IndexedAnimationBehavior;
const BasicColor = @import("org/allbinary/graphics/color/BasicColor.zig").BasicColor;
const BasicColorFactory = @import("org/allbinary/graphics/color/BasicColorFactory.zig").BasicColorFactory;
const DisplayInfoSingleton = @import("org/allbinary/graphics/displayable/DisplayInfoSingleton.zig").DisplayInfoSingleton;
const ABSystemWrapper = @import("org/allbinary/logic/ABSystemWrapper.zig").ABSystemWrapper;
const PrimitiveIntUtil = @import("org/allbinary/logic/math/PrimitiveIntUtil.zig").PrimitiveIntUtil;
const SpecialAnimation = @import("org/allbinary/animation/special/SpecialAnimation.zig").SpecialAnimation;
const Integer = @import("java/lang/Integer.zig").Integer;

pub const TitleAnimation = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.animation.special.TitleAnimation";
    base: SpecialAnimation = undefined,
    systemWrapper: ?*ABSystemWrapper = null,
    deltaX: f32 = 0.0,
    deltaY: f32 = 0.0,
    deltaZ: f32 = 0.0,
    basicColorArray: []?*BasicColor = &.{},
    dxArray: []i32 = &.{},
    dyArray: []i32 = &.{},
    widthP: i32 = 0,
    animationInterfaceArray: []?*IndexedAnimation = &.{},
    sizeP: i32 = 0,
    y: i32 = 0,
    lastFrameStartTime: i64 = 0,
    displayInfoSingleton: ?*DisplayInfoSingleton = null,
    CLEAR_COLOR: ?*BasicColor = null,

    fn initFields(this: *Self) void {
        this.systemWrapper = Inheritance.upcast(?*ABSystemWrapper, ABSystemWrapper.getInstance());
        this.deltaX = 0.0;
        this.deltaY = 0.0;
        this.deltaZ = 0.0;
        
        
        
        
        
        
        
        
        this.displayInfoSingleton = Inheritance.upcast(?*DisplayInfoSingleton, DisplayInfoSingleton.getInstance());
        this.CLEAR_COLOR = Inheritance.upcast(?*BasicColor, BasicColorFactory.getInstance().?.CLEAR_COLOR);
    }
    

    pub fn createAnimation(animationInterfaceArray: []?*IndexedAnimation, basicColorArray: []?*BasicColor, dxArray: []i32, dyArray: []i32, y: i32, width: i32) ?*TitleAnimation {
        return Inheritance.callStatic(TitleAnimation, "create7", .{ animationInterfaceArray, basicColorArray, dxArray, dyArray, y, width, Inheritance.callStatic(IndexedAnimationBehavior, "create2", .{ 1, 250 }) });
    }
    

    pub fn create7(animationInterfaceArray: []?*IndexedAnimation, basicColorArray: []?*BasicColor, dxArray: []i32, dyArray: []i32, y: i32, width: i32, animationBehavior: ?*AnimationBehavior) *Self {
        const this = allocator.create(Self) catch unreachable;
        this.* = .{};
        Inheritance.setDynamic(this);
        this.jinit7(animationInterfaceArray, basicColorArray, dxArray, dyArray, y, width, animationBehavior);
        return this;
    }

    pub fn jinit7(this: *Self, animationInterfaceArray: []?*IndexedAnimation, basicColorArray: []?*BasicColor, dxArray: []i32, dyArray: []i32, y: i32, width: i32, animationBehavior: ?*AnimationBehavior) void {
        _ = &this;
        Inheritance.construct(&this.base, "create1", .{ animationBehavior });
        this.initFields();
        this.lastFrameStartTime = Inheritance.call(this.systemWrapper.?, "currentTimeMillis", .{  });
        this.animationInterfaceArray = animationInterfaceArray;
        this.sizeP = @as(i32, @intCast(this.animationInterfaceArray.len));
        this.basicColorArray = basicColorArray;
        this.dxArray = dxArray;
        this.dyArray = dyArray;
        this.y = y;
        this.widthP = width;
        _ = Inheritance.call(this, "reset", .{  });
        Inheritance.bindOverrides(this);
    }
    

    pub fn nextFrame(self: *Self) void {
        const currentTime: i64 = Inheritance.call(self.systemWrapper.?, "currentTimeMillis", .{  });
        const totalTimeElapsed: i64 = currentTime - self.lastFrameStartTime;
        const indexedAnimationBehavior: ?*IndexedAnimationBehavior = Inheritance.upcast(?*IndexedAnimationBehavior, Inheritance.cast(?*IndexedAnimationBehavior, Inheritance.call(self, "getAnimationBehavior", .{  })));
        if (Inheritance.arithmetic(.greater, totalTimeElapsed, Inheritance.fieldPointer(indexedAnimationBehavior.?, "frameDelayTime").*)) {
            _ = Inheritance.call(self, "previousFrame", .{  });
            self.lastFrameStartTime = currentTime;
        }
        if (Inheritance.call(self.animationInterfaceArray[@intCast(0)].?, "getFrame", .{  }) == 0) {
            Inheritance.fieldPointer(indexedAnimationBehavior.?, "loopIndex").* += 1;
        }
    }
    

    pub fn isComplete(self: *Self) bool {
        const indexedAnimationBehavior: ?*IndexedAnimationBehavior = Inheritance.upcast(?*IndexedAnimationBehavior, Inheritance.cast(?*IndexedAnimationBehavior, Inheritance.call(self, "getAnimationBehavior", .{  })));
        if (Inheritance.fieldPointer(indexedAnimationBehavior.?, "loopTotal").* == -1 or Inheritance.arithmetic(.less, Inheritance.fieldPointer(indexedAnimationBehavior.?, "loopIndex").*, Inheritance.fieldPointer(indexedAnimationBehavior.?, "loopTotal").*) or Inheritance.call(self, "getFrame", .{  }) != 0) {
            return false;
        } else {
            return true;
        }
    }
    

    pub fn setSequence(self: *Self, sequence: []i32) void {
        _ = sequence;
        _ = &self;
    }
    

    pub fn getSequence(self: *Self) []i32 {
        _ = &self;
        return PrimitiveIntUtil.getArrayInstance();
    }
    

    pub fn getSize(self: *Self) i32 {
        return Inheritance.call(self.animationInterfaceArray[@intCast(0)].?, "getSize", .{  });
    }
    

    pub fn getFrame(self: *Self) i32 {
        return Inheritance.call(self.animationInterfaceArray[@intCast(0)].?, "getFrame", .{  });
    }
    

    pub fn setFrame(self: *Self, frame: i32) void {
        {
            var index: i32 = 0;
            while (index < self.sizeP) : (index += 1) {
            _ = Inheritance.call(self.animationInterfaceArray[@intCast(index)].?, "setFrame", .{ frame });
            }
        }
    }
    

    pub fn setLastFrame(self: *Self) void {
        _ = Inheritance.call(self, "setFrame", .{ Inheritance.call(self, "getSize", .{  }) - 1 });
    }
    

    pub fn reset(self: *Self) void {
        _ = Inheritance.call(self, "setLastFrame", .{  });
        const indexedAnimationBehavior: ?*IndexedAnimationBehavior = Inheritance.upcast(?*IndexedAnimationBehavior, (Inheritance.cast(?*IndexedAnimationBehavior, Inheritance.call(self, "getAnimationBehavior", .{  }))));
        _ = Inheritance.call(indexedAnimationBehavior.?, "reset", .{  });
    }
    

    pub fn previousFrame(self: *Self) void {
        {
            var index: i32 = 0;
            while (index < self.sizeP) : (index += 1) {
            _ = Inheritance.call(self.animationInterfaceArray[@intCast(index)].?, "previousFrame", .{  });
            }
        }
    }
    

    pub fn paintFrameXY(self: *Self, graphics: ?*Graphics, frame: i32, x: i32, y: i32) void {
        _ = Inheritance.call(self, "setFrame", .{ frame });
        _ = Inheritance.call(self, "paintXY", .{ graphics, x, y });
    }
    

    pub fn paintXY(self: *Self, graphics: ?*Graphics, ax: i32, ay: i32) void {
        _ = ax;
        _ = ay;
        var x: i32 = 0;
        if (self.widthP != @as(i32, std.math.minInt(i32))) {
            x = (Inheritance.divide((Inheritance.arithmetic(.subtract, Inheritance.call(self.displayInfoSingleton.?, "getLastWidth", .{  }), self.widthP)), 2));
        }
        var deltaX: i32 = 0;
        var deltaY: i32 = 0;
        {
            var index: i32 = 0;
            while (index < self.sizeP) : (index += 1) {
            deltaX = self.dxArray[@intCast(index)] + x;
            deltaY = self.dyArray[@intCast(index)] + self.y;
            if (!Object.same(self.basicColorArray[@intCast(index)], self.CLEAR_COLOR)) {
                _ = Inheritance.call(Inheritance.fieldPointer(self, "basicSetColorUtil").*.?, "setBasicColorP", .{ graphics, self.basicColorArray[@intCast(index)] });
            }
            _ = Inheritance.call(self.animationInterfaceArray[@intCast(index)].?, "paintXY", .{ graphics, deltaX, deltaY });
            }
        }
    }
};

