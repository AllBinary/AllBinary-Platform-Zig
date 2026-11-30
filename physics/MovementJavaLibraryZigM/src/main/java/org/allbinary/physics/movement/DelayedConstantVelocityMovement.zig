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
// package org.allbinary.physics.movement

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const AllBinaryGameLayer = @import("org/allbinary/game/layer/AllBinaryGameLayer.zig").AllBinaryGameLayer;
const BasicVelocityProperties = @import("org/allbinary/game/physics/velocity/BasicVelocityProperties.zig").BasicVelocityProperties;
const BasicDecimal = @import("org/allbinary/logic/math/BasicDecimal.zig").BasicDecimal;
const GameTickTimeDelayHelperFactory = @import("org/allbinary/time/GameTickTimeDelayHelperFactory.zig").GameTickTimeDelayHelperFactory;
const TimeDelayHelper = @import("org/allbinary/time/TimeDelayHelper.zig").TimeDelayHelper;
const BasicConstantVelocityMovement = @import("org/allbinary/physics/movement/BasicConstantVelocityMovement.zig").BasicConstantVelocityMovement;
const Exception = @import("java/lang/Exception.zig").Exception;

pub const DelayedConstantVelocityMovement = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.physics.movement.DelayedConstantVelocityMovement";
    base: BasicConstantVelocityMovement = undefined,
    timeDelayHelper: ?*TimeDelayHelper = null,

    fn initFields(this: *Self) void {
        this.timeDelayHelper = Inheritance.callStatic(TimeDelayHelper, "create1", .{ 60 });
    }
    

    pub fn create2(basicDecimal: ?*BasicDecimal, velocityProperties: ?*BasicVelocityProperties) *Self {
        const this = allocator.create(Self) catch unreachable;
        this.* = .{};
        Inheritance.setDynamic(this);
        this.jinit2(basicDecimal, velocityProperties);
        return this;
    }

    pub fn jinit2(this: *Self, basicDecimal: ?*BasicDecimal, velocityProperties: ?*BasicVelocityProperties) void {
        _ = &this;
        Inheritance.construct(&this.base, "create2", .{ basicDecimal, velocityProperties });
        this.initFields();
        Inheritance.bindOverrides(this);
    }
    

    pub fn init(self: *Self, speedBasicDecimal: ?*BasicDecimal, angle: i32, otherAngle: i32) void {
        _ = speedBasicDecimal;
        _ = angle;
        _ = otherAngle;
        _ = &self;
    }
    

    // throws Exception
    pub fn process(self: *Self, layer: ?*AllBinaryGameLayer) void {
        if (Inheritance.call(self.timeDelayHelper.?, "isTime", .{ Inheritance.fieldPointer(GameTickTimeDelayHelperFactory.getInstance().?, "startTime").* })) {
            _ = Inheritance.callSuper(&self.base, "process", .{ layer });
        }
    }
};

