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
const CollidableAlwaysPickupNeverCollideBehavior = @import("org/allbinary/game/collision/CollidableAlwaysPickupNeverCollideBehavior.zig").CollidableAlwaysPickupNeverCollideBehavior;
const CollidableBaseBehavior = @import("org/allbinary/game/collision/CollidableBaseBehavior.zig").CollidableBaseBehavior;
const CollidableBaseBehaviorFactory = @import("org/allbinary/game/collision/CollidableBaseBehaviorFactory.zig").CollidableBaseBehaviorFactory;

pub const CollidableAlwaysPickupNeverCollideBehaviorFactory = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.game.collision.CollidableAlwaysPickupNeverCollideBehaviorFactory";
    base: CollidableBaseBehaviorFactory = undefined,
    instance: ?*CollidableAlwaysPickupNeverCollideBehavior = null,
    var instanceC: ?*CollidableAlwaysPickupNeverCollideBehaviorFactory = null;

    // Static fields with runtime initializers: call staticInit once at startup
    pub fn staticInit() void {
        instanceC = CollidableAlwaysPickupNeverCollideBehaviorFactory.create();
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
        Inheritance.clinit(CollidableBaseBehaviorFactory);
        staticInit();
    }

    fn initFields(this: *Self) void {
        this.instance = CollidableAlwaysPickupNeverCollideBehavior.create();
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
        Inheritance.construct(&this.base, "create", .{});
        this.initFields();
        Inheritance.bindOverrides(this);
    }
    

    pub fn getInstance() ?*CollidableAlwaysPickupNeverCollideBehaviorFactory {
        Self.jclinit();
        return Inheritance.upcast(?*CollidableAlwaysPickupNeverCollideBehaviorFactory, Inheritance.upcast(?*CollidableAlwaysPickupNeverCollideBehaviorFactory, CollidableAlwaysPickupNeverCollideBehaviorFactory.instanceC));
    }
    

    pub fn createBehavior(self: *Self) ?*CollidableBaseBehavior {
        return Inheritance.upcast(?*CollidableBaseBehavior, Inheritance.upcast(?*CollidableBaseBehavior, self.instance));
    }
};

