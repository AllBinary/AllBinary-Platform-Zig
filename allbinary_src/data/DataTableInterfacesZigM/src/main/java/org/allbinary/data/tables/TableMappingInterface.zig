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
// package org.allbinary.data.tables

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const HashMap = @import("java/util/HashMap.zig").HashMap;
const BasicArrayList = @import("org/allbinary/util/BasicArrayList.zig").BasicArrayList;
const Exception = @import("java/lang/Exception.zig").Exception;

// Java interface: an implementation is a pointer and a table of functions
pub const TableMappingInterface = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.data.tables.TableMappingInterface";
    pointer: *anyopaque,
    object: Object,
    toStringFn: *const fn (pointer: *anyopaque) ?*String,
    getKeyFn: *const fn (interface_pointer: *anyopaque) ?Object,
    toVectorFn: *const fn (interface_pointer: *anyopaque) ?*BasicArrayList,
    toHashMapFn: *const fn (interface_pointer: *anyopaque) ?*HashMap,

    pub fn getKey(self: *Self) ?Object {
        return self.getKeyFn(self.pointer);
    }

    pub fn toVector(self: *Self) ?*BasicArrayList {
        return self.toVectorFn(self.pointer);
    }

    pub fn toHashMap(self: *Self) ?*HashMap {
        return self.toHashMapFn(self.pointer);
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
            fn getKey(interface_pointer: *anyopaque) ?Object {
                const implementation: ImplementationType = @ptrCast(@alignCast(interface_pointer));
                return Inheritance.upcast(?Object, Inheritance.receiver(implementation, "getKey").getKey());
            }
            fn toVector(interface_pointer: *anyopaque) ?*BasicArrayList {
                const implementation: ImplementationType = @ptrCast(@alignCast(interface_pointer));
                return Inheritance.upcast(?*BasicArrayList, Inheritance.receiver(implementation, "toVector").toVector());
            }
            fn toHashMap(interface_pointer: *anyopaque) ?*HashMap {
                const implementation: ImplementationType = @ptrCast(@alignCast(interface_pointer));
                return Inheritance.upcast(?*HashMap, Inheritance.receiver(implementation, "toHashMap").toHashMap());
            }
        };
        const this = allocator.create(Self) catch unreachable;
        this.* = .{ .pointer = object, .object = Object.of(object).?, .toStringFn = Methods.toString, .getKeyFn = Methods.getKey, .toVectorFn = Methods.toVector, .toHashMapFn = Methods.toHashMap };
        return this;
    }
};

