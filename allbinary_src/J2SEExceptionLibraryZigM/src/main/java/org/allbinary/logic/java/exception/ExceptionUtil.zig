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
// package org.allbinary.logic.java.exception

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const ByteArrayOutputStream = @import("java/io/ByteArrayOutputStream.zig").ByteArrayOutputStream;
const PrintStream = @import("java/io/PrintStream.zig").PrintStream;
const Throwable = @import("java/lang/Throwable.zig").Throwable;
const Exception = @import("java/lang/Exception.zig").Exception;

//ActualPlatform
pub const ExceptionUtil = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.logic.java.exception.ExceptionUtil";
    pub const java_virtual = true;
    jdynamic: ?Object = null,
    NONE: ?*String = null,
    var instance: ?*ExceptionUtil = null;
    pub var PRETEND_EXCEPTION: ?anyerror = null;

    // Static fields with runtime initializers: call staticInit once at startup
    pub fn staticInit() void {
        instance = ExceptionUtil.create();
        PRETEND_EXCEPTION = exception: { _ = .{ String.literal("Not Really An Exception") }; break :exception error.Exception; };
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

    fn initFields(this: *Self) void {
        this.NONE = String.literal("No Stack Trace");
    }
    

    pub fn getInstance() ?*ExceptionUtil {
        Self.jclinit();
        return Inheritance.upcast(?*ExceptionUtil, Inheritance.upcast(?*ExceptionUtil, ExceptionUtil.instance));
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
    

    pub fn getStackTrace(self: *Self, e: ?anyerror) ?*String {
        if (!Object.isNull(e)) {
            const byteArrayOutputStream: ?*ByteArrayOutputStream = ByteArrayOutputStream.create();
            const printStream: ?*PrintStream = Inheritance.callStatic(PrintStream, "create1", .{ byteArrayOutputStream });
            _ = printStream.?.println(e);
            const output: ?*String = Inheritance.upcast(?*String, Object.toString(Object.of(byteArrayOutputStream)));
            return Inheritance.callStatic(String, "create1", .{ output });
        }
        return Inheritance.upcast(?*String, self.NONE);
    }
};

