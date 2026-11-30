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
// package org.allbinary.data.tables.workflow

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const HashMap = @import("java/util/HashMap.zig").HashMap;
const BasicArrayList = @import("org/allbinary/util/BasicArrayList.zig").BasicArrayList;
const BasicArrayListD = @import("org/allbinary/util/BasicArrayListD.zig").BasicArrayListD;
const BasicDataTableInterface = @import("org/allbinary/data/tables/BasicDataTableInterface.zig").BasicDataTableInterface;
const WorkFlowInterface = @import("org/allbinary/logic/control/workflow/WorkFlowInterface.zig").WorkFlowInterface;
const LicensingException = @import("org/allbinary/logic/system/security/licensing/LicensingException.zig").LicensingException;
const Exception = @import("java/lang/Exception.zig").Exception;

// Java interface: an implementation is a pointer and a table of functions
pub const WorkFlowEntityInterface = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.data.tables.workflow.WorkFlowEntityInterface";
    pointer: *anyopaque,
    object: Object,
    base: BasicDataTableInterface,
    toStringFn: *const fn (pointer: *anyopaque) ?*String,
    getFn: *const fn (interface_pointer: *anyopaque, storeName: ?*String) ?*BasicArrayList,
    get2Fn: *const fn (interface_pointer: *anyopaque, name: ?*String, storeName: ?*String) ?*WorkFlowInterface,
    deleteFn: *const fn (interface_pointer: *anyopaque, name: ?*String, storeName: ?*String) void,
    insertFn: *const fn (interface_pointer: *anyopaque, values: ?*BasicArrayList) void,
    updateFn: *const fn (interface_pointer: *anyopaque, updatedValues: ?*HashMap) void,

    pub fn get(self: *Self, storeName: ?*String) ?*BasicArrayList {
        return self.getFn(self.pointer, storeName);
    }

    pub fn get2(self: *Self, name: ?*String, storeName: ?*String) ?*WorkFlowInterface {
        return self.get2Fn(self.pointer, name, storeName);
    }

    pub fn delete(self: *Self, name: ?*String, storeName: ?*String) void {
        return self.deleteFn(self.pointer, name, storeName);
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
            fn get(interface_pointer: *anyopaque, storeName: ?*String) ?*BasicArrayList {
                const implementation: ImplementationType = @ptrCast(@alignCast(interface_pointer));
                return Inheritance.upcast(?*BasicArrayList, Inheritance.call(implementation, "get", .{ storeName }));
            }
            fn get2(interface_pointer: *anyopaque, name: ?*String, storeName: ?*String) ?*WorkFlowInterface {
                const implementation: ImplementationType = @ptrCast(@alignCast(interface_pointer));
                return Inheritance.upcast(?*WorkFlowInterface, Inheritance.call(implementation, "get", .{ name, storeName }));
            }
            fn delete(interface_pointer: *anyopaque, name: ?*String, storeName: ?*String) void {
                const implementation: ImplementationType = @ptrCast(@alignCast(interface_pointer));
                return Inheritance.call(implementation, "delete", .{ name, storeName });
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
        this.* = .{ .pointer = object, .object = Object.of(object).?, .base = BasicDataTableInterface.of(object).?.*, .toStringFn = Methods.toString, .getFn = Methods.get, .get2Fn = Methods.get2, .deleteFn = Methods.delete, .insertFn = Methods.insert, .updateFn = Methods.update };
        return this;
    }
};

