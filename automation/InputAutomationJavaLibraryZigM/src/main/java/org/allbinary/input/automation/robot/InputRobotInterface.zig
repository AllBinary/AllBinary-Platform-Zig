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
// package org.allbinary.input.automation.robot

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
// const BufferedImage = @import("java/awt/image/BufferedImage.zig").BufferedImage;
// const HelpSet = @import("javax/help/HelpSet.zig").HelpSet;
const Integer = @import("java/lang/Integer.zig").Integer;
const Exception = @import("java/lang/Exception.zig").Exception;

// Java interface: an implementation is a pointer and a table of functions
pub const InputRobotInterface = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.input.automation.robot.InputRobotInterface";
    pointer: *anyopaque,
    object: Object,
    getNameFn: *const fn (interface_pointer: *anyopaque) ?*String,
    getHelpSetFn: *const fn (interface_pointer: *anyopaque) ?*HelpSet,
    createScreenCaptureFn: *const fn (interface_pointer: *anyopaque, screenRect: ?*Rectangle) ?*BufferedImage,
    delayFn: *const fn (interface_pointer: *anyopaque, ms: ?*Integer) void,
    getAutoDelayFn: *const fn (interface_pointer: *anyopaque) ?*Integer,
    getPixelColorFn: *const fn (interface_pointer: *anyopaque, x: ?*Integer, y: ?*Integer) ?*Color,
    isAutoWaitForIdleFn: *const fn (interface_pointer: *anyopaque) bool,
    keyPressFn: *const fn (interface_pointer: *anyopaque, keycode: ?*Integer) void,
    keyReleaseFn: *const fn (interface_pointer: *anyopaque, keycode: ?*Integer) void,
    getMousePointFn: *const fn (interface_pointer: *anyopaque) ?*Point,
    mouseMove2Fn: *const fn (interface_pointer: *anyopaque, x: ?*Integer, y: ?*Integer) void,
    mousePressFn: *const fn (interface_pointer: *anyopaque, buttons: ?*Integer) void,
    mouseReleaseFn: *const fn (interface_pointer: *anyopaque, buttons: ?*Integer) void,
    mouseWheelFn: *const fn (interface_pointer: *anyopaque, wheelAmt: ?*Integer) void,
    setAutoDelayFn: *const fn (interface_pointer: *anyopaque, ms: ?*Integer) void,
    setAutoWaitForIdleFn: *const fn (interface_pointer: *anyopaque, isOn: bool) void,
    toStringFn: *const fn (interface_pointer: *anyopaque) ?*String,
    waitForIdleFn: *const fn (interface_pointer: *anyopaque) void,
    mouseMoveFn: *const fn (interface_pointer: *anyopaque, point: ?*Point) void,
    mouseMoveToTargetFn: *const fn (interface_pointer: *anyopaque, rectangle: ?*Rectangle) void,
    mouseMoveToTarget3Fn: *const fn (interface_pointer: *anyopaque, rectangle: ?*Rectangle, x: ?*Integer, y: ?*Integer) void,

    pub fn getName(self: *Self) ?*String {
        return self.getNameFn(self.pointer);
    }

    pub fn getHelpSet(self: *Self) ?*HelpSet {
        return self.getHelpSetFn(self.pointer);
    }

    pub fn createScreenCapture(self: *Self, screenRect: ?*Rectangle) ?*BufferedImage {
        return self.createScreenCaptureFn(self.pointer, screenRect);
    }

    pub fn delay(self: *Self, ms: ?*Integer) void {
        return self.delayFn(self.pointer, ms);
    }

    pub fn getAutoDelay(self: *Self) ?*Integer {
        return self.getAutoDelayFn(self.pointer);
    }

    pub fn getPixelColor(self: *Self, x: ?*Integer, y: ?*Integer) ?*Color {
        return self.getPixelColorFn(self.pointer, x, y);
    }

    pub fn isAutoWaitForIdle(self: *Self) bool {
        return self.isAutoWaitForIdleFn(self.pointer);
    }

    pub fn keyPress(self: *Self, keycode: ?*Integer) void {
        return self.keyPressFn(self.pointer, keycode);
    }

    pub fn keyRelease(self: *Self, keycode: ?*Integer) void {
        return self.keyReleaseFn(self.pointer, keycode);
    }

    pub fn getMousePoint(self: *Self) ?*Point {
        return self.getMousePointFn(self.pointer);
    }

    pub fn mouseMove2(self: *Self, x: ?*Integer, y: ?*Integer) void {
        return self.mouseMove2Fn(self.pointer, x, y);
    }

    pub fn mousePress(self: *Self, buttons: ?*Integer) void {
        return self.mousePressFn(self.pointer, buttons);
    }

    pub fn mouseRelease(self: *Self, buttons: ?*Integer) void {
        return self.mouseReleaseFn(self.pointer, buttons);
    }

    pub fn mouseWheel(self: *Self, wheelAmt: ?*Integer) void {
        return self.mouseWheelFn(self.pointer, wheelAmt);
    }

    pub fn setAutoDelay(self: *Self, ms: ?*Integer) void {
        return self.setAutoDelayFn(self.pointer, ms);
    }

    pub fn setAutoWaitForIdle(self: *Self, isOn: bool) void {
        return self.setAutoWaitForIdleFn(self.pointer, isOn);
    }

    pub fn toString(self: *Self) ?*String {
        return self.toStringFn(self.pointer);
    }

    pub fn waitForIdle(self: *Self) void {
        return self.waitForIdleFn(self.pointer);
    }

    pub fn mouseMove(self: *Self, point: ?*Point) void {
        return self.mouseMoveFn(self.pointer, point);
    }

    pub fn mouseMoveToTarget(self: *Self, rectangle: ?*Rectangle) void {
        return self.mouseMoveToTargetFn(self.pointer, rectangle);
    }

    pub fn mouseMoveToTarget3(self: *Self, rectangle: ?*Rectangle, x: ?*Integer, y: ?*Integer) void {
        return self.mouseMoveToTarget3Fn(self.pointer, rectangle, x, y);
    }

    // The interface value of an object with the methods. Like a Java class a method can be declared by the object or a superclass.
    pub fn of(object: anytype) ?*Self {
        const ImplementationType = @TypeOf(object);
        if (comptime Inheritance.extendsInterface(ImplementationType, Self)) return Inheritance.interfaceBaseOf(Self, object);
        const Methods = struct {
            fn getName(interface_pointer: *anyopaque) ?*String {
                const implementation: ImplementationType = @ptrCast(@alignCast(interface_pointer));
                return Inheritance.upcast(?*String, Inheritance.receiver(implementation, "getName").getName());
            }
            fn getHelpSet(interface_pointer: *anyopaque) ?*HelpSet {
                const implementation: ImplementationType = @ptrCast(@alignCast(interface_pointer));
                return Inheritance.upcast(?*HelpSet, Inheritance.receiver(implementation, "getHelpSet").getHelpSet());
            }
            fn createScreenCapture(interface_pointer: *anyopaque, screenRect: ?*Rectangle) ?*BufferedImage {
                const implementation: ImplementationType = @ptrCast(@alignCast(interface_pointer));
                return Inheritance.upcast(?*BufferedImage, Inheritance.call(implementation, "createScreenCapture", .{ screenRect }));
            }
            fn delay(interface_pointer: *anyopaque, ms: ?*Integer) void {
                const implementation: ImplementationType = @ptrCast(@alignCast(interface_pointer));
                return Inheritance.call(implementation, "delay", .{ ms });
            }
            fn getAutoDelay(interface_pointer: *anyopaque) ?*Integer {
                const implementation: ImplementationType = @ptrCast(@alignCast(interface_pointer));
                return Inheritance.upcast(?*Integer, Inheritance.receiver(implementation, "getAutoDelay").getAutoDelay());
            }
            fn getPixelColor(interface_pointer: *anyopaque, x: ?*Integer, y: ?*Integer) ?*Color {
                const implementation: ImplementationType = @ptrCast(@alignCast(interface_pointer));
                return Inheritance.upcast(?*Color, Inheritance.call(implementation, "getPixelColor", .{ x, y }));
            }
            fn isAutoWaitForIdle(interface_pointer: *anyopaque) bool {
                const implementation: ImplementationType = @ptrCast(@alignCast(interface_pointer));
                return Inheritance.receiver(implementation, "isAutoWaitForIdle").isAutoWaitForIdle();
            }
            fn keyPress(interface_pointer: *anyopaque, keycode: ?*Integer) void {
                const implementation: ImplementationType = @ptrCast(@alignCast(interface_pointer));
                return Inheritance.call(implementation, "keyPress", .{ keycode });
            }
            fn keyRelease(interface_pointer: *anyopaque, keycode: ?*Integer) void {
                const implementation: ImplementationType = @ptrCast(@alignCast(interface_pointer));
                return Inheritance.call(implementation, "keyRelease", .{ keycode });
            }
            fn getMousePoint(interface_pointer: *anyopaque) ?*Point {
                const implementation: ImplementationType = @ptrCast(@alignCast(interface_pointer));
                return Inheritance.upcast(?*Point, Inheritance.receiver(implementation, "getMousePoint").getMousePoint());
            }
            fn mouseMove2(interface_pointer: *anyopaque, x: ?*Integer, y: ?*Integer) void {
                const implementation: ImplementationType = @ptrCast(@alignCast(interface_pointer));
                return Inheritance.call(implementation, "mouseMove", .{ x, y });
            }
            fn mousePress(interface_pointer: *anyopaque, buttons: ?*Integer) void {
                const implementation: ImplementationType = @ptrCast(@alignCast(interface_pointer));
                return Inheritance.call(implementation, "mousePress", .{ buttons });
            }
            fn mouseRelease(interface_pointer: *anyopaque, buttons: ?*Integer) void {
                const implementation: ImplementationType = @ptrCast(@alignCast(interface_pointer));
                return Inheritance.call(implementation, "mouseRelease", .{ buttons });
            }
            fn mouseWheel(interface_pointer: *anyopaque, wheelAmt: ?*Integer) void {
                const implementation: ImplementationType = @ptrCast(@alignCast(interface_pointer));
                return Inheritance.call(implementation, "mouseWheel", .{ wheelAmt });
            }
            fn setAutoDelay(interface_pointer: *anyopaque, ms: ?*Integer) void {
                const implementation: ImplementationType = @ptrCast(@alignCast(interface_pointer));
                return Inheritance.call(implementation, "setAutoDelay", .{ ms });
            }
            fn setAutoWaitForIdle(interface_pointer: *anyopaque, isOn: bool) void {
                const implementation: ImplementationType = @ptrCast(@alignCast(interface_pointer));
                return Inheritance.call(implementation, "setAutoWaitForIdle", .{ isOn });
            }
            fn toString(interface_pointer: *anyopaque) ?*String {
                const implementation: ImplementationType = @ptrCast(@alignCast(interface_pointer));
                return Inheritance.upcast(?*String, Inheritance.receiver(implementation, "toString").toString());
            }
            fn waitForIdle(interface_pointer: *anyopaque) void {
                const implementation: ImplementationType = @ptrCast(@alignCast(interface_pointer));
                return Inheritance.receiver(implementation, "waitForIdle").waitForIdle();
            }
            fn mouseMove(interface_pointer: *anyopaque, point: ?*Point) void {
                const implementation: ImplementationType = @ptrCast(@alignCast(interface_pointer));
                return Inheritance.call(implementation, "mouseMove", .{ point });
            }
            fn mouseMoveToTarget(interface_pointer: *anyopaque, rectangle: ?*Rectangle) void {
                const implementation: ImplementationType = @ptrCast(@alignCast(interface_pointer));
                return Inheritance.call(implementation, "mouseMoveToTarget", .{ rectangle });
            }
            fn mouseMoveToTarget3(interface_pointer: *anyopaque, rectangle: ?*Rectangle, x: ?*Integer, y: ?*Integer) void {
                const implementation: ImplementationType = @ptrCast(@alignCast(interface_pointer));
                return Inheritance.call(implementation, "mouseMoveToTarget", .{ rectangle, x, y });
            }
        };
        const this = allocator.create(Self) catch unreachable;
        this.* = .{ .pointer = object, .object = Object.of(object).?, .getNameFn = Methods.getName, .getHelpSetFn = Methods.getHelpSet, .createScreenCaptureFn = Methods.createScreenCapture, .delayFn = Methods.delay, .getAutoDelayFn = Methods.getAutoDelay, .getPixelColorFn = Methods.getPixelColor, .isAutoWaitForIdleFn = Methods.isAutoWaitForIdle, .keyPressFn = Methods.keyPress, .keyReleaseFn = Methods.keyRelease, .getMousePointFn = Methods.getMousePoint, .mouseMove2Fn = Methods.mouseMove2, .mousePressFn = Methods.mousePress, .mouseReleaseFn = Methods.mouseRelease, .mouseWheelFn = Methods.mouseWheel, .setAutoDelayFn = Methods.setAutoDelay, .setAutoWaitForIdleFn = Methods.setAutoWaitForIdle, .toStringFn = Methods.toString, .waitForIdleFn = Methods.waitForIdle, .mouseMoveFn = Methods.mouseMove, .mouseMoveToTargetFn = Methods.mouseMoveToTarget, .mouseMoveToTarget3Fn = Methods.mouseMoveToTarget3 };
        return this;
    }
};

