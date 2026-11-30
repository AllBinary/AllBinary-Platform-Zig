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
// package org.allbinary.business.user.commerce.inventory.order

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const StreetAddress = @import("org/allbinary/business/user/address/StreetAddress.zig").StreetAddress;
const Money = @import("org/allbinary/business/user/commerce/money/Money.zig").Money;
const Payment = @import("org/allbinary/business/user/commerce/money/payment/Payment.zig").Payment;

// Java interface: an implementation is a pointer and a table of functions
pub const OrderHistoryInterface = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.business.user.commerce.inventory.order.OrderHistoryInterface";
    pointer: *anyopaque,
    object: Object,
    toStringFn: *const fn (pointer: *anyopaque) ?*String,
    setUserNameFn: *const fn (interface_pointer: *anyopaque, value: ?*String) void,
    setDefaultShippingAddressFn: *const fn (interface_pointer: *anyopaque, shippingAddress: ?*StreetAddress) void,
    setBillingAddressFn: *const fn (interface_pointer: *anyopaque, billingAddress: ?*StreetAddress) void,
    setPaymentInfoFn: *const fn (interface_pointer: *anyopaque, payment: ?*Payment) void,
    setShipDateFn: *const fn (interface_pointer: *anyopaque, value: ?*String) void,
    setOrderDateFn: *const fn (interface_pointer: *anyopaque, value: ?*String) void,
    setTransDateFn: *const fn (interface_pointer: *anyopaque, value: ?*String) void,
    setCancelDateFn: *const fn (interface_pointer: *anyopaque, value: ?*String) void,
    setStatusFn: *const fn (interface_pointer: *anyopaque, value: ?*String) void,
    setSubTotalFn: *const fn (interface_pointer: *anyopaque, value: ?*Money) void,
    setShippingCostFn: *const fn (interface_pointer: *anyopaque, value: ?*Money) void,
    setTaxesFn: *const fn (interface_pointer: *anyopaque, value: ?*Money) void,
    setTotalFn: *const fn (interface_pointer: *anyopaque, value: ?*Money) void,
    getUserNameFn: *const fn (interface_pointer: *anyopaque) ?*String,
    getShippingAddressFn: *const fn (interface_pointer: *anyopaque) ?*StreetAddress,
    getBillingAddressFn: *const fn (interface_pointer: *anyopaque) ?*StreetAddress,
    getPaymentInfoFn: *const fn (interface_pointer: *anyopaque) ?*Payment,
    getShipDateFn: *const fn (interface_pointer: *anyopaque) ?*String,
    getOrderDateFn: *const fn (interface_pointer: *anyopaque) ?*String,
    getTransDateFn: *const fn (interface_pointer: *anyopaque) ?*String,
    getCancelDateFn: *const fn (interface_pointer: *anyopaque) ?*String,
    getStatusFn: *const fn (interface_pointer: *anyopaque) ?*String,
    getSubTotalFn: *const fn (interface_pointer: *anyopaque) ?*Money,
    getShippingCostFn: *const fn (interface_pointer: *anyopaque) ?*Money,
    getTaxesFn: *const fn (interface_pointer: *anyopaque) ?*Money,
    getTotalFn: *const fn (interface_pointer: *anyopaque) ?*Money,
    getPaymentMethodFn: *const fn (interface_pointer: *anyopaque) ?*String,

    pub fn setUserName(self: *Self, value: ?*String) void {
        return self.setUserNameFn(self.pointer, value);
    }

    pub fn setDefaultShippingAddress(self: *Self, shippingAddress: ?*StreetAddress) void {
        return self.setDefaultShippingAddressFn(self.pointer, shippingAddress);
    }

    pub fn setBillingAddress(self: *Self, billingAddress: ?*StreetAddress) void {
        return self.setBillingAddressFn(self.pointer, billingAddress);
    }

    pub fn setPaymentInfo(self: *Self, payment: ?*Payment) void {
        return self.setPaymentInfoFn(self.pointer, payment);
    }

    pub fn setShipDate(self: *Self, value: ?*String) void {
        return self.setShipDateFn(self.pointer, value);
    }

    pub fn setOrderDate(self: *Self, value: ?*String) void {
        return self.setOrderDateFn(self.pointer, value);
    }

    pub fn setTransDate(self: *Self, value: ?*String) void {
        return self.setTransDateFn(self.pointer, value);
    }

    pub fn setCancelDate(self: *Self, value: ?*String) void {
        return self.setCancelDateFn(self.pointer, value);
    }

    pub fn setStatus(self: *Self, value: ?*String) void {
        return self.setStatusFn(self.pointer, value);
    }

    pub fn setSubTotal(self: *Self, value: ?*Money) void {
        return self.setSubTotalFn(self.pointer, value);
    }

    pub fn setShippingCost(self: *Self, value: ?*Money) void {
        return self.setShippingCostFn(self.pointer, value);
    }

    pub fn setTaxes(self: *Self, value: ?*Money) void {
        return self.setTaxesFn(self.pointer, value);
    }

    pub fn setTotal(self: *Self, value: ?*Money) void {
        return self.setTotalFn(self.pointer, value);
    }

    pub fn getUserName(self: *Self) ?*String {
        return self.getUserNameFn(self.pointer);
    }

    pub fn getShippingAddress(self: *Self) ?*StreetAddress {
        return self.getShippingAddressFn(self.pointer);
    }

    pub fn getBillingAddress(self: *Self) ?*StreetAddress {
        return self.getBillingAddressFn(self.pointer);
    }

    pub fn getPaymentInfo(self: *Self) ?*Payment {
        return self.getPaymentInfoFn(self.pointer);
    }

    pub fn getShipDate(self: *Self) ?*String {
        return self.getShipDateFn(self.pointer);
    }

    pub fn getOrderDate(self: *Self) ?*String {
        return self.getOrderDateFn(self.pointer);
    }

    pub fn getTransDate(self: *Self) ?*String {
        return self.getTransDateFn(self.pointer);
    }

    pub fn getCancelDate(self: *Self) ?*String {
        return self.getCancelDateFn(self.pointer);
    }

    pub fn getStatus(self: *Self) ?*String {
        return self.getStatusFn(self.pointer);
    }

    pub fn getSubTotal(self: *Self) ?*Money {
        return self.getSubTotalFn(self.pointer);
    }

    pub fn getShippingCost(self: *Self) ?*Money {
        return self.getShippingCostFn(self.pointer);
    }

    pub fn getTaxes(self: *Self) ?*Money {
        return self.getTaxesFn(self.pointer);
    }

    pub fn getTotal(self: *Self) ?*Money {
        return self.getTotalFn(self.pointer);
    }

    pub fn getPaymentMethod(self: *Self) ?*String {
        return self.getPaymentMethodFn(self.pointer);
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
            fn setUserName(interface_pointer: *anyopaque, value: ?*String) void {
                const implementation: ImplementationType = @ptrCast(@alignCast(interface_pointer));
                return Inheritance.call(implementation, "setUserName", .{ value });
            }
            fn setDefaultShippingAddress(interface_pointer: *anyopaque, shippingAddress: ?*StreetAddress) void {
                const implementation: ImplementationType = @ptrCast(@alignCast(interface_pointer));
                return Inheritance.call(implementation, "setDefaultShippingAddress", .{ shippingAddress });
            }
            fn setBillingAddress(interface_pointer: *anyopaque, billingAddress: ?*StreetAddress) void {
                const implementation: ImplementationType = @ptrCast(@alignCast(interface_pointer));
                return Inheritance.call(implementation, "setBillingAddress", .{ billingAddress });
            }
            fn setPaymentInfo(interface_pointer: *anyopaque, payment: ?*Payment) void {
                const implementation: ImplementationType = @ptrCast(@alignCast(interface_pointer));
                return Inheritance.call(implementation, "setPaymentInfo", .{ payment });
            }
            fn setShipDate(interface_pointer: *anyopaque, value: ?*String) void {
                const implementation: ImplementationType = @ptrCast(@alignCast(interface_pointer));
                return Inheritance.call(implementation, "setShipDate", .{ value });
            }
            fn setOrderDate(interface_pointer: *anyopaque, value: ?*String) void {
                const implementation: ImplementationType = @ptrCast(@alignCast(interface_pointer));
                return Inheritance.call(implementation, "setOrderDate", .{ value });
            }
            fn setTransDate(interface_pointer: *anyopaque, value: ?*String) void {
                const implementation: ImplementationType = @ptrCast(@alignCast(interface_pointer));
                return Inheritance.call(implementation, "setTransDate", .{ value });
            }
            fn setCancelDate(interface_pointer: *anyopaque, value: ?*String) void {
                const implementation: ImplementationType = @ptrCast(@alignCast(interface_pointer));
                return Inheritance.call(implementation, "setCancelDate", .{ value });
            }
            fn setStatus(interface_pointer: *anyopaque, value: ?*String) void {
                const implementation: ImplementationType = @ptrCast(@alignCast(interface_pointer));
                return Inheritance.call(implementation, "setStatus", .{ value });
            }
            fn setSubTotal(interface_pointer: *anyopaque, value: ?*Money) void {
                const implementation: ImplementationType = @ptrCast(@alignCast(interface_pointer));
                return Inheritance.call(implementation, "setSubTotal", .{ value });
            }
            fn setShippingCost(interface_pointer: *anyopaque, value: ?*Money) void {
                const implementation: ImplementationType = @ptrCast(@alignCast(interface_pointer));
                return Inheritance.call(implementation, "setShippingCost", .{ value });
            }
            fn setTaxes(interface_pointer: *anyopaque, value: ?*Money) void {
                const implementation: ImplementationType = @ptrCast(@alignCast(interface_pointer));
                return Inheritance.call(implementation, "setTaxes", .{ value });
            }
            fn setTotal(interface_pointer: *anyopaque, value: ?*Money) void {
                const implementation: ImplementationType = @ptrCast(@alignCast(interface_pointer));
                return Inheritance.call(implementation, "setTotal", .{ value });
            }
            fn getUserName(interface_pointer: *anyopaque) ?*String {
                const implementation: ImplementationType = @ptrCast(@alignCast(interface_pointer));
                return Inheritance.upcast(?*String, Inheritance.receiver(implementation, "getUserName").getUserName());
            }
            fn getShippingAddress(interface_pointer: *anyopaque) ?*StreetAddress {
                const implementation: ImplementationType = @ptrCast(@alignCast(interface_pointer));
                return Inheritance.upcast(?*StreetAddress, Inheritance.receiver(implementation, "getShippingAddress").getShippingAddress());
            }
            fn getBillingAddress(interface_pointer: *anyopaque) ?*StreetAddress {
                const implementation: ImplementationType = @ptrCast(@alignCast(interface_pointer));
                return Inheritance.upcast(?*StreetAddress, Inheritance.receiver(implementation, "getBillingAddress").getBillingAddress());
            }
            fn getPaymentInfo(interface_pointer: *anyopaque) ?*Payment {
                const implementation: ImplementationType = @ptrCast(@alignCast(interface_pointer));
                return Inheritance.upcast(?*Payment, Inheritance.receiver(implementation, "getPaymentInfo").getPaymentInfo());
            }
            fn getShipDate(interface_pointer: *anyopaque) ?*String {
                const implementation: ImplementationType = @ptrCast(@alignCast(interface_pointer));
                return Inheritance.upcast(?*String, Inheritance.receiver(implementation, "getShipDate").getShipDate());
            }
            fn getOrderDate(interface_pointer: *anyopaque) ?*String {
                const implementation: ImplementationType = @ptrCast(@alignCast(interface_pointer));
                return Inheritance.upcast(?*String, Inheritance.receiver(implementation, "getOrderDate").getOrderDate());
            }
            fn getTransDate(interface_pointer: *anyopaque) ?*String {
                const implementation: ImplementationType = @ptrCast(@alignCast(interface_pointer));
                return Inheritance.upcast(?*String, Inheritance.receiver(implementation, "getTransDate").getTransDate());
            }
            fn getCancelDate(interface_pointer: *anyopaque) ?*String {
                const implementation: ImplementationType = @ptrCast(@alignCast(interface_pointer));
                return Inheritance.upcast(?*String, Inheritance.receiver(implementation, "getCancelDate").getCancelDate());
            }
            fn getStatus(interface_pointer: *anyopaque) ?*String {
                const implementation: ImplementationType = @ptrCast(@alignCast(interface_pointer));
                return Inheritance.upcast(?*String, Inheritance.receiver(implementation, "getStatus").getStatus());
            }
            fn getSubTotal(interface_pointer: *anyopaque) ?*Money {
                const implementation: ImplementationType = @ptrCast(@alignCast(interface_pointer));
                return Inheritance.upcast(?*Money, Inheritance.receiver(implementation, "getSubTotal").getSubTotal());
            }
            fn getShippingCost(interface_pointer: *anyopaque) ?*Money {
                const implementation: ImplementationType = @ptrCast(@alignCast(interface_pointer));
                return Inheritance.upcast(?*Money, Inheritance.receiver(implementation, "getShippingCost").getShippingCost());
            }
            fn getTaxes(interface_pointer: *anyopaque) ?*Money {
                const implementation: ImplementationType = @ptrCast(@alignCast(interface_pointer));
                return Inheritance.upcast(?*Money, Inheritance.receiver(implementation, "getTaxes").getTaxes());
            }
            fn getTotal(interface_pointer: *anyopaque) ?*Money {
                const implementation: ImplementationType = @ptrCast(@alignCast(interface_pointer));
                return Inheritance.upcast(?*Money, Inheritance.receiver(implementation, "getTotal").getTotal());
            }
            fn getPaymentMethod(interface_pointer: *anyopaque) ?*String {
                const implementation: ImplementationType = @ptrCast(@alignCast(interface_pointer));
                return Inheritance.upcast(?*String, Inheritance.receiver(implementation, "getPaymentMethod").getPaymentMethod());
            }
        };
        const this = allocator.create(Self) catch unreachable;
        this.* = .{ .pointer = object, .object = Object.of(object).?, .toStringFn = Methods.toString, .setUserNameFn = Methods.setUserName, .setDefaultShippingAddressFn = Methods.setDefaultShippingAddress, .setBillingAddressFn = Methods.setBillingAddress, .setPaymentInfoFn = Methods.setPaymentInfo, .setShipDateFn = Methods.setShipDate, .setOrderDateFn = Methods.setOrderDate, .setTransDateFn = Methods.setTransDate, .setCancelDateFn = Methods.setCancelDate, .setStatusFn = Methods.setStatus, .setSubTotalFn = Methods.setSubTotal, .setShippingCostFn = Methods.setShippingCost, .setTaxesFn = Methods.setTaxes, .setTotalFn = Methods.setTotal, .getUserNameFn = Methods.getUserName, .getShippingAddressFn = Methods.getShippingAddress, .getBillingAddressFn = Methods.getBillingAddress, .getPaymentInfoFn = Methods.getPaymentInfo, .getShipDateFn = Methods.getShipDate, .getOrderDateFn = Methods.getOrderDate, .getTransDateFn = Methods.getTransDate, .getCancelDateFn = Methods.getCancelDate, .getStatusFn = Methods.getStatus, .getSubTotalFn = Methods.getSubTotal, .getShippingCostFn = Methods.getShippingCost, .getTaxesFn = Methods.getTaxes, .getTotalFn = Methods.getTotal, .getPaymentMethodFn = Methods.getPaymentMethod };
        return this;
    }
};

