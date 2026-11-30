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
// package org.allbinary.business.user.commerce.inventory.basket

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const HashMap = @import("java/util/HashMap.zig").HashMap;
const Set = @import("java/util/Set.zig").Set;
const Money = @import("org/allbinary/business/user/commerce/money/Money.zig").Money;
const MoneyException = @import("org/allbinary/business/user/commerce/money/MoneyException.zig").MoneyException;
const Integer = @import("java/lang/Integer.zig").Integer;

// Java interface: an implementation is a pointer and a table of functions
pub const BasketInterface = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.business.user.commerce.inventory.basket.BasketInterface";
    pointer: *anyopaque,
    object: Object,
    toStringFn: *const fn (pointer: *anyopaque) ?*String,
    addItemFn: *const fn (interface_pointer: *anyopaque, id: ?*String, num: ?*String) void,
    removeItemFn: *const fn (interface_pointer: *anyopaque, id: ?*String) void,
    adjustItemFn: *const fn (interface_pointer: *anyopaque, id: ?*String, num: ?*String) void,
    getTotalWeightFn: *const fn (interface_pointer: *anyopaque) ?*String,
    getNumberOfItemsFn: *const fn (interface_pointer: *anyopaque) ?*Integer,
    getIdsFn: *const fn (interface_pointer: *anyopaque) ?*Set,
    getItemsFn: *const fn (interface_pointer: *anyopaque) ?*HashMap,
    getNumberOfFn: *const fn (interface_pointer: *anyopaque, product: ?*String) ?*Integer,
    getSubTotalFn: *const fn (interface_pointer: *anyopaque) ?*Money,

    pub fn addItem(self: *Self, id: ?*String, num: ?*String) void {
        return self.addItemFn(self.pointer, id, num);
    }

    pub fn removeItem(self: *Self, id: ?*String) void {
        return self.removeItemFn(self.pointer, id);
    }

    pub fn adjustItem(self: *Self, id: ?*String, num: ?*String) void {
        return self.adjustItemFn(self.pointer, id, num);
    }

    pub fn getTotalWeight(self: *Self) ?*String {
        return self.getTotalWeightFn(self.pointer);
    }

    pub fn getNumberOfItems(self: *Self) ?*Integer {
        return self.getNumberOfItemsFn(self.pointer);
    }

    pub fn getIds(self: *Self) ?*Set {
        return self.getIdsFn(self.pointer);
    }

    pub fn getItems(self: *Self) ?*HashMap {
        return self.getItemsFn(self.pointer);
    }

    pub fn getNumberOf(self: *Self, product: ?*String) ?*Integer {
        return self.getNumberOfFn(self.pointer, product);
    }

    pub fn getSubTotal(self: *Self) ?*Money {
        return self.getSubTotalFn(self.pointer);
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
            fn addItem(interface_pointer: *anyopaque, id: ?*String, num: ?*String) void {
                const implementation: ImplementationType = @ptrCast(@alignCast(interface_pointer));
                return Inheritance.call(implementation, "addItem", .{ id, num });
            }
            fn removeItem(interface_pointer: *anyopaque, id: ?*String) void {
                const implementation: ImplementationType = @ptrCast(@alignCast(interface_pointer));
                return Inheritance.call(implementation, "removeItem", .{ id });
            }
            fn adjustItem(interface_pointer: *anyopaque, id: ?*String, num: ?*String) void {
                const implementation: ImplementationType = @ptrCast(@alignCast(interface_pointer));
                return Inheritance.call(implementation, "adjustItem", .{ id, num });
            }
            fn getTotalWeight(interface_pointer: *anyopaque) ?*String {
                const implementation: ImplementationType = @ptrCast(@alignCast(interface_pointer));
                return Inheritance.upcast(?*String, Inheritance.receiver(implementation, "getTotalWeight").getTotalWeight());
            }
            fn getNumberOfItems(interface_pointer: *anyopaque) ?*Integer {
                const implementation: ImplementationType = @ptrCast(@alignCast(interface_pointer));
                return Inheritance.upcast(?*Integer, Inheritance.receiver(implementation, "getNumberOfItems").getNumberOfItems());
            }
            fn getIds(interface_pointer: *anyopaque) ?*Set {
                const implementation: ImplementationType = @ptrCast(@alignCast(interface_pointer));
                return Inheritance.upcast(?*Set, Inheritance.receiver(implementation, "getIds").getIds());
            }
            fn getItems(interface_pointer: *anyopaque) ?*HashMap {
                const implementation: ImplementationType = @ptrCast(@alignCast(interface_pointer));
                return Inheritance.upcast(?*HashMap, Inheritance.receiver(implementation, "getItems").getItems());
            }
            fn getNumberOf(interface_pointer: *anyopaque, product: ?*String) ?*Integer {
                const implementation: ImplementationType = @ptrCast(@alignCast(interface_pointer));
                return Inheritance.upcast(?*Integer, Inheritance.call(implementation, "getNumberOf", .{ product }));
            }
            fn getSubTotal(interface_pointer: *anyopaque) ?*Money {
                const implementation: ImplementationType = @ptrCast(@alignCast(interface_pointer));
                return Inheritance.upcast(?*Money, Inheritance.receiver(implementation, "getSubTotal").getSubTotal());
            }
        };
        const this = allocator.create(Self) catch unreachable;
        this.* = .{ .pointer = object, .object = Object.of(object).?, .toStringFn = Methods.toString, .addItemFn = Methods.addItem, .removeItemFn = Methods.removeItem, .adjustItemFn = Methods.adjustItem, .getTotalWeightFn = Methods.getTotalWeight, .getNumberOfItemsFn = Methods.getNumberOfItems, .getIdsFn = Methods.getIds, .getItemsFn = Methods.getItems, .getNumberOfFn = Methods.getNumberOf, .getSubTotalFn = Methods.getSubTotal };
        return this;
    }
};

