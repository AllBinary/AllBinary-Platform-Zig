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
// package org.allbinary.game.combat

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const DamageableBaseBehavior = @import("org/allbinary/game/combat/damage/DamageableBaseBehavior.zig").DamageableBaseBehavior;
const DestroyableBaseBehavior = @import("org/allbinary/game/combat/destroy/DestroyableBaseBehavior.zig").DestroyableBaseBehavior;

pub const CombatBaseBehavior = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.game.combat.CombatBaseBehavior";
    pub const java_virtual = true;
    jdynamic: ?Object = null,
    damageableBaseBehavior: ?*DamageableBaseBehavior = null,
    destroyableBaseBehavior: ?*DestroyableBaseBehavior = null,
    readyForExplosion: bool = false,
    pub var NULL_COMBAT_BEHAVIOR: ?*CombatBaseBehavior = null;

    // Static fields with runtime initializers: call staticInit once at startup
    pub fn staticInit() void {
        NULL_COMBAT_BEHAVIOR = Inheritance.callStatic(CombatBaseBehavior, "create2", .{ DamageableBaseBehavior.getInstance(), DestroyableBaseBehavior.getInstance() });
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
        
        
        this.readyForExplosion = false;
    }
    

    pub fn create2(damageableBaseBehavior: ?*DamageableBaseBehavior, destroyableBaseBehavior: ?*DestroyableBaseBehavior) *Self {
        Self.jclinit();
        const this = allocator.create(Self) catch unreachable;
        this.* = .{};
        Inheritance.setDynamic(this);
        this.jinit2(damageableBaseBehavior, destroyableBaseBehavior);
        return this;
    }

    pub fn jinit2(this: *Self, damageableBaseBehavior: ?*DamageableBaseBehavior, destroyableBaseBehavior: ?*DestroyableBaseBehavior) void {
        _ = &this;
        this.initFields();
        this.damageableBaseBehavior = damageableBaseBehavior;
        this.destroyableBaseBehavior = destroyableBaseBehavior;
    }
    

    pub fn getDamageableBaseBehavior(self: *Self) ?*DamageableBaseBehavior {
        return Inheritance.upcast(?*DamageableBaseBehavior, self.damageableBaseBehavior);
    }
    

    pub fn getDestroyableBaseBehavior(self: *Self) ?*DestroyableBaseBehavior {
        return Inheritance.upcast(?*DestroyableBaseBehavior, self.destroyableBaseBehavior);
    }
    

    pub fn isReadyForExplosion(self: *Self) bool {
        return self.readyForExplosion;
    }
    

    pub fn setReadyForExplosion(self: *Self, readyForExplosion: bool) void {
        self.readyForExplosion = readyForExplosion;
    }
};

