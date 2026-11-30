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
// package org.allbinary.business.init.db

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");

// Java interface: an implementation is a pointer and a table of functions
pub const DatabaseConnectionInfoInterface = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.business.init.db.DatabaseConnectionInfoInterface";
    pointer: *anyopaque,
    object: Object,
    toStringFn: *const fn (pointer: *anyopaque) ?*String,
    getUrlFn: *const fn (interface_pointer: *anyopaque) ?*String,
    getJdbcDriverFn: *const fn (interface_pointer: *anyopaque) ?*String,
    getNameFn: *const fn (interface_pointer: *anyopaque) ?*String,
    getUserNameFn: *const fn (interface_pointer: *anyopaque) ?*String,
    getPasswordFn: *const fn (interface_pointer: *anyopaque) ?*String,
    getHostFn: *const fn (interface_pointer: *anyopaque) ?*String,
    getSchemaFn: *const fn (interface_pointer: *anyopaque) ?*String,
    getServerFn: *const fn (interface_pointer: *anyopaque) ?*String,
    getPortFn: *const fn (interface_pointer: *anyopaque) ?*String,
    setJdbcDriverFn: *const fn (interface_pointer: *anyopaque, value: ?*String) void,
    setNameFn: *const fn (interface_pointer: *anyopaque, value: ?*String) void,
    setUserNameFn: *const fn (interface_pointer: *anyopaque, value: ?*String) void,
    setPasswordFn: *const fn (interface_pointer: *anyopaque, value: ?*String) void,
    setSchemaFn: *const fn (interface_pointer: *anyopaque, value: ?*String) void,
    setServerFn: *const fn (interface_pointer: *anyopaque, value: ?*String) void,
    setPortFn: *const fn (interface_pointer: *anyopaque, value: ?*String) void,
    getUserNameKeyFn: *const fn (interface_pointer: *anyopaque) ?*String,
    getPasswordKeyFn: *const fn (interface_pointer: *anyopaque) ?*String,

    pub fn getUrl(self: *Self) ?*String {
        return self.getUrlFn(self.pointer);
    }

    pub fn getJdbcDriver(self: *Self) ?*String {
        return self.getJdbcDriverFn(self.pointer);
    }

    pub fn getName(self: *Self) ?*String {
        return self.getNameFn(self.pointer);
    }

    pub fn getUserName(self: *Self) ?*String {
        return self.getUserNameFn(self.pointer);
    }

    pub fn getPassword(self: *Self) ?*String {
        return self.getPasswordFn(self.pointer);
    }

    pub fn getHost(self: *Self) ?*String {
        return self.getHostFn(self.pointer);
    }

    pub fn getSchema(self: *Self) ?*String {
        return self.getSchemaFn(self.pointer);
    }

    pub fn getServer(self: *Self) ?*String {
        return self.getServerFn(self.pointer);
    }

    pub fn getPort(self: *Self) ?*String {
        return self.getPortFn(self.pointer);
    }

    pub fn setJdbcDriver(self: *Self, value: ?*String) void {
        return self.setJdbcDriverFn(self.pointer, value);
    }

    pub fn setName(self: *Self, value: ?*String) void {
        return self.setNameFn(self.pointer, value);
    }

    pub fn setUserName(self: *Self, value: ?*String) void {
        return self.setUserNameFn(self.pointer, value);
    }

    pub fn setPassword(self: *Self, value: ?*String) void {
        return self.setPasswordFn(self.pointer, value);
    }

    pub fn setSchema(self: *Self, value: ?*String) void {
        return self.setSchemaFn(self.pointer, value);
    }

    pub fn setServer(self: *Self, value: ?*String) void {
        return self.setServerFn(self.pointer, value);
    }

    pub fn setPort(self: *Self, value: ?*String) void {
        return self.setPortFn(self.pointer, value);
    }

    pub fn getUserNameKey(self: *Self) ?*String {
        return self.getUserNameKeyFn(self.pointer);
    }

    pub fn getPasswordKey(self: *Self) ?*String {
        return self.getPasswordKeyFn(self.pointer);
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
            fn getUrl(interface_pointer: *anyopaque) ?*String {
                const implementation: ImplementationType = @ptrCast(@alignCast(interface_pointer));
                return Inheritance.upcast(?*String, Inheritance.receiver(implementation, "getUrl").getUrl());
            }
            fn getJdbcDriver(interface_pointer: *anyopaque) ?*String {
                const implementation: ImplementationType = @ptrCast(@alignCast(interface_pointer));
                return Inheritance.upcast(?*String, Inheritance.receiver(implementation, "getJdbcDriver").getJdbcDriver());
            }
            fn getName(interface_pointer: *anyopaque) ?*String {
                const implementation: ImplementationType = @ptrCast(@alignCast(interface_pointer));
                return Inheritance.upcast(?*String, Inheritance.receiver(implementation, "getName").getName());
            }
            fn getUserName(interface_pointer: *anyopaque) ?*String {
                const implementation: ImplementationType = @ptrCast(@alignCast(interface_pointer));
                return Inheritance.upcast(?*String, Inheritance.receiver(implementation, "getUserName").getUserName());
            }
            fn getPassword(interface_pointer: *anyopaque) ?*String {
                const implementation: ImplementationType = @ptrCast(@alignCast(interface_pointer));
                return Inheritance.upcast(?*String, Inheritance.receiver(implementation, "getPassword").getPassword());
            }
            fn getHost(interface_pointer: *anyopaque) ?*String {
                const implementation: ImplementationType = @ptrCast(@alignCast(interface_pointer));
                return Inheritance.upcast(?*String, Inheritance.receiver(implementation, "getHost").getHost());
            }
            fn getSchema(interface_pointer: *anyopaque) ?*String {
                const implementation: ImplementationType = @ptrCast(@alignCast(interface_pointer));
                return Inheritance.upcast(?*String, Inheritance.receiver(implementation, "getSchema").getSchema());
            }
            fn getServer(interface_pointer: *anyopaque) ?*String {
                const implementation: ImplementationType = @ptrCast(@alignCast(interface_pointer));
                return Inheritance.upcast(?*String, Inheritance.receiver(implementation, "getServer").getServer());
            }
            fn getPort(interface_pointer: *anyopaque) ?*String {
                const implementation: ImplementationType = @ptrCast(@alignCast(interface_pointer));
                return Inheritance.upcast(?*String, Inheritance.receiver(implementation, "getPort").getPort());
            }
            fn setJdbcDriver(interface_pointer: *anyopaque, value: ?*String) void {
                const implementation: ImplementationType = @ptrCast(@alignCast(interface_pointer));
                return Inheritance.call(implementation, "setJdbcDriver", .{ value });
            }
            fn setName(interface_pointer: *anyopaque, value: ?*String) void {
                const implementation: ImplementationType = @ptrCast(@alignCast(interface_pointer));
                return Inheritance.call(implementation, "setName", .{ value });
            }
            fn setUserName(interface_pointer: *anyopaque, value: ?*String) void {
                const implementation: ImplementationType = @ptrCast(@alignCast(interface_pointer));
                return Inheritance.call(implementation, "setUserName", .{ value });
            }
            fn setPassword(interface_pointer: *anyopaque, value: ?*String) void {
                const implementation: ImplementationType = @ptrCast(@alignCast(interface_pointer));
                return Inheritance.call(implementation, "setPassword", .{ value });
            }
            fn setSchema(interface_pointer: *anyopaque, value: ?*String) void {
                const implementation: ImplementationType = @ptrCast(@alignCast(interface_pointer));
                return Inheritance.call(implementation, "setSchema", .{ value });
            }
            fn setServer(interface_pointer: *anyopaque, value: ?*String) void {
                const implementation: ImplementationType = @ptrCast(@alignCast(interface_pointer));
                return Inheritance.call(implementation, "setServer", .{ value });
            }
            fn setPort(interface_pointer: *anyopaque, value: ?*String) void {
                const implementation: ImplementationType = @ptrCast(@alignCast(interface_pointer));
                return Inheritance.call(implementation, "setPort", .{ value });
            }
            fn getUserNameKey(interface_pointer: *anyopaque) ?*String {
                const implementation: ImplementationType = @ptrCast(@alignCast(interface_pointer));
                return Inheritance.upcast(?*String, Inheritance.receiver(implementation, "getUserNameKey").getUserNameKey());
            }
            fn getPasswordKey(interface_pointer: *anyopaque) ?*String {
                const implementation: ImplementationType = @ptrCast(@alignCast(interface_pointer));
                return Inheritance.upcast(?*String, Inheritance.receiver(implementation, "getPasswordKey").getPasswordKey());
            }
        };
        const this = allocator.create(Self) catch unreachable;
        this.* = .{ .pointer = object, .object = Object.of(object).?, .toStringFn = Methods.toString, .getUrlFn = Methods.getUrl, .getJdbcDriverFn = Methods.getJdbcDriver, .getNameFn = Methods.getName, .getUserNameFn = Methods.getUserName, .getPasswordFn = Methods.getPassword, .getHostFn = Methods.getHost, .getSchemaFn = Methods.getSchema, .getServerFn = Methods.getServer, .getPortFn = Methods.getPort, .setJdbcDriverFn = Methods.setJdbcDriver, .setNameFn = Methods.setName, .setUserNameFn = Methods.setUserName, .setPasswordFn = Methods.setPassword, .setSchemaFn = Methods.setSchema, .setServerFn = Methods.setServer, .setPortFn = Methods.setPort, .getUserNameKeyFn = Methods.getUserNameKey, .getPasswordKeyFn = Methods.getPasswordKey };
        return this;
    }
};

