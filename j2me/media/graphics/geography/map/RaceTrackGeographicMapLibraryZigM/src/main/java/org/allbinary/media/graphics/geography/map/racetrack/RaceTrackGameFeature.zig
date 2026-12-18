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
// package org.allbinary.media.graphics.geography.map.racetrack

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const GameFeature = @import("org/allbinary/game/configuration/feature/GameFeature.zig").GameFeature;

pub const RaceTrackGameFeature = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.media.graphics.geography.map.racetrack.RaceTrackGameFeature";
    base: GameFeature = undefined,
    pub var MINI_MAP: ?*GameFeature = null;
    pub var AUTO_FINISH_AI: ?*GameFeature = null;

    // Static fields with runtime initializers: call staticInit once at startup
    pub fn staticInit() void {
        MINI_MAP = Inheritance.upcast(?*GameFeature, Inheritance.callStatic(RaceTrackGameFeature, "create1", .{ String.literal("Mini Map") }));
        AUTO_FINISH_AI = Inheritance.upcast(?*GameFeature, Inheritance.callStatic(RaceTrackGameFeature, "create1", .{ String.literal("Auto Finish AI") }));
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
        Inheritance.clinit(GameFeature);
        staticInit();
    }
    

    pub fn create1(name: ?*String) *Self {
        Self.jclinit();
        const this = allocator.create(Self) catch unreachable;
        this.* = .{};
        Inheritance.setDynamic(this);
        this.jinit1(name);
        return this;
    }

    pub fn jinit1(this: *Self, name: ?*String) void {
        _ = &this;
        Inheritance.construct(&this.base, "create1", .{ name });
        Inheritance.bindOverrides(this);
    }
};

