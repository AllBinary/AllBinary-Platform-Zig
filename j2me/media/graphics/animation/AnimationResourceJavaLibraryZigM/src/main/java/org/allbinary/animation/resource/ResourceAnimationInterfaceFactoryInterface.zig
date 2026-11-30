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
// package org.allbinary.animation.resource

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const BasicAnimationInterfaceFactoryInterface = @import("org/allbinary/animation/BasicAnimationInterfaceFactoryInterface.zig").BasicAnimationInterfaceFactoryInterface;
const Exception = @import("java/lang/Exception.zig").Exception;

// Java interface: an implementation is a pointer and a table of functions
pub const ResourceAnimationInterfaceFactoryInterface = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.animation.resource.ResourceAnimationInterfaceFactoryInterface";
    pointer: *anyopaque,
    object: Object,
    toStringFn: *const fn (pointer: *anyopaque) ?*String,
    getBasicAnimationInterfaceFactoryInstanceFn: *const fn (interface_pointer: *anyopaque, resource: ?*String) ?*BasicAnimationInterfaceFactoryInterface,

    pub fn getBasicAnimationInterfaceFactoryInstance(self: *Self, resource: ?*String) ?*BasicAnimationInterfaceFactoryInterface {
        return self.getBasicAnimationInterfaceFactoryInstanceFn(self.pointer, resource);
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
            fn getBasicAnimationInterfaceFactoryInstance(interface_pointer: *anyopaque, resource: ?*String) ?*BasicAnimationInterfaceFactoryInterface {
                const implementation: ImplementationType = @ptrCast(@alignCast(interface_pointer));
                return Inheritance.upcast(?*BasicAnimationInterfaceFactoryInterface, Inheritance.call(implementation, "getBasicAnimationInterfaceFactoryInstance", .{ resource }));
            }
        };
        const this = allocator.create(Self) catch unreachable;
        this.* = .{ .pointer = object, .object = Inheritance.thisObject(object).?, .toStringFn = Methods.toString, .getBasicAnimationInterfaceFactoryInstanceFn = Methods.getBasicAnimationInterfaceFactoryInstance };
        return this;
    }
};

