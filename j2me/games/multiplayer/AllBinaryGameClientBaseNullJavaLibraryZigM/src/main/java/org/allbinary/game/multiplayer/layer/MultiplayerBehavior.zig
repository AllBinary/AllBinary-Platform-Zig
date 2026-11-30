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
// package org.allbinary.game.multiplayer.layer

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const StringUtil = @import("org/allbinary/logic/string/StringUtil.zig").StringUtil;

pub const MultiplayerBehavior = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.game.multiplayer.layer.MultiplayerBehavior";
    pub var NULL_MULTIPLAYER_BEHAVIOR: ?*MultiplayerBehavior = null;

    // Static fields with runtime initializers: call staticInit once at startup
    pub fn staticInit() void {
        NULL_MULTIPLAYER_BEHAVIOR = Inheritance.callStatic(MultiplayerBehavior, "create1", .{ Inheritance.fieldPointer(StringUtil.getInstance().?, "EMPTY_STRING").* });
    }

    var jclinit_done: bool = false;
    pub fn jclinit() void {
        if (jclinit_done) return;
        jclinit_done = true;
        staticInit();
    }
    

    pub fn create1(username: ?*String) *Self {
        Self.jclinit();
        const this = allocator.create(Self) catch unreachable;
        this.* = .{};
        Inheritance.setDynamic(this);
        this.jinit1(username);
        return this;
    }

    pub fn jinit1(this: *Self, username: ?*String) void {
        _ = &this;
        _ = username;
    }
    

    pub fn startTick(self: *Self) void {
        _ = &self;
    }
    

    pub fn endTick(self: *Self) void {
        _ = &self;
    }
    

    pub fn getApproximateElapsed(self: *Self) i64 {
        _ = &self;
        return 0;
    }
};

