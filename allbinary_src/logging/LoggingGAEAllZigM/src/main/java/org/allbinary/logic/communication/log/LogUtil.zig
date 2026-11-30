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
// const Level = @import("java/util/logging/Level.zig").Level;
// const Logger = @import("java/util/logging/Logger.zig").Logger;
const NullUtil = @import("org/allbinary/logic/NullUtil.zig").NullUtil;
const CommonStrings = @import("org/allbinary/string/CommonStrings.zig").CommonStrings;
const Log = @import("org/allbinary/logic/communication/log/Log.zig").Log;
const LogFormatUtil = @import("org/allbinary/logic/communication/log/LogFormatUtil.zig").LogFormatUtil;
const Exception = @import("java/lang/Exception.zig").Exception;
const Class = @import("java/lang/Class.zig").Class;

//ActualPlatform
pub const LogUtil = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.logic.communication.log.LogUtil";
    logger: ?*Logger = null,
    logFormatUtil: ?*LogFormatUtil = null,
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

    fn initFields(this: *Self) void {
        this.logger = Inheritance.upcast(?*Logger, Inheritance.callStatic(Logger, "getLogger", .{ @import("java/lang/Class.zig").Class.getName(@as(?*anyopaque, @ptrCast(@constCast(Object.classOf(LogUtil))))) }));
        this.logFormatUtil = Inheritance.upcast(?*LogFormatUtil, LogFormatUtil.getInstance());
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
        this.initFields();
    }
    

    pub fn putL(self: *Self, log: ?*Log) void {
        const specialMessage: ?*String = Inheritance.upcast(?*String, log.?.getSpecialMessage());
        const anyType: ?Object = Inheritance.upcast(?Object, log.?.getObject());
        const functionName: ?*String = Inheritance.upcast(?*String, log.?.getFunctionName());
        const exception: ?Object = Inheritance.upcast(?Object, log.?.getThrowable());
        _ = Inheritance.call(self, "put", .{ specialMessage, anyType, functionName, exception });
    }
    

    pub fn putF(self: *Self, specialMessage: ?*String, anyType: ?Object, functionName: ?*String) void {
        _ = Inheritance.call(self, "put", .{ specialMessage, anyType, functionName, Inheritance.fieldPointer(NullUtil.getInstance().?, "NULL_OBJECT").* });
    }
    

    pub fn putFS(self: *Self, specialMessage: ?*String, className: ?*String, functionName: ?*String) void {
        _ = Inheritance.call(self, "putS", .{ specialMessage, className, functionName, Inheritance.fieldPointer(NullUtil.getInstance().?, "NULL_OBJECT").* });
    }
    

    pub fn put(self: *Self, specialMessage: ?*String, anyType: ?Object, functionName: ?*String, exception: ?Object) void {
        { // try
            var className: ?*String = Inheritance.upcast(?*String, Inheritance.fieldPointer(CommonStrings.getInstance().?, "EMPTY").*);
            const clazz: ?*anyopaque = Inheritance.upcast(?*anyopaque, @as(?*anyopaque, @ptrCast(@constCast(Object.of(anyType).?.class))));
            if (!Object.isNull(String.fromBytes(@as(*const Object.Class, @ptrCast(@alignCast(clazz.?))).name))) {
                className = Inheritance.upcast(@TypeOf(className), String.fromBytes(@as(*const Object.Class, @ptrCast(@alignCast(clazz.?))).name));
            }
            const message: ?*String = Inheritance.upcast(?*String, Inheritance.call(self.logFormatUtil.?, "getS", .{ className, functionName, specialMessage }));
            if (!Object.isNull(exception)) {
                _ = Inheritance.call(self.logger.?, "log", .{ (jclinit_N66968: { Inheritance.clinit(Level); break :jclinit_N66968 Inheritance.Declaring(Level, "SEVERE").SEVERE; }), message, exception });
            } else {
                _ = Inheritance.call(self.logger.?, "log", .{ (jclinit_N66907: { Inheritance.clinit(Level); break :jclinit_N66907 Inheritance.Declaring(Level, "INFO").INFO; }), message });
            }
        }
        // catch (Exception e):
    }
    

    pub fn putS(self: *Self, specialMessage: ?*String, className: ?*String, functionName: ?*String, exception: ?Object) void {
        { // try
            const message: ?*String = Inheritance.upcast(?*String, Inheritance.call(self.logFormatUtil.?, "getS", .{ className, functionName, specialMessage }));
            if (!Object.isNull(exception)) {
                _ = Inheritance.call(self.logger.?, "log", .{ (jclinit_N67368: { Inheritance.clinit(Level); break :jclinit_N67368 Inheritance.Declaring(Level, "SEVERE").SEVERE; }), message, exception });
            } else {
                _ = Inheritance.call(self.logger.?, "log", .{ (jclinit_N67307: { Inheritance.clinit(Level); break :jclinit_N67307 Inheritance.Declaring(Level, "INFO").INFO; }), message });
            }
        }
        // catch (Exception e):
    }
};

