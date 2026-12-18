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
// package org.allbinary.logic.math.vector

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const NoDecimalTrigTable = @import("org/allbinary/math/NoDecimalTrigTable.zig").NoDecimalTrigTable;

pub const AxisMathVectorUtil = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.logic.math.vector.AxisMathVectorUtil";
    pub const java_virtual = true;
    jdynamic: ?Object = null,
    noDecimalTrigTable: ?*NoDecimalTrigTable = null,
    var instance: ?*AxisMathVectorUtil = null;

    // Static fields with runtime initializers: call staticInit once at startup
    pub fn staticInit() void {
        instance = AxisMathVectorUtil.create();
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
        this.noDecimalTrigTable = Inheritance.upcast(?*NoDecimalTrigTable, NoDecimalTrigTable.getInstance());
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
    

    pub fn getInstance() ?*AxisMathVectorUtil {
        Self.jclinit();
        return Inheritance.upcast(?*AxisMathVectorUtil, Inheritance.upcast(?*AxisMathVectorUtil, AxisMathVectorUtil.instance));
    }
    

    pub fn calculateX(self: *Self, magnitude: i64, angle: i32) i64 {
        return Inheritance.divide(Inheritance.arithmetic(.multiply, magnitude, Inheritance.call(self.noDecimalTrigTable.?, "cos", .{ angle })), 10);
    }
    

    pub fn calculateY(self: *Self, magnitude: i64, angle: i32) i64 {
        return Inheritance.divide(Inheritance.arithmetic(.multiply, magnitude, Inheritance.call(self.noDecimalTrigTable.?, "sin", .{ angle })), 10);
    }
    

    pub fn calculateZ(self: *Self, magnitude: i64, otherAngle: i32) i64 {
        return Inheritance.divide(Inheritance.arithmetic(.multiply, magnitude, Inheritance.call(self.noDecimalTrigTable.?, "sin", .{ otherAngle })), 10);
    }
};

