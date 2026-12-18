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
// package org.allbinary.game.input

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const EventListenerInterface = @import("org/allbinary/logic/util/event/EventListenerInterface.zig").EventListenerInterface;
const CompleteMotionGestureInputEvent = @import("org/allbinary/game/input/CompleteMotionGestureInputEvent.zig").CompleteMotionGestureInputEvent;

// Java interface: an implementation is a pointer and a table of functions
pub const CompleteMotionGestureInputEventListenerInterface = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.game.input.CompleteMotionGestureInputEventListenerInterface";
    pointer: *anyopaque,
    object: Object,
    base: EventListenerInterface,
    toStringFn: *const fn (pointer: *anyopaque) ?*String,
    onCompleteMotionGestureInputEventFn: *const fn (interface_pointer: *anyopaque, completeMotionGestureInputEvent: ?*CompleteMotionGestureInputEvent) void,

    pub fn onCompleteMotionGestureInputEvent(self: *Self, completeMotionGestureInputEvent: ?*CompleteMotionGestureInputEvent) void {
        return self.onCompleteMotionGestureInputEventFn(self.pointer, completeMotionGestureInputEvent);
    }

    pub fn toString(self: *Self) ?*String {
        return self.toStringFn(self.pointer);
    }

    // The interface value of an object with the methods. Like a Java class a method can be declared by the object or a superclass.
    pub fn of(object: anytype) ?*Self {
        const ImplementationType = @TypeOf(object);
        if (comptime Inheritance.extendsInterface(ImplementationType, Self)) return Inheritance.interfaceBaseOf(Self, object);
        const Methods = struct {
            fn toString(pointer: *anyopaque) ?*String {
                const implementation: ImplementationType = @ptrCast(@alignCast(pointer));
                return String.valueOf(implementation);
            }
            fn onCompleteMotionGestureInputEvent(interface_pointer: *anyopaque, completeMotionGestureInputEvent: ?*CompleteMotionGestureInputEvent) void {
                const implementation: ImplementationType = @ptrCast(@alignCast(interface_pointer));
                return Inheritance.call(implementation, "onCompleteMotionGestureInputEvent", .{ completeMotionGestureInputEvent });
            }
        };
        const this = allocator.create(Self) catch unreachable;
        this.* = .{ .pointer = object, .object = Inheritance.thisObject(object).?, .base = EventListenerInterface.of(object).?.*, .toStringFn = Methods.toString, .onCompleteMotionGestureInputEventFn = Methods.onCompleteMotionGestureInputEvent };
        return this;
    }
};

