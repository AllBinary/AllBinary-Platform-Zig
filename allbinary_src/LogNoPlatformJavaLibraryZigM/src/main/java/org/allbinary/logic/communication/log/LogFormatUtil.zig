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
const NullUtil = @import("org/allbinary/logic/NullUtil.zig").NullUtil;
const ExceptionUtil = @import("org/allbinary/logic/java/exception/ExceptionUtil.zig").ExceptionUtil;
const StringMaker = @import("org/allbinary/logic/string/StringMaker.zig").StringMaker;
const StringUtil = @import("org/allbinary/logic/string/StringUtil.zig").StringUtil;
const CommonLabels = @import("org/allbinary/string/CommonLabels.zig").CommonLabels;
const CommonSeps = @import("org/allbinary/string/CommonSeps.zig").CommonSeps;
const TimeStampUtil = @import("org/allbinary/time/TimeStampUtil.zig").TimeStampUtil;
const RuntimeException = @import("java/lang/RuntimeException.zig").RuntimeException;

//NoPlatform
pub const LogFormatUtil = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.logic.communication.log.LogFormatUtil";
    pub const java_virtual = true;
    jdynamic: ?Object = null,
    var instance: ?*LogFormatUtil = null;

    // Static fields with runtime initializers: call staticInit once at startup
    pub fn staticInit() void {
        instance = LogFormatUtil.create();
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
        staticInit();
    }
    

    pub fn getInstance() ?*LogFormatUtil {
        Self.jclinit();
        return Inheritance.upcast(?*LogFormatUtil, Inheritance.upcast(?*LogFormatUtil, LogFormatUtil.instance));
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
    

    pub fn get(self: *Self, className: ?*String, functionName: ?*String, specialMessage: ?*String, exception: ?Object) ?*String {
        _ = className;
        _ = functionName;
        _ = specialMessage;
        _ = exception;
        _ = &self;
        std.debug.panic("{any}", .{error.RuntimeException});
    }
    

    pub fn getS(self: *Self, className: ?*String, functionName: ?*String, specialMessage: ?*String) ?*String {
        _ = className;
        _ = functionName;
        _ = specialMessage;
        _ = &self;
        std.debug.panic("{any}", .{error.RuntimeException});
    }
    

    pub fn getO(self: *Self, exception: ?Object) ?*String {
        _ = exception;
        _ = &self;
        std.debug.panic("{any}", .{error.RuntimeException});
    }
};

