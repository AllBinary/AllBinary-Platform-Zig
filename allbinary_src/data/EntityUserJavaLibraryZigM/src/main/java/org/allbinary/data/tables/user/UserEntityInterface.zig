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
// package org.allbinary.data.tables.user

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const HashMap = @import("java/util/HashMap.zig").HashMap;
const BasicArrayList = @import("org/allbinary/util/BasicArrayList.zig").BasicArrayList;
const BasicArrayListD = @import("org/allbinary/util/BasicArrayListD.zig").BasicArrayListD;
const StoreFrontInterface = @import("org/allbinary/business/context/modules/storefront/StoreFrontInterface.zig").StoreFrontInterface;
const UserInterface = @import("org/allbinary/business/user/UserInterface.zig").UserInterface;
const UserRole = @import("org/allbinary/business/user/role/UserRole.zig").UserRole;
const BasicDataTableInterface = @import("org/allbinary/data/tables/BasicDataTableInterface.zig").BasicDataTableInterface;
const Exception = @import("java/lang/Exception.zig").Exception;

// Java interface: an implementation is a pointer and a table of functions
pub const UserEntityInterface = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.data.tables.user.UserEntityInterface";
    pointer: *anyopaque,
    object: Object,
    base: BasicDataTableInterface,
    toStringFn: *const fn (pointer: *anyopaque) ?*String,
    getAdministratorsFn: *const fn (interface_pointer: *anyopaque) ?*BasicArrayList,
    getStoreManagersFn: *const fn (interface_pointer: *anyopaque, storeFrontInterface: ?*StoreFrontInterface) ?*BasicArrayList,
    getCustomersFn: *const fn (interface_pointer: *anyopaque) ?*BasicArrayList,
    getUsersWithRoleFn: *const fn (interface_pointer: *anyopaque, userRole: ?*UserRole) ?*BasicArrayList,
    getUsersFn: *const fn (interface_pointer: *anyopaque, storeFrontInterface: ?*StoreFrontInterface) ?*BasicArrayList,
    getUserFn: *const fn (interface_pointer: *anyopaque, userName: ?*String) ?*UserInterface,
    loginFn: *const fn (interface_pointer: *anyopaque, userName: ?*String, password: ?*String) ?*String,
    deleteWhereFn: *const fn (interface_pointer: *anyopaque, key: ?*String, value: ?*String) void,
    insertFn: *const fn (interface_pointer: *anyopaque, values: ?*BasicArrayList) void,
    updateFn: *const fn (interface_pointer: *anyopaque, userName: ?*String, updatedValues: ?*HashMap) void,

    pub fn getAdministrators(self: *Self) ?*BasicArrayList {
        return self.getAdministratorsFn(self.pointer);
    }

    pub fn getStoreManagers(self: *Self, storeFrontInterface: ?*StoreFrontInterface) ?*BasicArrayList {
        return self.getStoreManagersFn(self.pointer, storeFrontInterface);
    }

    pub fn getCustomers(self: *Self) ?*BasicArrayList {
        return self.getCustomersFn(self.pointer);
    }

    pub fn getUsersWithRole(self: *Self, userRole: ?*UserRole) ?*BasicArrayList {
        return self.getUsersWithRoleFn(self.pointer, userRole);
    }

    pub fn getUsers(self: *Self, storeFrontInterface: ?*StoreFrontInterface) ?*BasicArrayList {
        return self.getUsersFn(self.pointer, storeFrontInterface);
    }

    pub fn getUser(self: *Self, userName: ?*String) ?*UserInterface {
        return self.getUserFn(self.pointer, userName);
    }

    pub fn login(self: *Self, userName: ?*String, password: ?*String) ?*String {
        return self.loginFn(self.pointer, userName, password);
    }

    pub fn deleteWhere(self: *Self, key: ?*String, value: ?*String) void {
        return self.deleteWhereFn(self.pointer, key, value);
    }

    pub fn insert(self: *Self, values: ?*BasicArrayList) void {
        return self.insertFn(self.pointer, values);
    }

    pub fn update(self: *Self, userName: ?*String, updatedValues: ?*HashMap) void {
        return self.updateFn(self.pointer, userName, updatedValues);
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
            fn getAdministrators(interface_pointer: *anyopaque) ?*BasicArrayList {
                const implementation: ImplementationType = @ptrCast(@alignCast(interface_pointer));
                return Inheritance.upcast(?*BasicArrayList, Inheritance.receiver(implementation, "getAdministrators").getAdministrators());
            }
            fn getStoreManagers(interface_pointer: *anyopaque, storeFrontInterface: ?*StoreFrontInterface) ?*BasicArrayList {
                const implementation: ImplementationType = @ptrCast(@alignCast(interface_pointer));
                return Inheritance.upcast(?*BasicArrayList, Inheritance.call(implementation, "getStoreManagers", .{ storeFrontInterface }));
            }
            fn getCustomers(interface_pointer: *anyopaque) ?*BasicArrayList {
                const implementation: ImplementationType = @ptrCast(@alignCast(interface_pointer));
                return Inheritance.upcast(?*BasicArrayList, Inheritance.receiver(implementation, "getCustomers").getCustomers());
            }
            fn getUsersWithRole(interface_pointer: *anyopaque, userRole: ?*UserRole) ?*BasicArrayList {
                const implementation: ImplementationType = @ptrCast(@alignCast(interface_pointer));
                return Inheritance.upcast(?*BasicArrayList, Inheritance.call(implementation, "getUsersWithRole", .{ userRole }));
            }
            fn getUsers(interface_pointer: *anyopaque, storeFrontInterface: ?*StoreFrontInterface) ?*BasicArrayList {
                const implementation: ImplementationType = @ptrCast(@alignCast(interface_pointer));
                return Inheritance.upcast(?*BasicArrayList, Inheritance.call(implementation, "getUsers", .{ storeFrontInterface }));
            }
            fn getUser(interface_pointer: *anyopaque, userName: ?*String) ?*UserInterface {
                const implementation: ImplementationType = @ptrCast(@alignCast(interface_pointer));
                return Inheritance.upcast(?*UserInterface, Inheritance.call(implementation, "getUser", .{ userName }));
            }
            fn login(interface_pointer: *anyopaque, userName: ?*String, password: ?*String) ?*String {
                const implementation: ImplementationType = @ptrCast(@alignCast(interface_pointer));
                return Inheritance.upcast(?*String, Inheritance.call(implementation, "login", .{ userName, password }));
            }
            fn deleteWhere(interface_pointer: *anyopaque, key: ?*String, value: ?*String) void {
                const implementation: ImplementationType = @ptrCast(@alignCast(interface_pointer));
                return Inheritance.call(implementation, "deleteWhere", .{ key, value });
            }
            fn insert(interface_pointer: *anyopaque, values: ?*BasicArrayList) void {
                const implementation: ImplementationType = @ptrCast(@alignCast(interface_pointer));
                return Inheritance.call(implementation, "insert", .{ values });
            }
            fn update(interface_pointer: *anyopaque, userName: ?*String, updatedValues: ?*HashMap) void {
                const implementation: ImplementationType = @ptrCast(@alignCast(interface_pointer));
                return Inheritance.call(implementation, "update", .{ userName, updatedValues });
            }
        };
        const this = allocator.create(Self) catch unreachable;
        this.* = .{ .pointer = object, .object = Object.of(object).?, .base = BasicDataTableInterface.of(object).?.*, .toStringFn = Methods.toString, .getAdministratorsFn = Methods.getAdministrators, .getStoreManagersFn = Methods.getStoreManagers, .getCustomersFn = Methods.getCustomers, .getUsersWithRoleFn = Methods.getUsersWithRole, .getUsersFn = Methods.getUsers, .getUserFn = Methods.getUser, .loginFn = Methods.login, .deleteWhereFn = Methods.deleteWhere, .insertFn = Methods.insert, .updateFn = Methods.update };
        return this;
    }
};

