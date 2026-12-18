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
// package org.allbinary.game.ag.layer.hud.basic.time

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const PrimitiveLongSingleton = @import("org/allbinary/logic/math/PrimitiveLongSingleton.zig").PrimitiveLongSingleton;
const PrimitiveLongUtil = @import("org/allbinary/logic/math/PrimitiveLongUtil.zig").PrimitiveLongUtil;
const GameTickTimeDelayHelper = @import("org/allbinary/time/GameTickTimeDelayHelper.zig").GameTickTimeDelayHelper;
const GameTickTimeDelayHelperFactory = @import("org/allbinary/time/GameTickTimeDelayHelperFactory.zig").GameTickTimeDelayHelperFactory;

pub const HudTimer = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.game.ag.layer.hud.basic.time.HudTimer";
    pub const java_virtual = true;
    jdynamic: ?Object = null,
    startTime: i64 = 0,
    hundredthTime: i64 = 0,
    maxTime: i64 = 0,
    modifier: i64 = 0,
    hundrethsString: []u16 = &.{},
    totalDigits: i32 = 0,
    primitiveLongUtil: ?*PrimitiveLongUtil = null,
    MAX: []u16 = &.{},
    gameTickTimeDelayHelper: ?*GameTickTimeDelayHelper = null,

    fn initFields(this: *Self) void {
        this.startTime = Inheritance.number(i64, -1);
        this.hundredthTime = 0;
        
        this.modifier = 0;
        this.hundrethsString = Inheritance.fieldPointer(PrimitiveLongSingleton.getInstance().?, "ZERO").*;
        this.totalDigits = 1;
        
        this.MAX = (allocator.dupe(u16, &[_]u16{ 'L', 'O', 'L' }) catch unreachable);
        this.gameTickTimeDelayHelper = Inheritance.upcast(?*GameTickTimeDelayHelper, GameTickTimeDelayHelperFactory.getInstance());
    }
    

    pub fn create1(maxTime: i32) *Self {
        const this = allocator.create(Self) catch unreachable;
        this.* = .{};
        Inheritance.setDynamic(this);
        this.jinit1(maxTime);
        return this;
    }

    pub fn jinit1(this: *Self, maxTime: i32) void {
        _ = &this;
        this.initFields();
        this.primitiveLongUtil = Inheritance.upcast(@TypeOf(this.primitiveLongUtil), Inheritance.callStatic(PrimitiveLongUtil, "createPowerOfTen", .{ maxTime }));
        this.maxTime = Inheritance.number(i64, maxTime);
    }
    

    pub fn start(self: *Self) void {
        self.hundredthTime = 0;
        self.startTime = Inheritance.fieldPointer(self.gameTickTimeDelayHelper.?, "startTime").*;
    }
    

    pub fn get(self: *Self) i64 {
        return self.hundredthTime;
    }
    

    pub fn update(self: *Self) void {
        const lastLowerTime: i64 = self.hundredthTime;
        var currentTime: i64 = (Inheritance.arithmetic(.subtract, (Inheritance.plus(self.modifier, Inheritance.fieldPointer(self.gameTickTimeDelayHelper.?, "startTime").*)), self.startTime));
        if (currentTime < 0) {
            currentTime = 0;
        }
        self.hundredthTime = @divTrunc(currentTime, 100);
        if (self.hundredthTime >= self.maxTime) {
            if (self.startTime > 0) {
                self.hundrethsString = self.MAX;
            }
        } else if (lastLowerTime != self.hundredthTime) {
            self.hundrethsString = Inheritance.upcast(@TypeOf(self.hundrethsString), Inheritance.call(self.primitiveLongUtil.?, "getCharArray", .{ Inheritance.number(i32, self.hundredthTime) }));
            self.totalDigits = Inheritance.call(self.primitiveLongUtil.?, "getCurrentTotalDigits", .{  });
        }
    }
    

    pub fn reduce(self: *Self, value: i32) void {
        self.modifier -= Inheritance.number(i64, value);
    }
    

    pub fn add(self: *Self, value: i32) void {
        self.modifier += Inheritance.number(i64, value);
    }
    

    pub fn getTimeChars(self: *Self) []u16 {
        return self.hundrethsString;
    }
    

    pub fn getCurrentTotalDigits(self: *Self) i32 {
        return self.totalDigits;
    }
};

