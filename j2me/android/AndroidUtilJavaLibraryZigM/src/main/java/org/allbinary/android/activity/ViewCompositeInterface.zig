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
// package org.allbinary.android.activity

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
// const View = @import("android/view/View.zig").View;
const Runnable = @import("java/lang/Runnable.zig").Runnable;

// Java interface: an implementation is a pointer and a table of functions
pub const ViewCompositeInterface = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.android.activity.ViewCompositeInterface";
    pointer: *anyopaque,
    object: Object,
    toStringFn: *const fn (pointer: *anyopaque) ?*String,
    getRootViewFn: *const fn (interface_pointer: *anyopaque) ?*View,
    getViewFn: *const fn (interface_pointer: *anyopaque) ?*View,
    runOnUiThreadFn: *const fn (interface_pointer: *anyopaque, action: ?*Runnable) void,

    pub fn getRootView(self: *Self) ?*View {
        return self.getRootViewFn(self.pointer);
    }

    pub fn getView(self: *Self) ?*View {
        return self.getViewFn(self.pointer);
    }

    pub fn runOnUiThread(self: *Self, action: ?*Runnable) void {
        return self.runOnUiThreadFn(self.pointer, action);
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
            fn getRootView(interface_pointer: *anyopaque) ?*View {
                const implementation: ImplementationType = @ptrCast(@alignCast(interface_pointer));
                return Inheritance.upcast(?*View, Inheritance.receiver(implementation, "getRootView").getRootView());
            }
            fn getView(interface_pointer: *anyopaque) ?*View {
                const implementation: ImplementationType = @ptrCast(@alignCast(interface_pointer));
                return Inheritance.upcast(?*View, Inheritance.receiver(implementation, "getView").getView());
            }
            fn runOnUiThread(interface_pointer: *anyopaque, action: ?*Runnable) void {
                const implementation: ImplementationType = @ptrCast(@alignCast(interface_pointer));
                return Inheritance.call(implementation, "runOnUiThread", .{ action });
            }
        };
        const this = allocator.create(Self) catch unreachable;
        this.* = .{ .pointer = object, .object = Object.of(object).?, .toStringFn = Methods.toString, .getRootViewFn = Methods.getRootView, .getViewFn = Methods.getView, .runOnUiThreadFn = Methods.runOnUiThread };
        return this;
    }
};

