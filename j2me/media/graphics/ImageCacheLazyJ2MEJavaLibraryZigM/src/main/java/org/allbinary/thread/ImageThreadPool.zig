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
const CommonLabels = @import("org/allbinary/string/CommonLabels.zig").CommonLabels;
const CommonStrings = @import("org/allbinary/string/CommonStrings.zig").CommonStrings;
const StringMaker = @import("org/allbinary/logic/string/StringMaker.zig").StringMaker;
const LogUtil = @import("org/allbinary/logic/communication/log/LogUtil.zig").LogUtil;
const ThreadPool = @import("org/allbinary/thread/ThreadPool.zig").ThreadPool;
const Runnable = @import("java/lang/Runnable.zig").Runnable;

//This is mainly for network communications.
pub const ImageThreadPool = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.thread.ImageThreadPool";
    base: ThreadPool = undefined,
    logUtil: ?*LogUtil = null,
    var instance: ?*ThreadPool = null;

    // Static fields with runtime initializers: call staticInit once at startup
    pub fn staticInit() void {
        instance = Inheritance.upcast(?*ThreadPool, Inheritance.callStatic(ImageThreadPool, "create3", .{ String.literal("ImageLoader"), 1, (jclinit_N65802: { Inheritance.clinit(ThreadPool); break :jclinit_N65802 Inheritance.Declaring(ThreadPool, "NORMAL_PRIORITY").NORMAL_PRIORITY; }) }));
    }

    var jclinit_done: bool = false;
    pub fn jclinit() void {
        if (jclinit_done) return;
        jclinit_done = true;
        Inheritance.clinit(ThreadPool);
        staticInit();
    }

    fn initFields(this: *Self) void {
        this.logUtil = Inheritance.upcast(?*LogUtil, LogUtil.getInstance());
    }
    

    pub fn getInstance() ?*ThreadPool {
        Self.jclinit();
        return Inheritance.upcast(?*ThreadPool, Inheritance.upcast(?*ThreadPool, ImageThreadPool.instance));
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
        Inheritance.construct(&this.base, "create3", .{ poolName, numThreads, priority });
        this.initFields();
        Inheritance.bindOverrides(this);
    }
    

    pub fn runTask(self: *Self, task: ?*Runnable) void {
        // Java synchronized method
        const javaMonitor = Object.monitor(self).enter();
        defer javaMonitor.exit();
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

