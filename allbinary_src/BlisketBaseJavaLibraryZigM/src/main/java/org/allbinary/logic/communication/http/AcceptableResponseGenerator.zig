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
// package org.allbinary.logic.communication.http

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
// const HttpServletRequest = @import("javax/servlet/http/HttpServletRequest.zig").HttpServletRequest;
const LogUtil = @import("org/allbinary/logic/communication/log/LogUtil.zig").LogUtil;
const CommonStrings = @import("org/allbinary/string/CommonStrings.zig").CommonStrings;
const LogConfigTypeFactory = @import("org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory.zig").LogConfigTypeFactory;
const LogConfigTypes = @import("org/allbinary/logic/communication/log/config/type/LogConfigTypes.zig").LogConfigTypes;
const AcceptableResponseUtil = @import("org/allbinary/logic/communication/http/AcceptableResponseUtil.zig").AcceptableResponseUtil;
const Exception = @import("java/lang/Exception.zig").Exception;

pub const AcceptableResponseGenerator = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.logic.communication.http.AcceptableResponseGenerator";
    logUtil: ?*LogUtil = null,
    var instance: ?*AcceptableResponseGenerator = null;

    // Static fields with runtime initializers: call staticInit once at startup
    pub fn staticInit() void {
        instance = AcceptableResponseGenerator.create();
    }

    var jclinit_done: bool = false;
    pub fn jclinit() void {
        if (jclinit_done) return;
        jclinit_done = true;
        staticInit();
    }

    fn initFields(this: *Self) void {
        this.logUtil = Inheritance.upcast(?*LogUtil, LogUtil.getInstance());
    }
    

    pub fn getInstance() ?*AcceptableResponseGenerator {
        Self.jclinit();
        return Inheritance.upcast(?*AcceptableResponseGenerator, Inheritance.upcast(?*AcceptableResponseGenerator, AcceptableResponseGenerator.instance));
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
    

    // throws Exception
    pub fn get(self: *Self, httpServletRequest: ?*HttpServletRequest) ?*String {
        const commonStrings: ?*CommonStrings = Inheritance.upcast(?*CommonStrings, CommonStrings.getInstance());
        { // try
            const acceptableResponseUtil: ?*AcceptableResponseUtil = Inheritance.upcast(?*AcceptableResponseUtil, AcceptableResponseUtil.getInstance());
            const acceptable: ?*String = Inheritance.upcast(?*String, Inheritance.call(httpServletRequest.?, "getHeader", .{ String.literal("accept") }));
            var result: ?*String = Inheritance.upcast(?*String, Inheritance.call(acceptableResponseUtil.?, "getTagName", .{ 0 }));
            if (Inheritance.call((jclinit_N66154: { Inheritance.clinit(LogConfigTypes); break :jclinit_N66154 Inheritance.Declaring(LogConfigTypes, "LOGGING").LOGGING; }).?, "contains", .{ Inheritance.fieldPointer(LogConfigTypeFactory.getInstance().?, "HTTP").* })) {
                _ = Inheritance.call(self.logUtil.?, "putF", .{ String.plus(String.literal("Request Type: "), acceptable), self, Inheritance.fieldPointer(commonStrings.?, "GET").* });
            }
            if (!Object.isNull(acceptable)) {
                const size: i32 = acceptableResponseUtil.?.size();
                {
                    var index: i32 = 0;
                    while (index < size) : (index += 1) {
                    if (Inheritance.call(acceptable.?, "compareTo", .{ Inheritance.call(acceptableResponseUtil.?, "get", .{ index }) }) == 0) {
                        result = Inheritance.upcast(@TypeOf(result), Inheritance.call(acceptableResponseUtil.?, "getTagName", .{ index }));
                    }
                    }
                }
            }
            if (Inheritance.call((jclinit_N66532: { Inheritance.clinit(LogConfigTypes); break :jclinit_N66532 Inheritance.Declaring(LogConfigTypes, "LOGGING").LOGGING; }).?, "contains", .{ Inheritance.fieldPointer(LogConfigTypeFactory.getInstance().?, "HTTP").* })) {
                _ = Inheritance.call(self.logUtil.?, "putF", .{ String.plus(String.literal("Response Type: "), result), self, Inheritance.fieldPointer(commonStrings.?, "GET").* });
            }
            return Inheritance.upcast(?*String, result);
        }
        // catch (Exception e):
//             if (Inheritance.call((jclinit_N66680: { Inheritance.clinit(LogConfigTypes); break :jclinit_N66680 Inheritance.Declaring(LogConfigTypes, "LOGGING").LOGGING; }).?, "contains", .{ Inheritance.fieldPointer(LogConfigTypeFactory.getInstance().?, "HTTPERROR").* })) {
//                 _ = Inheritance.call(self.logUtil.?, "put", .{ Inheritance.fieldPointer(commonStrings.?, "EXCEPTION").*, self, Inheritance.fieldPointer(commonStrings.?, "GET").*, e });
//             }
//             std.debug.panic("{any}", .{e});
    }
};

