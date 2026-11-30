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
// package org.allbinary.logic.communication.log

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const Log = @import("org/allbinary/logic/communication/log/Log.zig").Log;
const RuntimeException = @import("java/lang/RuntimeException.zig").RuntimeException;

pub const LogUtil = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.logic.communication.log.LogUtil";
    var instance: ?*LogUtil = null;

    // Static fields with runtime initializers: call staticInit once at startup
    pub fn staticInit() void {
        instance = LogUtil.create();
    }

    var jclinit_done: bool = false;
    pub fn jclinit() void {
        if (jclinit_done) return;
        jclinit_done = true;
        staticInit();
    }
    

    pub fn getInstance() ?*LogUtil {
        Self.jclinit();
        return Inheritance.upcast(?*LogUtil, Inheritance.upcast(?*LogUtil, LogUtil.instance));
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
    

    pub fn putL(self: *Self, log: ?*Log) void {
        _ = &self;
        const specialMessage: ?*String = Inheritance.upcast(?*String, log.?.getSpecialMessage()); _ = specialMessage;
        const anyType: ?Object = Inheritance.upcast(?Object, log.?.getObject()); _ = anyType;
        const functionName: ?*String = Inheritance.upcast(?*String, log.?.getFunctionName()); _ = functionName;
        const exception: ?Object = Inheritance.upcast(?Object, log.?.getThrowable()); _ = exception;
        std.debug.panic("{any}", .{error.RuntimeException});
    }
    

    pub fn putF(self: *Self, specialMessage: ?*String, anyType: ?Object, functionName: ?*String) void {
        _ = specialMessage;
        _ = anyType;
        _ = functionName;
        _ = &self;
        std.debug.panic("{any}", .{error.RuntimeException});
    }
    

    pub fn putFS(self: *Self, specialMessage: ?*String, className: ?*String, functionName: ?*String) void {
        _ = specialMessage;
        _ = className;
        _ = functionName;
        _ = &self;
        std.debug.panic("{any}", .{error.RuntimeException});
    }
    

    pub fn put(self: *Self, specialMessage: ?*String, anyType: ?Object, functionName: ?*String, exception: ?Object) void {
        _ = specialMessage;
        _ = anyType;
        _ = functionName;
        _ = exception;
        _ = &self;
        std.debug.panic("{any}", .{error.RuntimeException});
    }
};

