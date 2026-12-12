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
// package org.allbinary.input

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const ForcedLogUtil = @import("org/allbinary/logic/communication/log/ForcedLogUtil.zig").ForcedLogUtil;
const LogUtil = @import("org/allbinary/logic/communication/log/LogUtil.zig").LogUtil;
const CommonStrings = @import("org/allbinary/string/CommonStrings.zig").CommonStrings;
const AllBinarySensorListener = @import("org/allbinary/input/AllBinarySensorListener.zig").AllBinarySensorListener;
const Exception = @import("java/lang/Exception.zig").Exception;

pub const AllBinarySensor = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.input.AllBinarySensor";
    pub const java_virtual = true;
    pub const java_interfaces = .{ AllBinarySensorListener };
    jdynamic: ?Object = null,
    logUtil: ?*LogUtil = null,
    commonStrings: ?*CommonStrings = null,
    // Implements AllBinarySensorListener
    pub var NULL_ALLBINARY_SENSOR: ?*AllBinarySensor = null;
    var max: i32 = 100;

    // Static fields with runtime initializers: call staticInit once at startup
    pub fn staticInit() void {
        NULL_ALLBINARY_SENSOR = AllBinarySensor.create();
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
        this.logUtil = Inheritance.upcast(?*LogUtil, LogUtil.getInstance());
        this.commonStrings = Inheritance.upcast(?*CommonStrings, CommonStrings.getInstance());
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
    

    pub fn init(self: *Self) void {
        _ = &self;
    }
    

    // throws Exception
    pub fn update(self: *Self) void {
        _ = &self;
    }
    

    pub fn setMax(max_: i32) void {
        Self.jclinit();
        AllBinarySensor.max = Inheritance.upcast(@TypeOf(AllBinarySensor.max), max_);
    }
    

    pub fn getMax() i32 {
        Self.jclinit();
        return AllBinarySensor.max;
    }
    

    pub fn getId(self: *Self) i32 {
        _ = &self;
        return AllBinarySensor.getMax();
    }
    

    pub fn shutdown(self: *Self) void {
        _ = Inheritance.call(self.logUtil.?, "putF", .{ Inheritance.fieldPointer(self.commonStrings.?, "START").*, self, String.literal("shutdown") });
    }
    

    pub fn onSensorChange(self: *Self) void {
        _ = Inheritance.callStatic(ForcedLogUtil, "log", .{ Inheritance.fieldPointer(self.commonStrings.?, "NOT_IMPLEMENTED").*, self });
    }
};

