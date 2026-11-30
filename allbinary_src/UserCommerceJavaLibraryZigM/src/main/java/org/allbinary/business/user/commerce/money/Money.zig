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
// package org.allbinary.business.user.commerce.money

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const AbPathData = @import("org/allbinary/logic/io/path/AbPathData.zig").AbPathData;
const StringMaker = @import("org/allbinary/logic/string/StringMaker.zig").StringMaker;
const StringUtil = @import("org/allbinary/logic/string/StringUtil.zig").StringUtil;
const StringValidationUtil = @import("org/allbinary/logic/string/StringValidationUtil.zig").StringValidationUtil;
const CommonPhoneStrings = @import("org/allbinary/string/CommonPhoneStrings.zig").CommonPhoneStrings;
const Long = @import("java/lang/Long.zig").Long;
const Float = @import("java/lang/Float.zig").Float;

pub const Money = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.business.user.commerce.money.Money";
    units: ?*Long = null,
    DEFAULT_CURRENCY: ?*String = null,

    fn initFields(this: *Self) void {
        
        this.DEFAULT_CURRENCY = String.literal("USD");
    }
    

    pub fn create1__Money(money: ?*Money) *Self {
        const this = allocator.create(Self) catch unreachable;
        this.* = .{};
        Inheritance.setDynamic(this);
        this.jinit1__Money(money);
        return this;
    }

    pub fn jinit1__Money(this: *Self, money: ?*Money) void {
        _ = &this;
        this.initFields();
        this.units = Inheritance.callStatic(Long, "create1", .{ money.?.getUnits() });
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
        this.units = Inheritance.callStatic(Long, "create1", .{ 0 });
    }
    

    // Java overloaded constructor with the same parameter count: Zig needs a different name
    pub fn create1__String(usDollarStr: ?*String) *Self {
        const this = allocator.create(Self) catch unreachable;
        this.* = .{};
        Inheritance.setDynamic(this);
        this.jinit1__String(usDollarStr);
        return this;
    }

    pub fn jinit1__String(this: *Self, usDollarStr: ?*String) void {
        _ = &this;
        this.initFields();
        if (!Object.isNull(usDollarStr) and Inheritance.call(StringValidationUtil.getInstance().?, "isNumber", .{ usDollarStr })) {
            this.units = Inheritance.callStatic(Long, "create1", .{ Inheritance.call(this, "convertUsdToUnits", .{ usDollarStr }) });
        }
    }
    

    // Java overloaded constructor with the same parameter count: Zig needs a different name
    pub fn create1__long(units: i64) *Self {
        const this = allocator.create(Self) catch unreachable;
        this.* = .{};
        Inheritance.setDynamic(this);
        this.jinit1__long(units);
        return this;
    }

    pub fn jinit1__long(this: *Self, units: i64) void {
        _ = &this;
        this.initFields();
        this.units = Inheritance.callStatic(Long, "create1", .{ units });
    }
    

    pub fn isValid(self: *Self) bool {
        if (!Object.isNull(self.units) and Inheritance.arithmetic(.greater, self.units.?.longValue(), 0) and Inheritance.arithmetic(.less, self.units.?.longValue(), @as(i64, std.math.maxInt(i64)))) {
            return true;
        } else {
            return false;
        }
    }
    

    pub fn add__Money(self: *Self, moreMoney: ?*Money) void {
        _ = Inheritance.call(self, "add", .{ Object.toString(Object.of(moreMoney)) });
    }
    

    // Java overloaded method with the same parameter count: Zig needs a different name
    pub fn add__String(self: *Self, usDollarStr: ?*String) void {
        self.units = Inheritance.callStatic(Long, "create1", .{ self.units.?.longValue() + Inheritance.call(self, "convertUsdToUnits", .{ usDollarStr }) });
    }
    

    pub fn subtract(self: *Self, usDollarStr: ?*String) void {
        self.units = Inheritance.callStatic(Long, "create1", .{ Inheritance.arithmetic(.subtract, self.units.?.longValue(), Inheritance.call(self, "convertUsdToUnits", .{ usDollarStr })) });
    }
    

    pub fn multiply__Float(self: *Self, multiplier: ?*Float) void {
        self.units = Inheritance.callStatic(Long, "create1", .{ Inheritance.callStatic(Float, "create1", .{ Inheritance.arithmetic(.multiply, self.units.?.longValue(), multiplier.?.floatValue()) }).longValue() });
    }
    

    // Java overloaded method with the same parameter count: Zig needs a different name
    pub fn multiply__int(self: *Self, multiplier: i32) void {
        self.units = Inheritance.callStatic(Long, "create1", .{ Inheritance.arithmetic(.multiply, self.units.?.longValue(), multiplier) });
    }
    

    pub fn convertUnitsTo(self: *Self, currency: ?*String) ?*String {
        const stringBuffer: ?*StringMaker = StringMaker.create();
        if (Inheritance.call(currency.?, "compareTo", .{ self.DEFAULT_CURRENCY }) == 0) {
            const dollar: i64 = Inheritance.divide(self.units.?.longValue(), 100);
            const cents: i64 = Inheritance.arithmetic(.subtract, self.units.?.longValue(), (dollar * 100));
            _ = Inheritance.call(stringBuffer.?, "append", .{ String.valueOf(Inheritance.callStatic(Long, "create1", .{ dollar })) });
            _ = Inheritance.call(stringBuffer.?, "append", .{ Inheritance.fieldPointer(AbPathData.getInstance().?, "EXTENSION_SEP").* });
            if (cents < 10) {
                _ = Inheritance.call(stringBuffer.?, "append", .{ Inheritance.fieldPointer(CommonPhoneStrings.getInstance().?, "ZERO").* });
            }
            _ = Inheritance.call(stringBuffer.?, "append", .{ String.valueOf(Inheritance.callStatic(Long, "create1", .{ cents })) });
        }
        return Inheritance.upcast(?*String, Object.toString(Object.of(stringBuffer)));
    }
    

    pub fn convertUsdToUnits(self: *Self, usDollarStr: ?*String) i64 {
        _ = &self;
        var localUnit: i64 = 0;
        const index: i32 = Inheritance.call(usDollarStr.?, "indexOf", .{ Inheritance.fieldPointer(AbPathData.getInstance().?, "EXTENSION_SEP").* });
        const stringUtil: ?*StringUtil = Inheritance.upcast(?*StringUtil, StringUtil.getInstance());
        var dollarStr: ?*String = Inheritance.upcast(?*String, Inheritance.fieldPointer(stringUtil.?, "EMPTY_STRING").*);
        var centsStr: ?*String = Inheritance.upcast(?*String, Inheritance.fieldPointer(stringUtil.?, "EMPTY_STRING").*);
        if (index < 1) {
            dollarStr = Inheritance.callStatic(String, "create1", .{ usDollarStr });
            centsStr = String.literal("00");
        } else {
            dollarStr = Inheritance.callStatic(String, "create1", .{ usDollarStr.?.substring2(0, index) });
            centsStr = Inheritance.callStatic(String, "create1", .{ Inheritance.call(usDollarStr.?, "substring", .{ index + 1 }) });
        }
        localUnit = Inheritance.callStatic(Long, "create1", .{ Inheritance.arithmetic(.multiply, Inheritance.callStatic(Long, "create1", .{ dollarStr }).longValue(), 100) }).longValue();
        localUnit += Inheritance.callStatic(Long, "create1", .{ centsStr }).longValue();
        return localUnit;
    }
    

    pub fn getUnits(self: *Self) i64 {
        return self.units.?.longValue();
    }
    

    pub fn getUnitsLong(self: *Self) ?*Long {
        return Inheritance.upcast(?*Long, self.units);
    }
    

    pub fn toString(self: *Self) ?*String {
        return Inheritance.callStatic(String, "create1", .{ Inheritance.call(self, "convertUnitsTo", .{ self.DEFAULT_CURRENCY }) });
    }
};

