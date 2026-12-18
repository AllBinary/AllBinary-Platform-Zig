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
const StringUtil = @import("org/allbinary/logic/string/StringUtil.zig").StringUtil;
const Log = @import("org/allbinary/logic/communication/log/Log.zig").Log;

//ActualPlatform
pub const LogFactory = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.logic.communication.log.LogFactory";
    pub const java_virtual = true;
    jdynamic: ?Object = null,
    pub var LOG: ?*Log = null;

    // Static fields with runtime initializers: call staticInit once at startup
    pub fn staticInit() void {
        LOG = Inheritance.callStatic(Log, "create4", .{ Inheritance.fieldPointer(StringUtil.getInstance().?, "EMPTY_STRING").*, Inheritance.fieldPointer(NullUtil.getInstance().?, "NULL_OBJECT").*, Inheritance.fieldPointer(StringUtil.getInstance().?, "EMPTY_STRING").*, Inheritance.fieldPointer(NullUtil.getInstance().?, "NULL_OBJECT").* });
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
    

    pub fn getInstanceD() ?*Log {
        Self.jclinit();
        const stringUtil: ?*StringUtil = Inheritance.upcast(?*StringUtil, StringUtil.getInstance());
        const nullUtil: ?*NullUtil = Inheritance.upcast(?*NullUtil, NullUtil.getInstance());
        return Inheritance.callStatic(Log, "create4", .{ Inheritance.fieldPointer(stringUtil.?, "EMPTY_STRING").*, Inheritance.fieldPointer(nullUtil.?, "NULL_OBJECT").*, Inheritance.fieldPointer(stringUtil.?, "EMPTY_STRING").*, Inheritance.fieldPointer(nullUtil.?, "NULL_OBJECT").* });
    }
    

    pub fn getInstance(specialMessage: ?*String, anyType: ?Object, functionName: ?*String, exception: ?Object) ?*Log {
        Self.jclinit();
        return Inheritance.callStatic(Log, "create4", .{ specialMessage, anyType, functionName, exception });
    }
    

    pub fn getInstanceF(specialMessage: ?*String, anyType: ?Object, functionName: ?*String) ?*Log {
        _ = specialMessage;
        _ = anyType;
        _ = functionName;
        Self.jclinit();
        return Inheritance.upcast(?*Log, Inheritance.upcast(?*Log, LogFactory.LOG));
    }
};

