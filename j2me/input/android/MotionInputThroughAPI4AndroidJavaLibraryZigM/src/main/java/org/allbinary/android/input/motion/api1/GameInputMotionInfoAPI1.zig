//
// AllBinary Open License Version 1
// Copyright (c) 2009 AllBinary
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
// package org.allbinary.android.input.motion.api1

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const GameInputMotionInfo = @import("org/allbinary/android/input/motion/GameInputMotionInfo.zig").GameInputMotionInfo;

pub const GameInputMotionInfoAPI1 = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.android.input.motion.api1.GameInputMotionInfoAPI1";
    base: GameInputMotionInfo = undefined,
    var instance: ?*GameInputMotionInfoAPI1 = null;

    // Static fields with runtime initializers: call staticInit once at startup
    pub fn staticInit() void {
        instance = GameInputMotionInfoAPI1.create();
    }

    var jclinit_done: bool = false;
    pub fn jclinit() void {
        if (jclinit_done) return;
        jclinit_done = true;
        Inheritance.clinit(GameInputMotionInfo);
        staticInit();
    }
    

    pub fn getInstance() ?*GameInputMotionInfoAPI1 {
        Self.jclinit();
        return Inheritance.upcast(?*GameInputMotionInfoAPI1, Inheritance.upcast(?*GameInputMotionInfoAPI1, GameInputMotionInfoAPI1.instance));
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
        Inheritance.construct(&this.base, "create2", .{ 4, 1 });
        Inheritance.bindOverrides(this);
    }
};

