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
// package org.allbinary.game.combat.damage

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const Paintable = @import("org/allbinary/graphics/paint/Paintable.zig").Paintable;

pub const DamageFloaters = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.game.combat.damage.DamageFloaters";
    base: Paintable = undefined,
    var SINGLETON: ?*DamageFloaters = null;

    // Static fields with runtime initializers: call staticInit once at startup
    pub fn staticInit() void {
        SINGLETON = DamageFloaters.create();
    }

    var jclinit_done: bool = false;
    pub fn jclinit() void {
        if (jclinit_done) return;
        jclinit_done = true;
        Inheritance.clinit(Paintable);
        staticInit();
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
        Inheritance.bindOverrides(this);
    }
    

    pub fn getInstance() ?*DamageFloaters {
        Self.jclinit();
        return Inheritance.upcast(?*DamageFloaters, Inheritance.upcast(?*DamageFloaters, DamageFloaters.SINGLETON));
    }
    

    pub fn add(self: *Self, damage: i32) void {
        _ = damage;
        _ = &self;
    }
};

