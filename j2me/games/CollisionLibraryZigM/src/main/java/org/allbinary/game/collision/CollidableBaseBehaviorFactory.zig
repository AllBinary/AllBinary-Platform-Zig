// 
// AllBinary Open License Version 1 
// Copyright (c) 2025 AllBinary 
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
// package org.allbinary.game.collision

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const CollidableBaseBehavior = @import("org/allbinary/game/collision/CollidableBaseBehavior.zig").CollidableBaseBehavior;
const CollidableBaseBehaviorFactoryInterface = @import("org/allbinary/game/collision/CollidableBaseBehaviorFactoryInterface.zig").CollidableBaseBehaviorFactoryInterface;
const RuntimeException = @import("java/lang/RuntimeException.zig").RuntimeException;

pub const CollidableBaseBehaviorFactory = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.game.collision.CollidableBaseBehaviorFactory";
    pub const java_virtual = true;
    pub const java_interfaces = .{ CollidableBaseBehaviorFactoryInterface };
    jdynamic: ?Object = null,
    // Implements CollidableBaseBehaviorFactoryInterface

    pub fn create() *Self {
        const this = allocator.create(Self) catch unreachable;
        this.* = .{};
        Inheritance.setDynamic(this);
        this.jinit();
        return this;
    }

    pub fn jinit(this: *Self) void {
        _ = &this;
    }
    

    pub fn createBehavior(self: *Self) ?*CollidableBaseBehavior {
        _ = &self;
        std.debug.panic("{any}", .{error.RuntimeException});
    }
};

