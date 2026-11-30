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
// package org.allbinary.game.configuration.persistance

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const GamePersistanceStrings = @import("org/allbinary/game/configuration/persistance/GamePersistanceStrings.zig").GamePersistanceStrings;
const KeyValuePersistance = @import("org/allbinary/game/configuration/persistance/KeyValuePersistance.zig").KeyValuePersistance;

pub const GamePersistanceSingleton = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.game.configuration.persistance.GamePersistanceSingleton";
    base: KeyValuePersistance = undefined,
    var GAME_PERSISTANCE: ?*GamePersistanceSingleton = null;

    // Static fields with runtime initializers: call staticInit once at startup
    pub fn staticInit() void {
        GAME_PERSISTANCE = GamePersistanceSingleton.create();
    }

    var jclinit_done: bool = false;
    pub fn jclinit() void {
        if (jclinit_done) return;
        jclinit_done = true;
        Inheritance.clinit(KeyValuePersistance);
        staticInit();
    }
    

    pub fn getInstance() ?*GamePersistanceSingleton {
        Self.jclinit();
        return Inheritance.upcast(?*GamePersistanceSingleton, Inheritance.upcast(?*GamePersistanceSingleton, GamePersistanceSingleton.GAME_PERSISTANCE));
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
        Inheritance.construct(&this.base, "create1", .{ Inheritance.fieldPointer(GamePersistanceStrings.getInstance().?, "SAVED_GAME_RECORD_ID").* });
        Inheritance.bindOverrides(this);
    }
};

