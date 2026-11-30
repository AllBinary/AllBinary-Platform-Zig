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
// package org.allbinary.data.tables.user.address

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const StreetAddress = @import("org/allbinary/business/user/address/StreetAddress.zig").StreetAddress;
const BasicDataTableInterface = @import("org/allbinary/data/tables/BasicDataTableInterface.zig").BasicDataTableInterface;
const Integer = @import("java/lang/Integer.zig").Integer;

// Java interface: an implementation is a pointer and a table of functions
pub const StreetAddressesEntityInterface = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.data.tables.user.address.StreetAddressesEntityInterface";
    pointer: *anyopaque,
    object: Object,
    base: BasicDataTableInterface,
    toStringFn: *const fn (pointer: *anyopaque) ?*String,
    removeFn: *const fn (interface_pointer: *anyopaque, index: ?*Integer) void,
    addFn: *const fn (interface_pointer: *anyopaque, address: ?*StreetAddress) void,
    updateFn: *const fn (interface_pointer: *anyopaque, address: ?*StreetAddress) void,
    getLastIdFn: *const fn (interface_pointer: *anyopaque) ?*String,
    getDefaultFn: *const fn (interface_pointer: *anyopaque) ?*StreetAddress,
    setDefaultFn: *const fn (interface_pointer: *anyopaque, value: ?*String) void,

    pub fn remove(self: *Self, index: ?*Integer) void {
        return self.removeFn(self.pointer, index);
    }

    pub fn add(self: *Self, address: ?*StreetAddress) void {
        return self.addFn(self.pointer, address);
    }

    pub fn update(self: *Self, address: ?*StreetAddress) void {
        return self.updateFn(self.pointer, address);
    }

    pub fn getLastId(self: *Self) ?*String {
        return self.getLastIdFn(self.pointer);
    }

    pub fn getDefault(self: *Self) ?*StreetAddress {
        return self.getDefaultFn(self.pointer);
    }

    pub fn setDefault(self: *Self, value: ?*String) void {
        return self.setDefaultFn(self.pointer, value);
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
            fn remove(interface_pointer: *anyopaque, index: ?*Integer) void {
                const implementation: ImplementationType = @ptrCast(@alignCast(interface_pointer));
                return Inheritance.call(implementation, "remove", .{ index });
            }
            fn add(interface_pointer: *anyopaque, address: ?*StreetAddress) void {
                const implementation: ImplementationType = @ptrCast(@alignCast(interface_pointer));
                return Inheritance.call(implementation, "add", .{ address });
            }
            fn update(interface_pointer: *anyopaque, address: ?*StreetAddress) void {
                const implementation: ImplementationType = @ptrCast(@alignCast(interface_pointer));
                return Inheritance.call(implementation, "update", .{ address });
            }
            fn getLastId(interface_pointer: *anyopaque) ?*String {
                const implementation: ImplementationType = @ptrCast(@alignCast(interface_pointer));
                return Inheritance.upcast(?*String, Inheritance.receiver(implementation, "getLastId").getLastId());
            }
            fn getDefault(interface_pointer: *anyopaque) ?*StreetAddress {
                const implementation: ImplementationType = @ptrCast(@alignCast(interface_pointer));
                return Inheritance.upcast(?*StreetAddress, Inheritance.receiver(implementation, "getDefault").getDefault());
            }
            fn setDefault(interface_pointer: *anyopaque, value: ?*String) void {
                const implementation: ImplementationType = @ptrCast(@alignCast(interface_pointer));
                return Inheritance.call(implementation, "setDefault", .{ value });
            }
        };
        const this = allocator.create(Self) catch unreachable;
        this.* = .{ .pointer = object, .object = Object.of(object).?, .base = BasicDataTableInterface.of(object).?.*, .toStringFn = Methods.toString, .removeFn = Methods.remove, .addFn = Methods.add, .updateFn = Methods.update, .getLastIdFn = Methods.getLastId, .getDefaultFn = Methods.getDefault, .setDefaultFn = Methods.setDefault };
        return this;
    }
};

