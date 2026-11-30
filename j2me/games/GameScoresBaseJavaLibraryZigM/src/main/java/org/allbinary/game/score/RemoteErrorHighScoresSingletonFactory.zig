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
// package org.allbinary.game.score

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const CommonStrings = @import("org/allbinary/string/CommonStrings.zig").CommonStrings;
const HighScores = @import("org/allbinary/game/score/HighScores.zig").HighScores;

pub const RemoteErrorHighScoresSingletonFactory = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.game.score.RemoteErrorHighScoresSingletonFactory";
    var SINGLETON: ?*HighScores = null;

    // Static fields with runtime initializers: call staticInit once at startup
    pub fn staticInit() void {
        SINGLETON = Inheritance.callStatic(HighScores, "create3", .{ Inheritance.fieldPointer(CommonStrings.getInstance().?, "LOADING").*, String.literal("Remote High Scores Did Not Load"), Inheritance.fieldPointer(CommonStrings.getInstance().?, "PERIODS").* });
    }

    var jclinit_done: bool = false;
    pub fn jclinit() void {
        if (jclinit_done) return;
        jclinit_done = true;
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
    }
    

    pub fn getInstance() ?*HighScores {
        Self.jclinit();
        return Inheritance.upcast(?*HighScores, Inheritance.upcast(?*HighScores, RemoteErrorHighScoresSingletonFactory.SINGLETON));
    }
};

