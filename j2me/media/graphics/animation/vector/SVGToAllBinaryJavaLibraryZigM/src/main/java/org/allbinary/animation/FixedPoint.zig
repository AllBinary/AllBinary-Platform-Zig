// Generated Code Do Not Modify
// package org.allbinary.animation

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");

pub const FixedPoint = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.animation.FixedPoint";
    ONE: i32 = 0,
    var instance: ?*FixedPoint = null;

    // Static fields with runtime initializers: call staticInit once at startup
    pub fn staticInit() void {
        instance = FixedPoint.create();
    }

    var jclinit_done: bool = false;
    pub fn jclinit() void {
        if (jclinit_done) return;
        jclinit_done = true;
        staticInit();
    }

    fn initFields(this: *Self) void {
        this.ONE = @as(i32, 1) << @intCast(16);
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
    

    pub fn getInstance() ?*FixedPoint {
        Self.jclinit();
        return Inheritance.upcast(?*FixedPoint, Inheritance.upcast(?*FixedPoint, FixedPoint.instance));
    }
    

    pub fn toFixed__double(self: *Self, val: f64) i32 {
        _ = &self;
        return @as(i32, @intFromFloat((val * 65536.0)));
    }
    

    // Java overloaded method with the same parameter count: Zig needs a different name
    pub fn toFixed__float(self: *Self, val: f32) i32 {
        _ = &self;
        return @as(i32, @intFromFloat((val * 65536.0)));
    }
    

    pub fn mul(self: *Self, a: i32, b: i32) i32 {
        _ = &self;
        return Inheritance.number(i32, ((Inheritance.number(i64, a) * Inheritance.number(i64, b)) >> @intCast(16)));
    }
    

    pub fn div(self: *Self, a: i32, b: i32) i32 {
        _ = &self;
        return Inheritance.number(i32, (@divTrunc(((Inheritance.number(i64, a)) << @intCast(16)), Inheritance.number(i64, b))));
    }
    

    pub fn toInt(self: *Self, fixed: i32) i32 {
        _ = &self;
        return fixed >> @intCast(16);
    }
};

