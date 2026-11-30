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
// package org.allbinary.game.physics.acceleration

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const BasicVelocityProperties = @import("org/allbinary/game/physics/velocity/BasicVelocityProperties.zig").BasicVelocityProperties;

pub const GravityUtil = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.game.physics.acceleration.GravityUtil";
    GAME_GRAVITY_VELOCITY: i32 = 0,
    MAX_GAME_VELOCITY: i32 = 0,
    var instance: ?*GravityUtil = null;

    // Static fields with runtime initializers: call staticInit once at startup
    pub fn staticInit() void {
        instance = GravityUtil.create();
    }

    var jclinit_done: bool = false;
    pub fn jclinit() void {
        if (jclinit_done) return;
        jclinit_done = true;
        staticInit();
    }

    fn initFields(this: *Self) void {
        this.GAME_GRAVITY_VELOCITY = 1800;
        this.MAX_GAME_VELOCITY = 18000;
    }

    pub fn create() *Self {
        Self.jclinit();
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
    

    pub fn getInstance() ?*GravityUtil {
        Self.jclinit();
        return Inheritance.upcast(?*GravityUtil, Inheritance.upcast(?*GravityUtil, GravityUtil.instance));
    }
    

    pub fn process(self: *Self, velocityProperties: ?*BasicVelocityProperties, customGravity: i32) void {
        _ = &self;
        _ = Inheritance.call(velocityProperties.?.getVelocityYBasicDecimalP().?, "addint", .{ customGravity });
    }
};

