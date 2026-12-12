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
// package org.allbinary.time

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const TimeDelayHelper = @import("org/allbinary/time/TimeDelayHelper.zig").TimeDelayHelper;

pub const NoTimeDelayHelper = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.time.NoTimeDelayHelper";
    base: TimeDelayHelper = undefined,
    pub var SINGLETON: ?*NoTimeDelayHelper = null;

    // Static fields with runtime initializers: call staticInit once at startup
    pub fn staticInit() void {
        SINGLETON = NoTimeDelayHelper.create();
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
        Inheritance.clinit(TimeDelayHelper);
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
        Inheritance.construct(&this.base, "create1", .{ 0 });
        Inheritance.bindOverrides(this);
    }
    

    pub fn isTimeTNT(self: *Self) bool {
        _ = &self;
        return true;
    }
    

    pub fn isTimeSinceTNT(self: *Self, delay: i32) bool {
        _ = delay;
        _ = &self;
        return true;
    }
    

    pub fn isTime(self: *Self, currentTime: i64) bool {
        _ = currentTime;
        _ = &self;
        return true;
    }
    

    pub fn isTimeSince(self: *Self, delay: i32, currentTime: i64) bool {
        _ = delay;
        _ = currentTime;
        _ = &self;
        return true;
    }
};

