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
const PriorityRunnable = @import("org/allbinary/thread/PriorityRunnable.zig").PriorityRunnable;
const ThreadPool = @import("org/allbinary/thread/ThreadPool.zig").ThreadPool;
const Runnable = @import("java/lang/Runnable.zig").Runnable;

//This is mainly for network communications.
pub const PathFindingThreadPool = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.thread.PathFindingThreadPool";
    base: ThreadPool = undefined,
    var instance: ?*ThreadPool = null;

    // Static fields with runtime initializers: call staticInit once at startup
    pub fn staticInit() void {
        instance = Inheritance.upcast(?*ThreadPool, Inheritance.callStatic(PathFindingThreadPool, "create3", .{ String.literal("PathFinding"), 1, 1 }));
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
        Inheritance.clinit(ThreadPool);
        staticInit();
    }
    

    pub fn getInstance() ?*ThreadPool {
        Self.jclinit();
        return Inheritance.upcast(?*ThreadPool, Inheritance.upcast(?*ThreadPool, PathFindingThreadPool.instance));
    }
    

    pub fn create3(poolName: ?*String, numThreads: i32, priority: i32) *Self {
        Self.jclinit();
        const this = allocator.create(Self) catch unreachable;
        this.* = .{};
        Inheritance.setDynamic(this);
        this.jinit3(poolName, numThreads, priority);
        return this;
    }

    pub fn jinit3(this: *Self, poolName: ?*String, numThreads: i32, priority: i32) void {
        _ = &this;
        _ = priority;
        Inheritance.construct(&this.base, "create3", .{ poolName, numThreads, (jclinit_N65743: { Inheritance.clinit(ThreadPool); break :jclinit_N65743 Inheritance.Declaring(ThreadPool, "NORMAL_PRIORITY").NORMAL_PRIORITY; }) });
        Inheritance.bindOverrides(this);
    }
    

    pub fn runTaskWithPriority(self: *Self, task: ?*PriorityRunnable) void {
        _ = Inheritance.callSuper(&self.base, "runTaskWithPriority", .{ task });
    }
    

    pub fn runTask(self: *Self, task: ?*Runnable) void {
        _ = Inheritance.callSuper(&self.base, "runTask", .{ task });
    }
    

    pub fn startTask(self: *Self, task: ?*Runnable) void {
        _ = task;
        _ = &self;
    }
    

    pub fn completedTask(self: *Self, task: ?*Runnable) void {
        _ = task;
        _ = &self;
    }
};

