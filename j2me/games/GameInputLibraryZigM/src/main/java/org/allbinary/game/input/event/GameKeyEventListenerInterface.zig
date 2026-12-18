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
// package org.allbinary.game.input.event

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const DownGameKeyEventListenerInterface = @import("org/allbinary/game/input/event/DownGameKeyEventListenerInterface.zig").DownGameKeyEventListenerInterface;
const PressGameKeyEventListenerInterface = @import("org/allbinary/game/input/event/PressGameKeyEventListenerInterface.zig").PressGameKeyEventListenerInterface;
const UpGameKeyEventListenerInterface = @import("org/allbinary/game/input/event/UpGameKeyEventListenerInterface.zig").UpGameKeyEventListenerInterface;

// Java interface: an implementation is a pointer and a table of functions
pub const GameKeyEventListenerInterface = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.game.input.event.GameKeyEventListenerInterface";
    pointer: *anyopaque,
    object: Object,
    base: DownGameKeyEventListenerInterface,
    base2: UpGameKeyEventListenerInterface,
    base3: PressGameKeyEventListenerInterface,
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
        this.* = .{ .pointer = object, .object = Inheritance.thisObject(object).?, .base = DownGameKeyEventListenerInterface.of(object).?.*, .base2 = UpGameKeyEventListenerInterface.of(object).?.*, .base3 = PressGameKeyEventListenerInterface.of(object).?.*, .toStringFn = Methods.toString };
        return this;
    }
};

