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
// package org.allbinary.business.user.commerce.shipping.modules

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const BasketInterface = @import("org/allbinary/business/user/commerce/inventory/basket/BasketInterface.zig").BasketInterface;
const OrderInterface = @import("org/allbinary/business/user/commerce/inventory/order/OrderInterface.zig").OrderInterface;
const Money = @import("org/allbinary/business/user/commerce/money/Money.zig").Money;
const CommonStrings = @import("org/allbinary/string/CommonStrings.zig").CommonStrings;
const ShippingInterface = @import("org/allbinary/business/user/commerce/shipping/modules/ShippingInterface.zig").ShippingInterface;

pub const BasicWeightShippingModule = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.business.user.commerce.shipping.modules.BasicWeightShippingModule";
    pub const java_interfaces = .{ ShippingInterface };
    commonStrings: ?*CommonStrings = null,
    name: ?*String = null,
    description: ?*String = null,
    // Implements ShippingInterface

    fn initFields(this: *Self) void {
        this.commonStrings = Inheritance.upcast(?*CommonStrings, CommonStrings.getInstance());
        this.name = String.literal("Basic Shipping (5 to 7 working days)");
        this.description = String.literal("We will soon provide a variety of shipping methods.");
    }
    

    pub fn create() *Self {
        const this = allocator.create(Self) catch unreachable;
        this.* = .{};
        Inheritance.setDynamic(this);
        this.jinit();
        return this;
    }

    pub fn jinit(this: *Self) void {
        _ = &this;
        this.initFields();
    }
    

    pub fn getCost(self: *Self, order: ?*OrderInterface) ?*Money {
        _ = &self;
        const basket: ?*BasketInterface = Inheritance.upcast(?*BasketInterface, order.?.getBasket());
        const money: ?*Money = Money.create();
        _ = Inheritance.call(money.?, "add", .{ basket.?.getTotalWeight() });
        _ = Inheritance.call(money.?, "multiply", .{ 1 });
        _ = Inheritance.call(money.?, "add", .{ String.literal("3.50") });
        return Inheritance.upcast(?*Money, money);
    }
    

    pub fn getDescription(self: *Self) ?*String {
        return Inheritance.upcast(?*String, self.description);
    }
    

    pub fn getName(self: *Self) ?*String {
        return Inheritance.upcast(?*String, self.name);
    }
};

