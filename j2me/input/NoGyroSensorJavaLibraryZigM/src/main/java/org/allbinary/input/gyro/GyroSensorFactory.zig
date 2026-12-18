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
// package org.allbinary.input.gyro

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const AllBinaryOrientationSensor = @import("org/allbinary/input/gyro/AllBinaryOrientationSensor.zig").AllBinaryOrientationSensor;
const NoGyroSensor = @import("org/allbinary/input/gyro/NoGyroSensor.zig").NoGyroSensor;
const Exception = @import("java/lang/Exception.zig").Exception;

pub const GyroSensorFactory = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.input.gyro.GyroSensorFactory";
    pub const java_virtual = true;
    jdynamic: ?Object = null,
    var allBinaryGyroSensor: ?*AllBinaryOrientationSensor = null;

    // Static fields with runtime initializers: call staticInit once at startup
    pub fn staticInit() void {
        allBinaryGyroSensor = Inheritance.upcast(?*AllBinaryOrientationSensor, (jclinit_N65599: { Inheritance.clinit(AllBinaryOrientationSensor); break :jclinit_N65599 Inheritance.Declaring(AllBinaryOrientationSensor, "NULL_ALLBINARY_ORIENTATION_SENSOR").NULL_ALLBINARY_ORIENTATION_SENSOR; }));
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
    

    // throws Exception
    pub fn init() void {
        Self.jclinit();
        GyroSensorFactory.allBinaryGyroSensor = Inheritance.upcast(@TypeOf(GyroSensorFactory.allBinaryGyroSensor), NoGyroSensor.create());
    }
    

    pub fn getInstance() ?*AllBinaryOrientationSensor {
        Self.jclinit();
        return Inheritance.upcast(?*AllBinaryOrientationSensor, Inheritance.upcast(?*AllBinaryOrientationSensor, GyroSensorFactory.allBinaryGyroSensor));
    }
};

