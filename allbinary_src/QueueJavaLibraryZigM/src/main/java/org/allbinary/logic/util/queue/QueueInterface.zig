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
// package org.allbinary.logic.util.queue

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const Exception = @import("java/lang/Exception.zig").Exception;

// Java interface: an implementation is a pointer and a table of functions
pub const QueueInterface = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.logic.util.queue.QueueInterface";
    pointer: *anyopaque,
    object: Object,
    toStringFn: *const fn (pointer: *anyopaque) ?*String,
    offerFn: *const fn (interface_pointer: *anyopaque, anyType: ?Object) bool,
    remove1Fn: *const fn (interface_pointer: *anyopaque, anyType: ?Object) void,
    removeFn: *const fn (interface_pointer: *anyopaque) ?Object,

    pub fn offer(self: *Self, anyType: ?Object) bool {
        return self.offerFn(self.pointer, anyType);
    }

    pub fn remove1(self: *Self, anyType: ?Object) void {
        return self.remove1Fn(self.pointer, anyType);
    }

    pub fn remove(self: *Self) ?Object {
        return self.removeFn(self.pointer);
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
            fn offer(interface_pointer: *anyopaque, anyType: ?Object) bool {
                const implementation: ImplementationType = @ptrCast(@alignCast(interface_pointer));
                return Inheritance.call(implementation, "offer", .{ anyType });
            }
            fn remove1(interface_pointer: *anyopaque, anyType: ?Object) void {
                const implementation: ImplementationType = @ptrCast(@alignCast(interface_pointer));
                return Inheritance.call(implementation, "remove", .{ anyType });
            }
            fn remove(interface_pointer: *anyopaque) ?Object {
                const implementation: ImplementationType = @ptrCast(@alignCast(interface_pointer));
                return Inheritance.upcast(?Object, Inheritance.receiver(implementation, "remove").remove());
            }
        };
        const this = allocator.create(Self) catch unreachable;
        this.* = .{ .pointer = object, .object = Object.of(object).?, .toStringFn = Methods.toString, .offerFn = Methods.offer, .remove1Fn = Methods.remove1, .removeFn = Methods.remove };
        return this;
    }
};

