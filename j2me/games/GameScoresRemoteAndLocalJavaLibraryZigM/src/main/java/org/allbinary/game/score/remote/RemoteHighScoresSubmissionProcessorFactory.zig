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
// package org.allbinary.game.score.remote

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const RemoteHighScoresSubmissionProcessor = @import("org/allbinary/game/score/remote/RemoteHighScoresSubmissionProcessor.zig").RemoteHighScoresSubmissionProcessor;
const RemoteHighScoresSubmissionProcessorInterface = @import("org/allbinary/game/score/remote/RemoteHighScoresSubmissionProcessorInterface.zig").RemoteHighScoresSubmissionProcessorInterface;

pub const RemoteHighScoresSubmissionProcessorFactory = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.game.score.remote.RemoteHighScoresSubmissionProcessorFactory";
    var SINGLETON: ?*RemoteHighScoresSubmissionProcessorInterface = null;

    // Static fields with runtime initializers: call staticInit once at startup
    pub fn staticInit() void {
        SINGLETON = Inheritance.upcast(?*RemoteHighScoresSubmissionProcessorInterface, RemoteHighScoresSubmissionProcessor.create());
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
    

    pub fn getInstance() ?*RemoteHighScoresSubmissionProcessorInterface {
        Self.jclinit();
        return Inheritance.upcast(?*RemoteHighScoresSubmissionProcessorInterface, Inheritance.upcast(?*RemoteHighScoresSubmissionProcessorInterface, RemoteHighScoresSubmissionProcessorFactory.SINGLETON));
    }
};

