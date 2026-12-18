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
const GravityUtil = @import("org/allbinary/game/physics/acceleration/GravityUtil.zig").GravityUtil;
const VelocityProperties = @import("org/allbinary/game/physics/velocity/VelocityProperties.zig").VelocityProperties;
const BasicDecimal = @import("org/allbinary/logic/math/BasicDecimal.zig").BasicDecimal;
const BasicConstantVelocityMovement = @import("org/allbinary/physics/movement/BasicConstantVelocityMovement.zig").BasicConstantVelocityMovement;
const Exception = @import("java/lang/Exception.zig").Exception;

pub const BasicGravityConstantVelocityMovement = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.physics.movement.BasicGravityConstantVelocityMovement";
    base: BasicConstantVelocityMovement = undefined,
    gravityUtil: ?*GravityUtil = null,

    fn initFields(this: *Self) void {
        this.gravityUtil = Inheritance.upcast(?*GravityUtil, GravityUtil.getInstance());
    }
    

    pub fn create1(speedBasicDecimal: ?*BasicDecimal) *Self {
        const this = allocator.create(Self) catch unreachable;
        this.* = .{};
        Inheritance.setDynamic(this);
        this.jinit1(speedBasicDecimal);
        return this;
    }

    pub fn jinit1(this: *Self, speedBasicDecimal: ?*BasicDecimal) void {
        _ = &this;
        Inheritance.construct(&this.base, "create2", .{ speedBasicDecimal, Inheritance.callStatic(VelocityProperties, "create2", .{ Inheritance.number(i32, Inheritance.call(speedBasicDecimal.?, "getUnscaled", .{  })), Inheritance.number(i32, Inheritance.call(speedBasicDecimal.?, "getUnscaled", .{  })) }) });
        this.initFields();
        Inheritance.bindOverrides(this);
    }
    

    // throws Exception
    pub fn process(self: *Self, layer: ?*AllBinaryGameLayer) void {
        _ = Inheritance.callSuper(&self.base, "process", .{ layer });
        _ = Inheritance.call(self.gravityUtil.?, "process", .{ Inheritance.call(self, "getVelocityProperties", .{  }), Inheritance.fieldPointer(self.gravityUtil.?, "GAME_GRAVITY_VELOCITY").* });
    }
};

