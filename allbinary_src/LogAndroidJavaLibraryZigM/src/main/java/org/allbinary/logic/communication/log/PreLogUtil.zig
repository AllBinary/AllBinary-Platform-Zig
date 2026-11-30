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
const LogFormatUtil = @import("org/allbinary/logic/communication/log/LogFormatUtil.zig").LogFormatUtil;

//ActualPlatform
pub const PreLogUtil = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.logic.communication.log.PreLogUtil";
    const LABEL: ?*String = String.literal("org.allbinary");
    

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
    

    pub fn put(specialMessage: ?*String, anyType: ?Object, functionName: ?*String) void {
        _ = Inheritance.callStatic(PreLogUtil, "putOE", .{ specialMessage, anyType, functionName, Inheritance.fieldPointer(NullUtil.getInstance().?, "NULL_OBJECT").* });
    }
    

    pub fn putOE(specialMessage: ?*String, anyType: ?Object, functionName: ?*String, exception: ?Object) void {
        var className: ?*String = Inheritance.upcast(?*String, PreLogUtil.LABEL);
        const actualClassName: ?*String = Inheritance.upcast(?*String, String.fromBytes(@as(*const Object.Class, @ptrCast(@alignCast(@as(?*anyopaque, @ptrCast(@constCast(Object.of(anyType).?.class))).?))).name));
        if (!Object.isNull(actualClassName)) {
            className = actualClassName;
        }
        const message: ?*String = Inheritance.upcast(?*String, Inheritance.call(LogFormatUtil.getInstance().?, "get", .{ className, functionName, specialMessage, exception }));
        _ = Inheritance.call(Inheritance.fieldPointer((jclinit_N66159: { Inheritance.clinit(android); break :jclinit_N66159 android.util; }).?, "Log").*.?, "i", .{ PreLogUtil.LABEL, message });
    }
    

    pub fn putS(specialMessage: ?*String, className: ?*String, functionName: ?*String) void {
        _ = Inheritance.callStatic(PreLogUtil, "putSE", .{ specialMessage, className, functionName, Inheritance.fieldPointer(NullUtil.getInstance().?, "NULL_OBJECT").* });
    }
    

    pub fn putSE(specialMessage: ?*String, className: ?*String, functionName: ?*String, exception: ?Object) void {
        const message: ?*String = Inheritance.upcast(?*String, Inheritance.call(LogFormatUtil.getInstance().?, "get", .{ className, functionName, specialMessage, exception }));
        _ = Inheritance.call(Inheritance.fieldPointer((jclinit_N66630: { Inheritance.clinit(android); break :jclinit_N66630 android.util; }).?, "Log").*.?, "i", .{ className, message });
    }
};

