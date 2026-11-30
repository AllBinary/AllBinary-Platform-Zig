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
// package org.allbinary.input.automation.module.actions.script.condition.processors.output

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const ImageTypes = @import("org/allbinary/input/automation/module/actions/script/condition/processors/output/ImageTypes.zig").ImageTypes;
const ProfileActionScriptOutputInterface = @import("org/allbinary/input/automation/module/actions/script/condition/processors/output/ProfileActionScriptOutputInterface.zig").ProfileActionScriptOutputInterface;

// Java interface: an implementation is a pointer and a table of functions
pub const ImageActionScriptOutputInterface = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.input.automation.module.actions.script.condition.processors.output.ImageActionScriptOutputInterface";
    pointer: *anyopaque,
    object: Object,
    base: ProfileActionScriptOutputInterface,
    toStringFn: *const fn (pointer: *anyopaque) ?*String,
    getImageTypesFn: *const fn (interface_pointer: *anyopaque) ?*ImageTypes,
    setImageTypesFn: *const fn (interface_pointer: *anyopaque, imageTypes: ?*ImageTypes) void,
    isSavedFn: *const fn (interface_pointer: *anyopaque) bool,
    setSavedFn: *const fn (interface_pointer: *anyopaque, saved: bool) void,
    isDisplayFn: *const fn (interface_pointer: *anyopaque) bool,
    setDisplayFn: *const fn (interface_pointer: *anyopaque, display: bool) void,
    logFn: *const fn (interface_pointer: *anyopaque) void,

    pub fn getImageTypes(self: *Self) ?*ImageTypes {
        return self.getImageTypesFn(self.pointer);
    }

    pub fn setImageTypes(self: *Self, imageTypes: ?*ImageTypes) void {
        return self.setImageTypesFn(self.pointer, imageTypes);
    }

    pub fn isSaved(self: *Self) bool {
        return self.isSavedFn(self.pointer);
    }

    pub fn setSaved(self: *Self, saved: bool) void {
        return self.setSavedFn(self.pointer, saved);
    }

    pub fn isDisplay(self: *Self) bool {
        return self.isDisplayFn(self.pointer);
    }

    pub fn setDisplay(self: *Self, display: bool) void {
        return self.setDisplayFn(self.pointer, display);
    }

    pub fn log(self: *Self) void {
        return self.logFn(self.pointer);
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
            fn getImageTypes(interface_pointer: *anyopaque) ?*ImageTypes {
                const implementation: ImplementationType = @ptrCast(@alignCast(interface_pointer));
                return Inheritance.upcast(?*ImageTypes, Inheritance.receiver(implementation, "getImageTypes").getImageTypes());
            }
            fn setImageTypes(interface_pointer: *anyopaque, imageTypes: ?*ImageTypes) void {
                const implementation: ImplementationType = @ptrCast(@alignCast(interface_pointer));
                return Inheritance.call(implementation, "setImageTypes", .{ imageTypes });
            }
            fn isSaved(interface_pointer: *anyopaque) bool {
                const implementation: ImplementationType = @ptrCast(@alignCast(interface_pointer));
                return Inheritance.receiver(implementation, "isSaved").isSaved();
            }
            fn setSaved(interface_pointer: *anyopaque, saved: bool) void {
                const implementation: ImplementationType = @ptrCast(@alignCast(interface_pointer));
                return Inheritance.call(implementation, "setSaved", .{ saved });
            }
            fn isDisplay(interface_pointer: *anyopaque) bool {
                const implementation: ImplementationType = @ptrCast(@alignCast(interface_pointer));
                return Inheritance.receiver(implementation, "isDisplay").isDisplay();
            }
            fn setDisplay(interface_pointer: *anyopaque, display: bool) void {
                const implementation: ImplementationType = @ptrCast(@alignCast(interface_pointer));
                return Inheritance.call(implementation, "setDisplay", .{ display });
            }
            fn log(interface_pointer: *anyopaque) void {
                const implementation: ImplementationType = @ptrCast(@alignCast(interface_pointer));
                return Inheritance.receiver(implementation, "log").log();
            }
        };
        const this = allocator.create(Self) catch unreachable;
        this.* = .{ .pointer = object, .object = Object.of(object).?, .base = ProfileActionScriptOutputInterface.of(object).?.*, .toStringFn = Methods.toString, .getImageTypesFn = Methods.getImageTypes, .setImageTypesFn = Methods.setImageTypes, .isSavedFn = Methods.isSaved, .setSavedFn = Methods.setSaved, .isDisplayFn = Methods.isDisplay, .setDisplayFn = Methods.setDisplay, .logFn = Methods.log };
        return this;
    }
};

