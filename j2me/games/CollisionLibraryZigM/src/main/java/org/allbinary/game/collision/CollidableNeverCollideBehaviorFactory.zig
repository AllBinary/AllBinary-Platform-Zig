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
const CollidableBaseBehavior = @import("org/allbinary/game/collision/CollidableBaseBehavior.zig").CollidableBaseBehavior;
const CollidableBaseBehaviorFactory = @import("org/allbinary/game/collision/CollidableBaseBehaviorFactory.zig").CollidableBaseBehaviorFactory;
const CollidableNeverCollideBehavior = @import("org/allbinary/game/collision/CollidableNeverCollideBehavior.zig").CollidableNeverCollideBehavior;

pub const CollidableNeverCollideBehaviorFactory = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.game.collision.CollidableNeverCollideBehaviorFactory";
    base: CollidableBaseBehaviorFactory = undefined,
    instance: ?*CollidableNeverCollideBehavior = null,
    var instanceC: ?*CollidableNeverCollideBehaviorFactory = null;

    // Static fields with runtime initializers: call staticInit once at startup
    pub fn staticInit() void {
        instanceC = CollidableNeverCollideBehaviorFactory.create();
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
        this.instance = Inheritance.callStatic(CollidableNeverCollideBehavior, "create1", .{ false });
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
    

    pub fn getInstance() ?*CollidableNeverCollideBehaviorFactory {
        Self.jclinit();
        return Inheritance.upcast(?*CollidableNeverCollideBehaviorFactory, Inheritance.upcast(?*CollidableNeverCollideBehaviorFactory, CollidableNeverCollideBehaviorFactory.instanceC));
    }
    

    pub fn createBehavior(self: *Self) ?*CollidableBaseBehavior {
        return Inheritance.upcast(?*CollidableBaseBehavior, Inheritance.upcast(?*CollidableBaseBehavior, self.instance));
    }
};

