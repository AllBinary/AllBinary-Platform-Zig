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
// package org.allbinary.thread

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const ThreadPool = @import("org/allbinary/thread/ThreadPool.zig").ThreadPool;

pub const SoundThreadPool = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.thread.SoundThreadPool";
    var instance: ?*ThreadPool = null;

    // Static fields with runtime initializers: call staticInit once at startup
    pub fn staticInit() void {
        instance = Inheritance.callStatic(ThreadPool, "create3", .{ String.literal("Sound"), 1, (jclinit_N65619: { Inheritance.clinit(ThreadPool); break :jclinit_N65619 Inheritance.Declaring(ThreadPool, "NORMAL_PRIORITY").NORMAL_PRIORITY; }) });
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
    

    pub fn getInstance() ?*ThreadPool {
        Self.jclinit();
        return Inheritance.upcast(?*ThreadPool, Inheritance.upcast(?*ThreadPool, SoundThreadPool.instance));
    }
};

