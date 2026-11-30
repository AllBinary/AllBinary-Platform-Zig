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
// package org.allbinary.business.advertisement.area

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const DisplayInBrowserContraintsInterface = @import("org/allbinary/logic/control/contraints/display/browser/DisplayInBrowserContraintsInterface.zig").DisplayInBrowserContraintsInterface;
const TwoDimensionalConstraintInterface = @import("org/allbinary/logic/control/contraints/size/TwoDimensionalConstraintInterface.zig").TwoDimensionalConstraintInterface;

// Java interface: an implementation is a pointer and a table of functions
pub const AdvertisementAreaConstraintsInterface = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.business.advertisement.area.AdvertisementAreaConstraintsInterface";
    pointer: *anyopaque,
    object: Object,
    toStringFn: *const fn (pointer: *anyopaque) ?*String,
    getDisplayInBrowserContraintsFn: *const fn (interface_pointer: *anyopaque) ?*DisplayInBrowserContraintsInterface,
    getTwoDimensionContraintsFn: *const fn (interface_pointer: *anyopaque) ?*TwoDimensionalConstraintInterface,

    pub fn getDisplayInBrowserContraints(self: *Self) ?*DisplayInBrowserContraintsInterface {
        return self.getDisplayInBrowserContraintsFn(self.pointer);
    }

    pub fn getTwoDimensionContraints(self: *Self) ?*TwoDimensionalConstraintInterface {
        return self.getTwoDimensionContraintsFn(self.pointer);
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
            fn getDisplayInBrowserContraints(interface_pointer: *anyopaque) ?*DisplayInBrowserContraintsInterface {
                const implementation: ImplementationType = @ptrCast(@alignCast(interface_pointer));
                return Inheritance.upcast(?*DisplayInBrowserContraintsInterface, Inheritance.receiver(implementation, "getDisplayInBrowserContraints").getDisplayInBrowserContraints());
            }
            fn getTwoDimensionContraints(interface_pointer: *anyopaque) ?*TwoDimensionalConstraintInterface {
                const implementation: ImplementationType = @ptrCast(@alignCast(interface_pointer));
                return Inheritance.upcast(?*TwoDimensionalConstraintInterface, Inheritance.receiver(implementation, "getTwoDimensionContraints").getTwoDimensionContraints());
            }
        };
        const this = allocator.create(Self) catch unreachable;
        this.* = .{ .pointer = object, .object = Object.of(object).?, .toStringFn = Methods.toString, .getDisplayInBrowserContraintsFn = Methods.getDisplayInBrowserContraints, .getTwoDimensionContraintsFn = Methods.getTwoDimensionContraints };
        return this;
    }
};

