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
// package org.allbinary.game.collision

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const CollisionType = @import("org/allbinary/game/collision/CollisionType.zig").CollisionType;

pub const CollisionTypeFactory = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.game.collision.CollisionTypeFactory";
    pub const java_virtual = true;
    jdynamic: ?Object = null,
    NONE: ?*CollisionType = null,
    DAMAGE: ?*CollisionType = null,
    PICKUP: ?*CollisionType = null,
    COLLISION: ?*CollisionType = null,
    var SINGLETON: ?*CollisionTypeFactory = null;

    // Static fields with runtime initializers: call staticInit once at startup
    pub fn staticInit() void {
        SINGLETON = CollisionTypeFactory.create();
    }

    var jclinit_state: u8 = 0;
    pub fn jclinit() void {
        if (@atomicLoad(u8, &jclinit_state, .acquire) == 2) return;
        Inheritance.classInitEnter();
        if (jclinit_state != 0) {
            Inheritance.classInitExit();
            return;
        }
        jclinit_state = 1;
        defer {
            @atomicStore(u8, &jclinit_state, 2, .release);
            Inheritance.classInitExit();
        }
        staticInit();
    }

    fn initFields(this: *Self) void {
        this.NONE = Inheritance.callStatic(CollisionType, "create1", .{ String.literal("None") });
        this.DAMAGE = Inheritance.callStatic(CollisionType, "create1", .{ String.literal("Damage") });
        this.PICKUP = Inheritance.callStatic(CollisionType, "create1", .{ String.literal("Pickup") });
        this.COLLISION = Inheritance.callStatic(CollisionType, "create1", .{ String.literal("Collision") });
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
    

    pub fn getInstance() ?*CollisionTypeFactory {
        Self.jclinit();
        return Inheritance.upcast(?*CollisionTypeFactory, Inheritance.upcast(?*CollisionTypeFactory, CollisionTypeFactory.SINGLETON));
    }
};

