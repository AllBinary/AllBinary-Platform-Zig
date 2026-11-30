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
// package org.allbinary.game.layer.drop

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const PickedUpLayerInterface = @import("org/allbinary/game/layer/pickup/PickedUpLayerInterface.zig").PickedUpLayerInterface;
const LayerInterface = @import("org/allbinary/layer/LayerInterface.zig").LayerInterface;
const Exception = @import("java/lang/Exception.zig").Exception;

// Java interface: an implementation is a pointer and a table of functions
pub const DropLayerInterface = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.game.layer.drop.DropLayerInterface";
    pointer: *anyopaque,
    object: Object,
    base: LayerInterface,
    toStringFn: *const fn (pointer: *anyopaque) ?*String,
    getDroppedLayerFn: *const fn (interface_pointer: *anyopaque) ?*PickedUpLayerInterface,

    pub fn getDroppedLayer(self: *Self) ?*PickedUpLayerInterface {
        return self.getDroppedLayerFn(self.pointer);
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
            fn getDroppedLayer(interface_pointer: *anyopaque) ?*PickedUpLayerInterface {
                const implementation: ImplementationType = @ptrCast(@alignCast(interface_pointer));
                return Inheritance.upcast(?*PickedUpLayerInterface, Inheritance.receiver(implementation, "getDroppedLayer").getDroppedLayer());
            }
        };
        const this = allocator.create(Self) catch unreachable;
        this.* = .{ .pointer = object, .object = Object.of(object).?, .base = LayerInterface.of(object).?.*, .toStringFn = Methods.toString, .getDroppedLayerFn = Methods.getDroppedLayer };
        return this;
    }
};

