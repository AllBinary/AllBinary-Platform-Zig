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
const DateTimeFormat = @import("com/google/gwt/i18n/client/DateTimeFormat.zig").DateTimeFormat;
const Date = @import("java/util/Date.zig").Date;

//ActualPlatform
pub const TimeStampUtil = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.time.TimeStampUtil";
    var instance: ?*TimeStampUtil = null;

    // Static fields with runtime initializers: call staticInit once at startup
    pub fn staticInit() void {
        instance = TimeStampUtil.create();
    }

    var jclinit_done: bool = false;
    pub fn jclinit() void {
        if (jclinit_done) return;
        jclinit_done = true;
        staticInit();
    }
    

    pub fn getInstance() ?*TimeStampUtil {
        Self.jclinit();
        return Inheritance.upcast(?*TimeStampUtil, Inheritance.upcast(?*TimeStampUtil, TimeStampUtil.instance));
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
    

    pub fn getAsString(self: *Self) ?*String {
        _ = &self;
        const simpleDataFormat: ?*DateTimeFormat = Inheritance.upcast(?*DateTimeFormat, Inheritance.callStatic(DateTimeFormat, "getFormat", .{ String.literal("yyyy-MM-dd HH:mm:ss.SSS") }));
        const date: ?*Date = Date.create();
        return Inheritance.upcast(?*String, Inheritance.call(simpleDataFormat.?, "format", .{ date }));
    }
};

