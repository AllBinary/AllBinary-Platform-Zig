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
// package org.allbinary.input.automation

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const Map = @import("java/util/Map.zig").Map;
const BundleContext = @import("org/osgi/framework/BundleContext.zig").BundleContext;

// Java interface: an implementation is a pointer and a table of functions
pub const RemoteFramework = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.input.automation.RemoteFramework";
    pointer: *anyopaque,
    object: Object,
    toStringFn: *const fn (pointer: *anyopaque) ?*String,
    connectFn: *const fn (interface_pointer: *anyopaque, host: ?*String) ?*BundleContext,
    disconnectFn: *const fn (interface_pointer: *anyopaque, bc: ?*BundleContext) void,
    getSystemPropertiesFn: *const fn (interface_pointer: *anyopaque, bc: ?*BundleContext) ?*Map,

    pub fn connect(self: *Self, host: ?*String) ?*BundleContext {
        return self.connectFn(self.pointer, host);
    }

    pub fn disconnect(self: *Self, bc: ?*BundleContext) void {
        return self.disconnectFn(self.pointer, bc);
    }

    pub fn getSystemProperties(self: *Self, bc: ?*BundleContext) ?*Map {
        return self.getSystemPropertiesFn(self.pointer, bc);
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
            fn connect(interface_pointer: *anyopaque, host: ?*String) ?*BundleContext {
                const implementation: ImplementationType = @ptrCast(@alignCast(interface_pointer));
                return Inheritance.upcast(?*BundleContext, Inheritance.call(implementation, "connect", .{ host }));
            }
            fn disconnect(interface_pointer: *anyopaque, bc: ?*BundleContext) void {
                const implementation: ImplementationType = @ptrCast(@alignCast(interface_pointer));
                return Inheritance.call(implementation, "disconnect", .{ bc });
            }
            fn getSystemProperties(interface_pointer: *anyopaque, bc: ?*BundleContext) ?*Map {
                const implementation: ImplementationType = @ptrCast(@alignCast(interface_pointer));
                return Inheritance.upcast(?*Map, Inheritance.call(implementation, "getSystemProperties", .{ bc }));
            }
        };
        const this = allocator.create(Self) catch unreachable;
        this.* = .{ .pointer = object, .object = Object.of(object).?, .toStringFn = Methods.toString, .connectFn = Methods.connect, .disconnectFn = Methods.disconnect, .getSystemPropertiesFn = Methods.getSystemProperties };
        return this;
    }
};

