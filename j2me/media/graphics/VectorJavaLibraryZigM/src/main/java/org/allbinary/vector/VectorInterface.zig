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
// package org.allbinary.vector

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");

// Java interface: an implementation is a pointer and a table of functions
pub const VectorInterface = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.vector.VectorInterface";
    pointer: *anyopaque,
    object: Object,
    toStringFn: *const fn (pointer: *anyopaque) ?*String,
    getPointsFn: *const fn (interface_pointer: *anyopaque, frame: i32) [][]i32,
    setPointsFn: *const fn (interface_pointer: *anyopaque, currentPoints: [][][]i32) void,

    pub fn getPoints(self: *Self, frame: i32) [][]i32 {
        return self.getPointsFn(self.pointer, frame);
    }

    pub fn setPoints(self: *Self, currentPoints: [][][]i32) void {
        return self.setPointsFn(self.pointer, currentPoints);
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
            fn getPoints(interface_pointer: *anyopaque, frame: i32) [][]i32 {
                const implementation: ImplementationType = @ptrCast(@alignCast(interface_pointer));
                return Inheritance.call(implementation, "getPoints", .{ frame });
            }
            fn setPoints(interface_pointer: *anyopaque, currentPoints: [][][]i32) void {
                const implementation: ImplementationType = @ptrCast(@alignCast(interface_pointer));
                return Inheritance.call(implementation, "setPoints", .{ currentPoints });
            }
        };
        const this = allocator.create(Self) catch unreachable;
        this.* = .{ .pointer = object, .object = Inheritance.thisObject(object).?, .toStringFn = Methods.toString, .getPointsFn = Methods.getPoints, .setPointsFn = Methods.setPoints };
        return this;
    }
};

