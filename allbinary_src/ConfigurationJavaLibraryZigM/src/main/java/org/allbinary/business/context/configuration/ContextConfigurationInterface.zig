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
// package org.allbinary.business.context.configuration

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const EmailServerConfigurationInterface = @import("org/allbinary/logic/communication/smtp/configuration/server/EmailServerConfigurationInterface.zig").EmailServerConfigurationInterface;

// Java interface: an implementation is a pointer and a table of functions
pub const ContextConfigurationInterface = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.business.context.configuration.ContextConfigurationInterface";
    pointer: *anyopaque,
    object: Object,
    toStringFn: *const fn (pointer: *anyopaque) ?*String,
    getEmailServerConfigurationInterfaceFn: *const fn (interface_pointer: *anyopaque) ?*EmailServerConfigurationInterface,
    setEmailServerConfigurationInterfaceFn: *const fn (interface_pointer: *anyopaque, emailServerConfigurationInterface: ?*EmailServerConfigurationInterface) void,

    pub fn getEmailServerConfigurationInterface(self: *Self) ?*EmailServerConfigurationInterface {
        return self.getEmailServerConfigurationInterfaceFn(self.pointer);
    }

    pub fn setEmailServerConfigurationInterface(self: *Self, emailServerConfigurationInterface: ?*EmailServerConfigurationInterface) void {
        return self.setEmailServerConfigurationInterfaceFn(self.pointer, emailServerConfigurationInterface);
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
            fn getEmailServerConfigurationInterface(interface_pointer: *anyopaque) ?*EmailServerConfigurationInterface {
                const implementation: ImplementationType = @ptrCast(@alignCast(interface_pointer));
                return Inheritance.upcast(?*EmailServerConfigurationInterface, Inheritance.receiver(implementation, "getEmailServerConfigurationInterface").getEmailServerConfigurationInterface());
            }
            fn setEmailServerConfigurationInterface(interface_pointer: *anyopaque, emailServerConfigurationInterface: ?*EmailServerConfigurationInterface) void {
                const implementation: ImplementationType = @ptrCast(@alignCast(interface_pointer));
                return Inheritance.call(implementation, "setEmailServerConfigurationInterface", .{ emailServerConfigurationInterface });
            }
        };
        const this = allocator.create(Self) catch unreachable;
        this.* = .{ .pointer = object, .object = Object.of(object).?, .toStringFn = Methods.toString, .getEmailServerConfigurationInterfaceFn = Methods.getEmailServerConfigurationInterface, .setEmailServerConfigurationInterfaceFn = Methods.setEmailServerConfigurationInterface };
        return this;
    }
};

