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
// package org.allbinary.game.layer.pickup

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const LayerInterfaceFactoryInterface = @import("org/allbinary/layer/LayerInterfaceFactoryInterface.zig").LayerInterfaceFactoryInterface;
const PickedUpLayerInterfaceFactoryInterface = @import("org/allbinary/game/layer/pickup/PickedUpLayerInterfaceFactoryInterface.zig").PickedUpLayerInterfaceFactoryInterface;

// Java interface: an implementation is a pointer and a table of functions
pub const CountedPickedUpLayerInterfaceFactoryInterface = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.game.layer.pickup.CountedPickedUpLayerInterfaceFactoryInterface";
    pointer: *anyopaque,
    object: Object,
    base: PickedUpLayerInterfaceFactoryInterface,
    base2: LayerInterfaceFactoryInterface,
    toStringFn: *const fn (pointer: *anyopaque) ?*String,
    getIdFn: *const fn (interface_pointer: *anyopaque) i32,
    getTotalFn: *const fn (interface_pointer: *anyopaque) i32,

    pub fn getId(self: *Self) i32 {
        return self.getIdFn(self.pointer);
    }

    pub fn getTotal(self: *Self) i32 {
        return self.getTotalFn(self.pointer);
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
            fn getId(interface_pointer: *anyopaque) i32 {
                const implementation: ImplementationType = @ptrCast(@alignCast(interface_pointer));
                return Inheritance.receiver(implementation, "getId").getId();
            }
            fn getTotal(interface_pointer: *anyopaque) i32 {
                const implementation: ImplementationType = @ptrCast(@alignCast(interface_pointer));
                return Inheritance.receiver(implementation, "getTotal").getTotal();
            }
        };
        const this = allocator.create(Self) catch unreachable;
        this.* = .{ .pointer = object, .object = Object.of(object).?, .base = PickedUpLayerInterfaceFactoryInterface.of(object).?.*, .base2 = LayerInterfaceFactoryInterface.of(object).?.*, .toStringFn = Methods.toString, .getIdFn = Methods.getId, .getTotalFn = Methods.getTotal };
        return this;
    }
};

