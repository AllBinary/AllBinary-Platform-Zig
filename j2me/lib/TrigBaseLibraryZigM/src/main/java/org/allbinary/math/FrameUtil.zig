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
// package org.allbinary.math

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const JsType = @import("jsinterop/annotations/JsType.zig").JsType;
const JsMethod = @import("jsinterop/annotations/JsMethod.zig").JsMethod;
const JsConstructor = @import("jsinterop/annotations/JsConstructor.zig").JsConstructor;
const AngleFactory = @import("org/allbinary/math/AngleFactory.zig").AngleFactory;

pub const FrameUtil = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.math.FrameUtil";
    pub const java_virtual = true;
    jdynamic: ?Object = null,
    var instance: ?*FrameUtil = null;

    // Static fields with runtime initializers: call staticInit once at startup
    pub fn staticInit() void {
        instance = FrameUtil.create();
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
    

    pub fn getInstance() ?*FrameUtil {
        Self.jclinit();
        return Inheritance.upcast(?*FrameUtil, Inheritance.upcast(?*FrameUtil, FrameUtil.instance));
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
    }
    

    pub fn getFrameForAngle(self: *Self, angle: i16, angleIncrement: i32) i32 {
        return @divTrunc(Inheritance.call(self, "adjustAngleToFrameAngle", .{ Inheritance.number(i32, angle) }), angleIncrement);
    }
    

    pub fn getFrameAngle(self: *Self, frame: i32, angleIncrement: i32) i32 {
        const frameAngle: i32 = angleIncrement * frame - 90;
        return Inheritance.call(self, "adjustAngleToFrameAngle", .{ frameAngle });
    }
    

    pub fn adjustAngleToFrameAngle(self: *Self, currentAngleParameter: i32) i32 {
        var currentAngle = currentAngleParameter;
        _ = &self;
        const angleFactory: ?*AngleFactory = Inheritance.upcast(?*AngleFactory, AngleFactory.getInstance());
        if (currentAngle > 359) {
            currentAngle = (Inheritance.arithmetic(.subtract, currentAngle, Inheritance.fieldPointer(angleFactory.?, "TOTAL_ANGLE").*));
            while (currentAngle > 359) {
                currentAngle = (Inheritance.arithmetic(.subtract, currentAngle, Inheritance.fieldPointer(angleFactory.?, "TOTAL_ANGLE").*));
            }
        }
        if (currentAngle < 0) {
            currentAngle = (Inheritance.plus(currentAngle, Inheritance.fieldPointer(angleFactory.?, "TOTAL_ANGLE").*));
            while (currentAngle < 0) {
                currentAngle = (Inheritance.plus(currentAngle, Inheritance.fieldPointer(angleFactory.?, "TOTAL_ANGLE").*));
            }
        }
        return currentAngle;
    }
};

