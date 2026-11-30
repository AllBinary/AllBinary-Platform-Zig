// Generated Code Do Not Modify
// package org.allbinary.animation

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const AnimationBehavior = @import("org/allbinary/animation/AnimationBehavior.zig").AnimationBehavior;
const IndexedAnimation = @import("org/allbinary/animation/IndexedAnimation.zig").IndexedAnimation;
const Exception = @import("java/lang/Exception.zig").Exception;

pub const NullIndexedAnimation = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.animation.NullIndexedAnimation";
    base: IndexedAnimation = undefined,
    

    pub fn create1(animationBehavior: ?*AnimationBehavior) *Self {
        const this = allocator.create(Self) catch unreachable;
        this.* = .{};
        Inheritance.setDynamic(this);
        this.jinit1(animationBehavior);
        return this;
    }

    pub fn jinit1(this: *Self, animationBehavior: ?*AnimationBehavior) void {
        _ = &this;
        Inheritance.construct(&this.base, "create1", .{ animationBehavior });
        Inheritance.bindOverrides(this);
    }
    

    // throws Exception
    pub fn getAnimationSize(self: *Self) i32 {
        _ = &self;
        return 0;
    }
};

