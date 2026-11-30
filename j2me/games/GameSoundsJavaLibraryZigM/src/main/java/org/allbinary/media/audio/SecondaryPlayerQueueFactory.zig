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
// package org.allbinary.media.audio

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const PlayerQueue = @import("org/allbinary/media/audio/PlayerQueue.zig").PlayerQueue;

pub const SecondaryPlayerQueueFactory = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.media.audio.SecondaryPlayerQueueFactory";
    var SINGLETON: ?*PlayerQueue = null;

    // Static fields with runtime initializers: call staticInit once at startup
    pub fn staticInit() void {
        SINGLETON = Inheritance.callStatic(PlayerQueue, "create1", .{ 4 });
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
    

    pub fn getInstance() ?*PlayerQueue {
        Self.jclinit();
        return Inheritance.upcast(?*PlayerQueue, Inheritance.upcast(?*PlayerQueue, SecondaryPlayerQueueFactory.SINGLETON));
    }
};

