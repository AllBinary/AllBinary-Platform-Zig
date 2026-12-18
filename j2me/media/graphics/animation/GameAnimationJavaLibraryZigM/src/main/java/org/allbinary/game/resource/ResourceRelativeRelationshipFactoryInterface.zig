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
// package org.allbinary.game.resource

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const GameFeatureControlledInterface = @import("org/allbinary/game/configuration/feature/GameFeatureControlledInterface.zig").GameFeatureControlledInterface;
const RelativeRelationship = @import("org/allbinary/graphics/RelativeRelationship.zig").RelativeRelationship;
const BasicArrayList = @import("org/allbinary/util/BasicArrayList.zig").BasicArrayList;
const Exception = @import("java/lang/Exception.zig").Exception;

// Java interface: an implementation is a pointer and a table of functions
pub const ResourceRelativeRelationshipFactoryInterface = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.game.resource.ResourceRelativeRelationshipFactoryInterface";
    pointer: *anyopaque,
    object: Object,
    base: GameFeatureControlledInterface,
    toStringFn: *const fn (pointer: *anyopaque) ?*String,
    getResourceRelativeRelationshipListFn: *const fn (interface_pointer: *anyopaque, resource: ?*String) ?*BasicArrayList,
    addResourceRelativeRelationshipFn: *const fn (interface_pointer: *anyopaque, resource: ?*String, relativeRelationship: ?*RelativeRelationship) void,

    pub fn getResourceRelativeRelationshipList(self: *Self, resource: ?*String) ?*BasicArrayList {
        return self.getResourceRelativeRelationshipListFn(self.pointer, resource);
    }

    pub fn addResourceRelativeRelationship(self: *Self, resource: ?*String, relativeRelationship: ?*RelativeRelationship) void {
        return self.addResourceRelativeRelationshipFn(self.pointer, resource, relativeRelationship);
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
            fn getResourceRelativeRelationshipList(interface_pointer: *anyopaque, resource: ?*String) ?*BasicArrayList {
                const implementation: ImplementationType = @ptrCast(@alignCast(interface_pointer));
                return Inheritance.upcast(?*BasicArrayList, Inheritance.call(implementation, "getResourceRelativeRelationshipList", .{ resource }));
            }
            fn addResourceRelativeRelationship(interface_pointer: *anyopaque, resource: ?*String, relativeRelationship: ?*RelativeRelationship) void {
                const implementation: ImplementationType = @ptrCast(@alignCast(interface_pointer));
                return Inheritance.call(implementation, "addResourceRelativeRelationship", .{ resource, relativeRelationship });
            }
        };
        const this = allocator.create(Self) catch unreachable;
        this.* = .{ .pointer = object, .object = Inheritance.thisObject(object).?, .base = GameFeatureControlledInterface.of(object).?.*, .toStringFn = Methods.toString, .getResourceRelativeRelationshipListFn = Methods.getResourceRelativeRelationshipList, .addResourceRelativeRelationshipFn = Methods.addResourceRelativeRelationship };
        return this;
    }
};

