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
// package org.allbinary.business.user.commerce.inventory.item

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const HashMap = @import("java/util/HashMap.zig").HashMap;
const EntryData = @import("org/allbinary/business/entry/EntryData.zig").EntryData;
const ShippingAddressData = @import("org/allbinary/business/user/address/ShippingAddressData.zig").ShippingAddressData;
const StreetAddress = @import("org/allbinary/business/user/address/StreetAddress.zig").StreetAddress;
const StreetAddressData = @import("org/allbinary/business/user/address/StreetAddressData.zig").StreetAddressData;
const OrderHistoryData = @import("org/allbinary/business/user/commerce/inventory/order/OrderHistoryData.zig").OrderHistoryData;
const MoneyException = @import("org/allbinary/business/user/commerce/money/MoneyException.zig").MoneyException;
const ShippingMethodData = @import("org/allbinary/business/user/commerce/shipping/ShippingMethodData.zig").ShippingMethodData;
const StringUtil = @import("org/allbinary/logic/string/StringUtil.zig").StringUtil;
const BasicItem = @import("org/allbinary/business/user/commerce/inventory/item/BasicItem.zig").BasicItem;
const OrderItemInterface = @import("org/allbinary/business/user/commerce/inventory/item/OrderItemInterface.zig").OrderItemInterface;
const Exception = @import("java/lang/Exception.zig").Exception;

pub const Item = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.business.user.commerce.inventory.item.Item";
    pub const java_interfaces = .{ OrderItemInterface };
    base: BasicItem = undefined,
    group: ?*String = null,
    tax: ?*String = null,
    shippingType: ?*String = null,
    shippingCost: ?*String = null,
    shippedDate: ?*String = null,
    shippingAddress: ?*StreetAddress = null,
    special: ?*String = null,
    // Implements OrderItemInterface

    fn initFields(this: *Self) void {
        
        
        
        
        this.shippedDate = null;
        
        this.special = null;
    }
    

    pub fn create1(itemHashMap: ?*HashMap) *Self {
        const this = allocator.create(Self) catch unreachable;
        this.* = .{};
        Inheritance.setDynamic(this);
        this.jinit1(itemHashMap);
        return this;
    }

    pub fn jinit1(this: *Self, itemHashMap: ?*HashMap) void {
        _ = &this;
        Inheritance.construct(&this.base, "create1", .{ itemHashMap });
        this.initFields();
        _ = Inheritance.call(this, "setData", .{ itemHashMap });
        Inheritance.bindOverrides(this);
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
        Inheritance.construct(&this.base, "create", .{});
        this.initFields();
        const EMPTY: ?*String = Inheritance.upcast(?*String, Inheritance.fieldPointer(StringUtil.getInstance().?, "EMPTY_STRING").*);
        this.group = EMPTY;
        this.tax = EMPTY;
        this.shippingType = EMPTY;
        this.shippingCost = EMPTY;
        this.shippingAddress = StreetAddress.create();
        Inheritance.bindOverrides(this);
    }
    

    pub fn setData(self: *Self, itemHashMap: ?*HashMap) void {
        self.group = Inheritance.upcast(@TypeOf(self.group), Inheritance.cast(?*String, Inheritance.call(itemHashMap.?, "get", .{ (jclinit_N66516: { Inheritance.clinit(ShippingMethodData); break :jclinit_N66516 Inheritance.Declaring(ShippingMethodData, "GROUP").GROUP; }) })));
        self.tax = Inheritance.upcast(@TypeOf(self.tax), Inheritance.cast(?*String, Inheritance.call(itemHashMap.?, "get", .{ (jclinit_N66583: { Inheritance.clinit(OrderHistoryData); break :jclinit_N66583 Inheritance.Declaring(OrderHistoryData, "TAX").TAX; }) })));
        self.shippingType = Inheritance.upcast(@TypeOf(self.shippingType), Inheritance.cast(?*String, Inheritance.call(itemHashMap.?, "get", .{ (jclinit_N66650: { Inheritance.clinit(ShippingMethodData); break :jclinit_N66650 Inheritance.Declaring(ShippingMethodData, "NAME").NAME; }) })));
        self.shippingCost = Inheritance.upcast(@TypeOf(self.shippingCost), Inheritance.cast(?*String, Inheritance.call(itemHashMap.?, "get", .{ (jclinit_N66717: { Inheritance.clinit(ShippingMethodData); break :jclinit_N66717 Inheritance.Declaring(ShippingMethodData, "COST").COST; }) })));
        self.shippedDate = Inheritance.upcast(@TypeOf(self.shippedDate), Inheritance.cast(?*String, Inheritance.call(itemHashMap.?, "get", .{ (jclinit_N66784: { Inheritance.clinit(OrderHistoryData); break :jclinit_N66784 Inheritance.Declaring(OrderHistoryData, "SHIPPEDDATE").SHIPPEDDATE; }) })));
        _ = Inheritance.call(itemHashMap.?, "put", .{ (jclinit_N66833: { Inheritance.clinit(StreetAddressData); break :jclinit_N66833 Inheritance.Declaring(StreetAddressData, "NAME").NAME; }), Inheritance.call(itemHashMap.?, "get", .{ (jclinit_N66866: { Inheritance.clinit(ShippingAddressData); break :jclinit_N66866 Inheritance.Declaring(ShippingAddressData, "NAME").NAME; }) }) });
        _ = Inheritance.call(itemHashMap.?, "put", .{ (jclinit_N66907: { Inheritance.clinit(StreetAddressData); break :jclinit_N66907 Inheritance.Declaring(StreetAddressData, "STREET").STREET; }), Inheritance.call(itemHashMap.?, "get", .{ (jclinit_N66940: { Inheritance.clinit(ShippingAddressData); break :jclinit_N66940 Inheritance.Declaring(ShippingAddressData, "STREET").STREET; }) }) });
        _ = Inheritance.call(itemHashMap.?, "put", .{ (jclinit_N66981: { Inheritance.clinit(StreetAddressData); break :jclinit_N66981 Inheritance.Declaring(StreetAddressData, "CITY").CITY; }), Inheritance.call(itemHashMap.?, "get", .{ (jclinit_N67014: { Inheritance.clinit(ShippingAddressData); break :jclinit_N67014 Inheritance.Declaring(ShippingAddressData, "CITY").CITY; }) }) });
        _ = Inheritance.call(itemHashMap.?, "put", .{ (jclinit_N67055: { Inheritance.clinit(StreetAddressData); break :jclinit_N67055 Inheritance.Declaring(StreetAddressData, "STATE").STATE; }), Inheritance.call(itemHashMap.?, "get", .{ (jclinit_N67088: { Inheritance.clinit(ShippingAddressData); break :jclinit_N67088 Inheritance.Declaring(ShippingAddressData, "STATE").STATE; }) }) });
        _ = Inheritance.call(itemHashMap.?, "put", .{ (jclinit_N67129: { Inheritance.clinit(StreetAddressData); break :jclinit_N67129 Inheritance.Declaring(StreetAddressData, "CODE").CODE; }), Inheritance.call(itemHashMap.?, "get", .{ (jclinit_N67162: { Inheritance.clinit(ShippingAddressData); break :jclinit_N67162 Inheritance.Declaring(ShippingAddressData, "CODE").CODE; }) }) });
        _ = Inheritance.call(itemHashMap.?, "put", .{ (jclinit_N67203: { Inheritance.clinit(StreetAddressData); break :jclinit_N67203 Inheritance.Declaring(StreetAddressData, "COUNTRY").COUNTRY; }), Inheritance.call(itemHashMap.?, "get", .{ (jclinit_N67236: { Inheritance.clinit(ShippingAddressData); break :jclinit_N67236 Inheritance.Declaring(ShippingAddressData, "COUNTRY").COUNTRY; }) }) });
        self.shippingAddress = Inheritance.callStatic(StreetAddress, "create1", .{ itemHashMap });
    }
    

    pub fn setGroup(self: *Self, value: ?*String) void {
        self.group = value;
    }
    

    pub fn setTax(self: *Self, value: ?*String) void {
        self.tax = value;
    }
    

    pub fn setShippingType(self: *Self, value: ?*String) void {
        self.shippingType = value;
    }
    

    pub fn setShippingCost(self: *Self, value: ?*String) void {
        self.shippingCost = value;
    }
    

    pub fn setShippingAddress(self: *Self, value: ?*StreetAddress) void {
        self.shippingAddress = value;
    }
    

    pub fn setSpecial(self: *Self, value: ?*String) void {
        self.special = value;
    }
    

    pub fn getGroup(self: *Self) ?*String {
        return Inheritance.upcast(?*String, self.group);
    }
    

    pub fn getTax(self: *Self) ?*String {
        return Inheritance.upcast(?*String, self.tax);
    }
    

    pub fn getShippingType(self: *Self) ?*String {
        return Inheritance.upcast(?*String, self.shippingType);
    }
    

    pub fn getShippingCost(self: *Self) ?*String {
        return Inheritance.upcast(?*String, self.shippingCost);
    }
    

    pub fn getShippingAddress(self: *Self) ?*StreetAddress {
        return Inheritance.upcast(?*StreetAddress, self.shippingAddress);
    }
    

    pub fn getSpecial(self: *Self) ?*String {
        return Inheritance.upcast(?*String, self.special);
    }
    

    pub fn toHashMap(self: *Self) ?*HashMap {
        const hashMap: ?*HashMap = Inheritance.upcast(?*HashMap, Inheritance.receiver(&self.base, "toHashMap").toHashMap());
        _ = Inheritance.call(hashMap.?, "put", .{ (jclinit_N68111: { Inheritance.clinit(ShippingMethodData); break :jclinit_N68111 Inheritance.Declaring(ShippingMethodData, "GROUP").GROUP; }), self.group });
        _ = Inheritance.call(hashMap.?, "put", .{ (jclinit_N68161: { Inheritance.clinit(OrderHistoryData); break :jclinit_N68161 Inheritance.Declaring(OrderHistoryData, "TAX").TAX; }), self.tax });
        _ = Inheritance.call(hashMap.?, "put", .{ (jclinit_N68211: { Inheritance.clinit(ShippingMethodData); break :jclinit_N68211 Inheritance.Declaring(ShippingMethodData, "NAME").NAME; }), self.shippingType });
        _ = Inheritance.call(hashMap.?, "put", .{ (jclinit_N68261: { Inheritance.clinit(ShippingMethodData); break :jclinit_N68261 Inheritance.Declaring(ShippingMethodData, "COST").COST; }), self.shippingCost });
        _ = Inheritance.call(hashMap.?, "put", .{ (jclinit_N68311: { Inheritance.clinit(OrderHistoryData); break :jclinit_N68311 Inheritance.Declaring(OrderHistoryData, "SHIPPEDDATE").SHIPPEDDATE; }), self.shippedDate });
        _ = Inheritance.call(hashMap.?, "put", .{ Inheritance.fieldPointer(EntryData.getInstance().?, "SPECIAL").*, self.special });
        return Inheritance.upcast(?*HashMap, hashMap);
    }
};

