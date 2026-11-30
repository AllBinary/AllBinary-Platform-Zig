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
// package org.allbinary.input.motion.button

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
// const Activity = @import("android/app/Activity.zig").Activity;
// const Configuration = @import("android/content/res/Configuration.zig").Configuration;
const CommonStrings = @import("org/allbinary/string/CommonStrings.zig").CommonStrings;
const PreLogUtil = @import("org/allbinary/logic/communication/log/PreLogUtil.zig").PreLogUtil;
const TouchScreenFactory = @import("org/allbinary/input/motion/button/TouchScreenFactory.zig").TouchScreenFactory;
const TouchScreenTypesFactory = @import("org/allbinary/input/motion/button/TouchScreenTypesFactory.zig").TouchScreenTypesFactory;

pub const TouchScreenTypeFactory = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.input.motion.button.TouchScreenTypeFactory";
    var instance: ?*TouchScreenTypeFactory = null;

    // Static fields with runtime initializers: call staticInit once at startup
    pub fn staticInit() void {
        instance = TouchScreenTypeFactory.create();
    }

    var jclinit_done: bool = false;
    pub fn jclinit() void {
        if (jclinit_done) return;
        jclinit_done = true;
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
    

    pub fn getInstance() ?*TouchScreenTypeFactory {
        Self.jclinit();
        return Inheritance.upcast(?*TouchScreenTypeFactory, Inheritance.upcast(?*TouchScreenTypeFactory, TouchScreenTypeFactory.instance));
    }
    

    pub fn update(self: *Self, activity: ?*Activity) void {
        const commonStrings: ?*CommonStrings = Inheritance.upcast(?*CommonStrings, CommonStrings.getInstance());
        const touchScreenFactory: ?*TouchScreenFactory = Inheritance.upcast(?*TouchScreenFactory, TouchScreenFactory.getInstance());
        const touchScreenTypesFactory: ?*TouchScreenTypesFactory = Inheritance.upcast(?*TouchScreenTypesFactory, TouchScreenTypesFactory.getInstance());
        const configuration: ?*Configuration = Inheritance.upcast(?*Configuration, Inheritance.receiverOf(activity.?.getResources().?, "getConfiguration").getConfiguration());
        const touchScreen: i32 = Inheritance.fieldPointer(configuration.?, "touchscreen").*;
        if (touchScreen == (jclinit_N66064: { Inheritance.clinit(Configuration); break :jclinit_N66064 Inheritance.Declaring(Configuration, "TOUCHSCREEN_FINGER").TOUCHSCREEN_FINGER; })) {
            _ = Inheritance.call(touchScreenFactory.?, "setTouchScreenType", .{ Inheritance.fieldPointer(touchScreenTypesFactory.?, "FINGER").* });
            if (!touchScreenFactory.?.isTouch()) {
                _ = Inheritance.callStatic(PreLogUtil, "put", .{ String.literal("Not Really Exception: This indicates that a touch screen does exist but is not API8 so we will try it"), self, Inheritance.fieldPointer(commonStrings.?, "PROCESS").* });
                _ = Inheritance.call(touchScreenFactory.?, "setTouch", .{ true });
            }
        } else if (touchScreen == (jclinit_N66096: { Inheritance.clinit(Configuration); break :jclinit_N66096 Inheritance.Declaring(Configuration, "TOUCHSCREEN_STYLUS").TOUCHSCREEN_STYLUS; })) {
            _ = Inheritance.call(touchScreenFactory.?, "setTouchScreenType", .{ Inheritance.fieldPointer(touchScreenTypesFactory.?, "STYLUS").* });
            if (!touchScreenFactory.?.isTouch()) {
                _ = Inheritance.callStatic(PreLogUtil, "put", .{ String.literal("Not Really Exception: This indicates that a touch screen does exist but is not API8 so we will try it"), self, Inheritance.fieldPointer(commonStrings.?, "PROCESS").* });
                _ = Inheritance.call(touchScreenFactory.?, "setTouch", .{ true });
            }
        } else if (touchScreen == (jclinit_N66128: { Inheritance.clinit(Configuration); break :jclinit_N66128 Inheritance.Declaring(Configuration, "TOUCHSCREEN_NOTOUCH").TOUCHSCREEN_NOTOUCH; })) {
            _ = Inheritance.call(touchScreenFactory.?, "setTouchScreenType", .{ Inheritance.fieldPointer(touchScreenTypesFactory.?, "NOTOUCH").* });
        } else if (touchScreen == (jclinit_N66160: { Inheritance.clinit(Configuration); break :jclinit_N66160 Inheritance.Declaring(Configuration, "TOUCHSCREEN_UNDEFINED").TOUCHSCREEN_UNDEFINED; })) {
            _ = Inheritance.call(touchScreenFactory.?, "setTouchScreenType", .{ Inheritance.fieldPointer(touchScreenTypesFactory.?, "UNDEFINED").* });
        }
    }
};

