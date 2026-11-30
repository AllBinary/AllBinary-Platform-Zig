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
// package org.allbinary.data.tables.user.commerce.inventory.order

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const BasicArrayList = @import("org/allbinary/util/BasicArrayList.zig").BasicArrayList;
const BasicArrayListD = @import("org/allbinary/util/BasicArrayListD.zig").BasicArrayListD;
const BasketReview = @import("org/allbinary/business/user/commerce/inventory/basket/BasketReview.zig").BasketReview;
const OrderInterface = @import("org/allbinary/business/user/commerce/inventory/order/OrderInterface.zig").OrderInterface;
const BasicDataTableInterface = @import("org/allbinary/data/tables/BasicDataTableInterface.zig").BasicDataTableInterface;

// Java interface: an implementation is a pointer and a table of functions
pub const OrderItemsEntityInterface = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.data.tables.user.commerce.inventory.order.OrderItemsEntityInterface";
    pointer: *anyopaque,
    object: Object,
    base: BasicDataTableInterface,
    toStringFn: *const fn (pointer: *anyopaque) ?*String,
    setStatusFn: *const fn (interface_pointer: *anyopaque, orderId: ?*String, groupId: ?*String, status: ?*String) void,
    isEverythingShippedFn: *const fn (interface_pointer: *anyopaque, orderId: ?*String) bool,
    getBasketReviewFn: *const fn (interface_pointer: *anyopaque, orderId: ?*String) ?*BasketReview,
    insert2Fn: *const fn (interface_pointer: *anyopaque, userName: ?*String, order: ?*OrderInterface) void,
    insertFn: *const fn (interface_pointer: *anyopaque, values: ?*BasicArrayList) void,

    pub fn setStatus(self: *Self, orderId: ?*String, groupId: ?*String, status: ?*String) void {
        return self.setStatusFn(self.pointer, orderId, groupId, status);
    }

    pub fn isEverythingShipped(self: *Self, orderId: ?*String) bool {
        return self.isEverythingShippedFn(self.pointer, orderId);
    }

    pub fn getBasketReview(self: *Self, orderId: ?*String) ?*BasketReview {
        return self.getBasketReviewFn(self.pointer, orderId);
    }

    pub fn insert2(self: *Self, userName: ?*String, order: ?*OrderInterface) void {
        return self.insert2Fn(self.pointer, userName, order);
    }

    pub fn insert(self: *Self, values: ?*BasicArrayList) void {
        return self.insertFn(self.pointer, values);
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
            fn setStatus(interface_pointer: *anyopaque, orderId: ?*String, groupId: ?*String, status: ?*String) void {
                const implementation: ImplementationType = @ptrCast(@alignCast(interface_pointer));
                return Inheritance.call(implementation, "setStatus", .{ orderId, groupId, status });
            }
            fn isEverythingShipped(interface_pointer: *anyopaque, orderId: ?*String) bool {
                const implementation: ImplementationType = @ptrCast(@alignCast(interface_pointer));
                return Inheritance.call(implementation, "isEverythingShipped", .{ orderId });
            }
            fn getBasketReview(interface_pointer: *anyopaque, orderId: ?*String) ?*BasketReview {
                const implementation: ImplementationType = @ptrCast(@alignCast(interface_pointer));
                return Inheritance.upcast(?*BasketReview, Inheritance.call(implementation, "getBasketReview", .{ orderId }));
            }
            fn insert2(interface_pointer: *anyopaque, userName: ?*String, order: ?*OrderInterface) void {
                const implementation: ImplementationType = @ptrCast(@alignCast(interface_pointer));
                return Inheritance.call(implementation, "insert", .{ userName, order });
            }
            fn insert(interface_pointer: *anyopaque, values: ?*BasicArrayList) void {
                const implementation: ImplementationType = @ptrCast(@alignCast(interface_pointer));
                return Inheritance.call(implementation, "insert", .{ values });
            }
        };
        const this = allocator.create(Self) catch unreachable;
        this.* = .{ .pointer = object, .object = Object.of(object).?, .base = BasicDataTableInterface.of(object).?.*, .toStringFn = Methods.toString, .setStatusFn = Methods.setStatus, .isEverythingShippedFn = Methods.isEverythingShipped, .getBasketReviewFn = Methods.getBasketReview, .insert2Fn = Methods.insert2, .insertFn = Methods.insert };
        return this;
    }
};

