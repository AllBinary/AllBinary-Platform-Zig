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
// package org.allbinary.input.automation.actions.script.condition

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const ProfileActionScriptItemInterface = @import("org/allbinary/input/automation/actions/script/ProfileActionScriptItemInterface.zig").ProfileActionScriptItemInterface;
const ProfileActionScriptNodeInterface = @import("org/allbinary/input/automation/actions/script/ProfileActionScriptNodeInterface.zig").ProfileActionScriptNodeInterface;
const ProfileActionScriptProcessorInterface = @import("org/allbinary/input/automation/actions/script/condition/processors/ProfileActionScriptProcessorInterface.zig").ProfileActionScriptProcessorInterface;
const CustomTreeNodeInterface = @import("org/allbinary/input/automation/actions/script/condition/CustomTreeNodeInterface.zig").CustomTreeNodeInterface;
const Long = @import("java/lang/Long.zig").Long;
const Exception = @import("java/lang/Exception.zig").Exception;

// Java interface: an implementation is a pointer and a table of functions
pub const ProfileActionScriptConditionInterface = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.input.automation.actions.script.condition.ProfileActionScriptConditionInterface";
    pointer: *anyopaque,
    object: Object,
    base: ProfileActionScriptNodeInterface,
    base2: CustomTreeNodeInterface,
    base3: ProfileActionScriptItemInterface,
    toStringFn: *const fn (pointer: *anyopaque) ?*String,
    addProcessorFn: *const fn (interface_pointer: *anyopaque, profileActionProcessorInterface: ?*ProfileActionScriptProcessorInterface) void,
    removeProcessorFn: *const fn (interface_pointer: *anyopaque, profileActionProcessorInterface: ?*ProfileActionScriptProcessorInterface) void,
    shouldProcessFn: *const fn (interface_pointer: *anyopaque, frame: ?*Long) bool,

    pub fn addProcessor(self: *Self, profileActionProcessorInterface: ?*ProfileActionScriptProcessorInterface) void {
        return self.addProcessorFn(self.pointer, profileActionProcessorInterface);
    }

    pub fn removeProcessor(self: *Self, profileActionProcessorInterface: ?*ProfileActionScriptProcessorInterface) void {
        return self.removeProcessorFn(self.pointer, profileActionProcessorInterface);
    }

    pub fn shouldProcess(self: *Self, frame: ?*Long) bool {
        return self.shouldProcessFn(self.pointer, frame);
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
            fn addProcessor(interface_pointer: *anyopaque, profileActionProcessorInterface: ?*ProfileActionScriptProcessorInterface) void {
                const implementation: ImplementationType = @ptrCast(@alignCast(interface_pointer));
                return Inheritance.call(implementation, "addProcessor", .{ profileActionProcessorInterface });
            }
            fn removeProcessor(interface_pointer: *anyopaque, profileActionProcessorInterface: ?*ProfileActionScriptProcessorInterface) void {
                const implementation: ImplementationType = @ptrCast(@alignCast(interface_pointer));
                return Inheritance.call(implementation, "removeProcessor", .{ profileActionProcessorInterface });
            }
            fn shouldProcess(interface_pointer: *anyopaque, frame: ?*Long) bool {
                const implementation: ImplementationType = @ptrCast(@alignCast(interface_pointer));
                return Inheritance.call(implementation, "shouldProcess", .{ frame });
            }
        };
        const this = allocator.create(Self) catch unreachable;
        this.* = .{ .pointer = object, .object = Object.of(object).?, .base = ProfileActionScriptNodeInterface.of(object).?.*, .base2 = CustomTreeNodeInterface.of(object).?.*, .base3 = ProfileActionScriptItemInterface.of(object).?.*, .toStringFn = Methods.toString, .addProcessorFn = Methods.addProcessor, .removeProcessorFn = Methods.removeProcessor, .shouldProcessFn = Methods.shouldProcess };
        return this;
    }
};

