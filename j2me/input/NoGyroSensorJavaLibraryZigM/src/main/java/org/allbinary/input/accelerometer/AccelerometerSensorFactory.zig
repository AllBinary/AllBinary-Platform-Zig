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
// package org.allbinary.input.accelerometer

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const Features = @import("org/allbinary/game/configuration/feature/Features.zig").Features;
const SensorFeatureFactory = @import("org/allbinary/game/configuration/feature/SensorFeatureFactory.zig").SensorFeatureFactory;
const AllBinaryOrientationSensor = @import("org/allbinary/input/gyro/AllBinaryOrientationSensor.zig").AllBinaryOrientationSensor;
const NoAccelerometerSensor = @import("org/allbinary/input/accelerometer/NoAccelerometerSensor.zig").NoAccelerometerSensor;
const Exception = @import("java/lang/Exception.zig").Exception;

pub const AccelerometerSensorFactory = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.input.accelerometer.AccelerometerSensorFactory";
    pub const java_virtual = true;
    jdynamic: ?Object = null,
    var allBinaryAccelerometerSensor: ?*AllBinaryOrientationSensor = null;

    // Static fields with runtime initializers: call staticInit once at startup
    pub fn staticInit() void {
        allBinaryAccelerometerSensor = Inheritance.upcast(?*AllBinaryOrientationSensor, (jclinit_N65706: { Inheritance.clinit(AllBinaryOrientationSensor); break :jclinit_N65706 Inheritance.Declaring(AllBinaryOrientationSensor, "NULL_ALLBINARY_ORIENTATION_SENSOR").NULL_ALLBINARY_ORIENTATION_SENSOR; }));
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
        const features: ?*Features = Inheritance.upcast(?*Features, Features.getInstance());
        const sensorFeatureFactory: ?*SensorFeatureFactory = Inheritance.upcast(?*SensorFeatureFactory, SensorFeatureFactory.getInstance());
        if (Inheritance.call(features.?, "isFeature", .{ Inheritance.fieldPointer(sensorFeatureFactory.?, "ORIENTATION_SENSORS").* })) {
            { std.debug.print("java.lang.Exception: {s}\n", .{String.text(String.literal("No Orientation Sensors"))}); return; }
        } else if (Inheritance.call(features.?, "isFeature", .{ Inheritance.fieldPointer(sensorFeatureFactory.?, "SIMULATED_ORIENTATION_SENSORS").* })) {
            { std.debug.print("java.lang.Exception: {s}\n", .{String.text(String.literal("No Simulation Sensors"))}); return; }
        } else if (Inheritance.call(features.?, "isFeature", .{ Inheritance.fieldPointer(sensorFeatureFactory.?, "NO_ORIENTATION").* })) {
            AccelerometerSensorFactory.allBinaryAccelerometerSensor = Inheritance.upcast(@TypeOf(AccelerometerSensorFactory.allBinaryAccelerometerSensor), NoAccelerometerSensor.create());
        } else {
            { std.debug.print("java.lang.Exception: {s}\n", .{String.text(String.literal("Not Such SensorFeature"))}); return; }
        }
    }
    

    pub fn getInstance() ?*AllBinaryOrientationSensor {
        Self.jclinit();
        return Inheritance.upcast(?*AllBinaryOrientationSensor, Inheritance.upcast(?*AllBinaryOrientationSensor, AccelerometerSensorFactory.allBinaryAccelerometerSensor));
    }
};

