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
// package org.allbinary.data.tables.context.module.storefronts

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const HashMap = @import("java/util/HashMap.zig").HashMap;
const BasicArrayList = @import("org/allbinary/util/BasicArrayList.zig").BasicArrayList;
const BasicArrayListD = @import("org/allbinary/util/BasicArrayListD.zig").BasicArrayListD;
const StoreFrontInterface = @import("org/allbinary/business/context/modules/storefront/StoreFrontInterface.zig").StoreFrontInterface;
const BasicDataTableInterface = @import("org/allbinary/data/tables/BasicDataTableInterface.zig").BasicDataTableInterface;
const Exception = @import("java/lang/Exception.zig").Exception;

// Java interface: an implementation is a pointer and a table of functions
pub const StoreFrontsEntityInterface = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.data.tables.context.module.storefronts.StoreFrontsEntityInterface";
    pointer: *anyopaque,
    object: Object,
    base: BasicDataTableInterface,
    toStringFn: *const fn (pointer: *anyopaque) ?*String,
    getStoreFrontInterfaceFn: *const fn (interface_pointer: *anyopaque, name: ?*String) ?*StoreFrontInterface,
    getStoreFrontNamesFn: *const fn (interface_pointer: *anyopaque) ?*BasicArrayList,
    deleteFn: *const fn (interface_pointer: *anyopaque, value: ?*String) void,
    insertFn: *const fn (interface_pointer: *anyopaque, values: ?*BasicArrayList) void,
    updateFn: *const fn (interface_pointer: *anyopaque, updatedValues: ?*HashMap) void,

    pub fn getStoreFrontInterface(self: *Self, name: ?*String) ?*StoreFrontInterface {
        return self.getStoreFrontInterfaceFn(self.pointer, name);
    }

    pub fn getStoreFrontNames(self: *Self) ?*BasicArrayList {
        return self.getStoreFrontNamesFn(self.pointer);
    }

    pub fn delete(self: *Self, value: ?*String) void {
        return self.deleteFn(self.pointer, value);
    }

    pub fn insert(self: *Self, values: ?*BasicArrayList) void {
        return self.insertFn(self.pointer, values);
    }

    pub fn update(self: *Self, updatedValues: ?*HashMap) void {
        return self.updateFn(self.pointer, updatedValues);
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
            fn getStoreFrontInterface(interface_pointer: *anyopaque, name: ?*String) ?*StoreFrontInterface {
                const implementation: ImplementationType = @ptrCast(@alignCast(interface_pointer));
                return Inheritance.upcast(?*StoreFrontInterface, Inheritance.call(implementation, "getStoreFrontInterface", .{ name }));
            }
            fn getStoreFrontNames(interface_pointer: *anyopaque) ?*BasicArrayList {
                const implementation: ImplementationType = @ptrCast(@alignCast(interface_pointer));
                return Inheritance.upcast(?*BasicArrayList, Inheritance.receiver(implementation, "getStoreFrontNames").getStoreFrontNames());
            }
            fn delete(interface_pointer: *anyopaque, value: ?*String) void {
                const implementation: ImplementationType = @ptrCast(@alignCast(interface_pointer));
                return Inheritance.call(implementation, "delete", .{ value });
            }
            fn insert(interface_pointer: *anyopaque, values: ?*BasicArrayList) void {
                const implementation: ImplementationType = @ptrCast(@alignCast(interface_pointer));
                return Inheritance.call(implementation, "insert", .{ values });
            }
            fn update(interface_pointer: *anyopaque, updatedValues: ?*HashMap) void {
                const implementation: ImplementationType = @ptrCast(@alignCast(interface_pointer));
                return Inheritance.call(implementation, "update", .{ updatedValues });
            }
        };
        const this = allocator.create(Self) catch unreachable;
        this.* = .{ .pointer = object, .object = Object.of(object).?, .base = BasicDataTableInterface.of(object).?.*, .toStringFn = Methods.toString, .getStoreFrontInterfaceFn = Methods.getStoreFrontInterface, .getStoreFrontNamesFn = Methods.getStoreFrontNames, .deleteFn = Methods.delete, .insertFn = Methods.insert, .updateFn = Methods.update };
        return this;
    }
};

