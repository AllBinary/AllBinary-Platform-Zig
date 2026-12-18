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
// package org.allbinary.android.input.motion

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const AnalogControllerConfigurationEvent = @import("org/allbinary/android/input/motion/event/AnalogControllerConfigurationEvent.zig").AnalogControllerConfigurationEvent;
const AnalogControllerConfigurationEventHandler = @import("org/allbinary/android/input/motion/event/AnalogControllerConfigurationEventHandler.zig").AnalogControllerConfigurationEventHandler;
const ScaleFactorFactory = @import("org/allbinary/logic/math/ScaleFactorFactory.zig").ScaleFactorFactory;
const Exception = @import("java/lang/Exception.zig").Exception;

pub const AnalogControllerConfigurationFactory = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.android.input.motion.AnalogControllerConfigurationFactory";
    pub const java_virtual = true;
    jdynamic: ?Object = null,
    SCALE_FACTOR: i32 = 0,
    SCALE_VALUE: i32 = 0,
    available: bool = false,
    analogControllerConfigurationEvent: ?*AnalogControllerConfigurationEvent = null,
    var instance: ?*AnalogControllerConfigurationFactory = null;

    // Static fields with runtime initializers: call staticInit once at startup
    pub fn staticInit() void {
        instance = AnalogControllerConfigurationFactory.create();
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
        this.SCALE_FACTOR = Inheritance.fieldPointer(ScaleFactorFactory.getInstance().?, "DEFAULT_SCALE_FACTOR").*;
        this.SCALE_VALUE = Inheritance.fieldPointer(ScaleFactorFactory.getInstance().?, "DEFAULT_SCALE_VALUE").*;
        this.available = false;
        this.analogControllerConfigurationEvent = Inheritance.callStatic(AnalogControllerConfigurationEvent, "create1", .{ this });
    }
    

    pub fn getInstance() ?*AnalogControllerConfigurationFactory {
        Self.jclinit();
        return Inheritance.upcast(?*AnalogControllerConfigurationFactory, Inheritance.upcast(?*AnalogControllerConfigurationFactory, AnalogControllerConfigurationFactory.instance));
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
    

    pub fn isAvailable(self: *Self) bool {
        return self.available;
    }
    

    // throws Exception
    pub fn setAvailable(self: *Self, available: bool) void {
        self.available = available;
        _ = Inheritance.call(AnalogControllerConfigurationEventHandler.getInstance().?, "fireEvent", .{ self.analogControllerConfigurationEvent });
    }
};

