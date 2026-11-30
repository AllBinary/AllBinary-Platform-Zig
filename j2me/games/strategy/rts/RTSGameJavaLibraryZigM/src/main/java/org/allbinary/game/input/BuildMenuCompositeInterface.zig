// 
// AllBinary Open License Version 1 
// Copyright (c) 2003 AllBinary 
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
// package org.allbinary.game.input

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const ScrollSelectionForm = @import("org/allbinary/graphics/form/ScrollSelectionForm.zig").ScrollSelectionForm;

// Java interface: an implementation is a pointer and a table of functions
pub const BuildMenuCompositeInterface = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.game.input.BuildMenuCompositeInterface";
    pointer: *anyopaque,
    object: Object,
    toStringFn: *const fn (pointer: *anyopaque) ?*String,
    getCurrentScrollSelectionFormFn: *const fn (interface_pointer: *anyopaque) ?*ScrollSelectionForm,
    setCurrentScrollSelectionFormFn: *const fn (interface_pointer: *anyopaque, currentScrollSelectionForm: ?*ScrollSelectionForm) void,
    getBuildingScrollSelectionFormFn: *const fn (interface_pointer: *anyopaque) ?*ScrollSelectionForm,

    pub fn getCurrentScrollSelectionForm(self: *Self) ?*ScrollSelectionForm {
        return self.getCurrentScrollSelectionFormFn(self.pointer);
    }

    pub fn setCurrentScrollSelectionForm(self: *Self, currentScrollSelectionForm: ?*ScrollSelectionForm) void {
        return self.setCurrentScrollSelectionFormFn(self.pointer, currentScrollSelectionForm);
    }

    pub fn getBuildingScrollSelectionForm(self: *Self) ?*ScrollSelectionForm {
        return self.getBuildingScrollSelectionFormFn(self.pointer);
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
            fn getCurrentScrollSelectionForm(interface_pointer: *anyopaque) ?*ScrollSelectionForm {
                const implementation: ImplementationType = @ptrCast(@alignCast(interface_pointer));
                return Inheritance.upcast(?*ScrollSelectionForm, Inheritance.receiver(implementation, "getCurrentScrollSelectionForm").getCurrentScrollSelectionForm());
            }
            fn setCurrentScrollSelectionForm(interface_pointer: *anyopaque, currentScrollSelectionForm: ?*ScrollSelectionForm) void {
                const implementation: ImplementationType = @ptrCast(@alignCast(interface_pointer));
                return Inheritance.call(implementation, "setCurrentScrollSelectionForm", .{ currentScrollSelectionForm });
            }
            fn getBuildingScrollSelectionForm(interface_pointer: *anyopaque) ?*ScrollSelectionForm {
                const implementation: ImplementationType = @ptrCast(@alignCast(interface_pointer));
                return Inheritance.upcast(?*ScrollSelectionForm, Inheritance.receiver(implementation, "getBuildingScrollSelectionForm").getBuildingScrollSelectionForm());
            }
        };
        const this = allocator.create(Self) catch unreachable;
        this.* = .{ .pointer = object, .object = Object.of(object).?, .toStringFn = Methods.toString, .getCurrentScrollSelectionFormFn = Methods.getCurrentScrollSelectionForm, .setCurrentScrollSelectionFormFn = Methods.setCurrentScrollSelectionForm, .getBuildingScrollSelectionFormFn = Methods.getBuildingScrollSelectionForm };
        return this;
    }
};

