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
// package org.allbinary.input.automation.actions.script.condition.processors

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
// const MutableTreeNode = @import("javax/swing/tree/MutableTreeNode.zig").MutableTreeNode;
const DomNodeInterface = @import("org/allbinary/data/tree/dom/DomNodeInterface.zig").DomNodeInterface;
const ProfileActionScriptItemInterface = @import("org/allbinary/input/automation/actions/script/ProfileActionScriptItemInterface.zig").ProfileActionScriptItemInterface;
const CustomTreeNodeInterface = @import("org/allbinary/input/automation/actions/script/condition/CustomTreeNodeInterface.zig").CustomTreeNodeInterface;

// Java interface: an implementation is a pointer and a table of functions
pub const ProfileActionScriptProcessorInterface = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.input.automation.actions.script.condition.processors.ProfileActionScriptProcessorInterface";
    pointer: *anyopaque,
    object: Object,
    base: CustomTreeNodeInterface,
    base2: DomNodeInterface,
    base3: MutableTreeNode,
    base4: ProfileActionScriptItemInterface,
    toStringFn: *const fn (pointer: *anyopaque) ?*String,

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
        };
        const this = allocator.create(Self) catch unreachable;
        this.* = .{ .pointer = object, .object = Object.of(object).?, .base = CustomTreeNodeInterface.of(object).?.*, .base2 = DomNodeInterface.of(object).?.*, .base3 = MutableTreeNode.of(object).?.*, .base4 = ProfileActionScriptItemInterface.of(object).?.*, .toStringFn = Methods.toString };
        return this;
    }
};

