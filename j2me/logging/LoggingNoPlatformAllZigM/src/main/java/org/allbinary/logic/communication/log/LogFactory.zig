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

//NoPlatform
pub const LogFactory = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.logic.communication.log.LogFactory";

    pub fn create() *Self {
        const this = allocator.create(Self) catch unreachable;
        this.* = .{};
        Inheritance.setDynamic(this);
        this.jinit();
        return this;
    }

    pub fn jinit(this: *Self) void {
        _ = &this;
    }
    

    pub fn getInstanceNoF(specialMessage: ?*String, anyType: ?Object, exception: ?Object) ?*Log {
        _ = specialMessage;
        _ = anyType;
        _ = exception;
        std.debug.panic("{any}", .{error.RuntimeException});
    }
    

    pub fn getInstance(specialMessage: ?*String, anyType: ?Object, functionName: ?*String, exception: ?Object) ?*Log {
        _ = specialMessage;
        _ = anyType;
        _ = functionName;
        _ = exception;
        std.debug.panic("{any}", .{error.RuntimeException});
    }
    

    pub fn getInstanceF(specialMessage: ?*String, anyType: ?Object, functionName: ?*String) ?*Log {
        _ = specialMessage;
        _ = anyType;
        _ = functionName;
        std.debug.panic("{any}", .{error.RuntimeException});
    }
};

