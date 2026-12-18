// Generated Code Do Not Modify
// package org.allbinary.animation

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const AngleFactory = @import("org/allbinary/math/AngleFactory.zig").AngleFactory;
const AngleInfo = @import("org/allbinary/math/AngleInfo.zig").AngleInfo;
const CircularIndexUtil = @import("org/allbinary/util/CircularIndexUtil.zig").CircularIndexUtil;
const AnimationBehavior = @import("org/allbinary/animation/AnimationBehavior.zig").AnimationBehavior;
const RotationAnimation = @import("org/allbinary/animation/RotationAnimation.zig").RotationAnimation;
const Exception = @import("java/lang/Exception.zig").Exception;

pub const NullRotationAnimation = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.animation.NullRotationAnimation";
    base: RotationAnimation = undefined,
    

    pub fn createTotalAngle(angleInfo: ?*AngleInfo, totalAngle: i16, animationBehavior: ?*AnimationBehavior) ?*NullRotationAnimation {
        return Inheritance.callStatic(NullRotationAnimation, "create3", .{ angleInfo, Inheritance.callStatic(CircularIndexUtil, "createInstance", .{ @divTrunc(totalAngle, Inheritance.call(Inheritance.call(angleInfo.?, "getAngleIncrementInfo", .{  }).?, "getAngleIncrement", .{  })) }), animationBehavior });
    }
    

    pub fn createQuarter(animationBehavior: ?*AnimationBehavior) ?*NullRotationAnimation {
        return Inheritance.callStatic(NullRotationAnimation, "create3", .{ Inheritance.callStatic(AngleInfo, "getInstance", .{ Inheritance.fieldPointer(AngleFactory.getInstance().?, "QUARTER_TOTAL_ANGLE").* }), Inheritance.callStatic(CircularIndexUtil, "createInstance", .{ 4 }), animationBehavior });
    }
    

    pub fn create3(angleInfo: ?*AngleInfo, circularIndexUtil: ?*CircularIndexUtil, animationBehavior: ?*AnimationBehavior) *Self {
        const this = allocator.create(Self) catch unreachable;
        this.* = .{};
        Inheritance.setDynamic(this);
        this.jinit3(angleInfo, circularIndexUtil, animationBehavior);
        return this;
    }

    pub fn jinit3(this: *Self, angleInfo: ?*AngleInfo, circularIndexUtil: ?*CircularIndexUtil, animationBehavior: ?*AnimationBehavior) void {
        _ = &this;
        Inheritance.construct(&this.base, "create3", .{ angleInfo, circularIndexUtil, animationBehavior });
        Inheritance.bindOverrides(this);
    }
    

    // throws Exception
    pub fn getAnimationSize(self: *Self) i32 {
        _ = &self;
        return 0;
    }
};

