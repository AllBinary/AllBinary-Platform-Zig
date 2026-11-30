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
// package org.allbinary.logic.communication.smtp.info

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const LogUtil = @import("org/allbinary/logic/communication/log/LogUtil.zig").LogUtil;
const CommonStrings = @import("org/allbinary/string/CommonStrings.zig").CommonStrings;
const LogConfigTypeFactory = @import("org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory.zig").LogConfigTypeFactory;
const LogConfigTypes = @import("org/allbinary/logic/communication/log/config/type/LogConfigTypes.zig").LogConfigTypes;
const BasicEmailInfo = @import("org/allbinary/logic/communication/smtp/info/BasicEmailInfo.zig").BasicEmailInfo;
const Exception = @import("java/lang/Exception.zig").Exception;

pub const EmailInfo = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.logic.communication.smtp.info.EmailInfo";
    logUtil: ?*LogUtil = null,
    basicEmailInfo: ?*BasicEmailInfo = null,
    htmlAttachment: ?*String = null,
    contentBase: ?*String = null,

    fn initFields(this: *Self) void {
        this.logUtil = Inheritance.upcast(?*LogUtil, LogUtil.getInstance());
        this.basicEmailInfo = null;
        this.htmlAttachment = null;
        this.contentBase = null;
    }
    

    pub fn create1(basicEmailInfo: ?*BasicEmailInfo) *Self {
        const this = allocator.create(Self) catch unreachable;
        this.* = .{};
        Inheritance.setDynamic(this);
        this.jinit1(basicEmailInfo);
        return this;
    }

    pub fn jinit1(this: *Self, basicEmailInfo: ?*BasicEmailInfo) void {
        _ = &this;
        this.initFields();
        if (Inheritance.call((jclinit_N65901: { Inheritance.clinit(LogConfigTypes); break :jclinit_N65901 Inheritance.Declaring(LogConfigTypes, "LOGGING").LOGGING; }).?, "contains", .{ Inheritance.fieldPointer(LogConfigTypeFactory.getInstance().?, "EMAILLOGGING").* })) {
            const commonStrings: ?*CommonStrings = Inheritance.upcast(?*CommonStrings, CommonStrings.getInstance());
            _ = Inheritance.call(this.logUtil.?, "putF", .{ Inheritance.fieldPointer(commonStrings.?, "START").*, this, Inheritance.fieldPointer(commonStrings.?, "CONSTRUCTOR").* });
        }
        _ = Inheritance.call(this, "init", .{ basicEmailInfo, null, null });
    }
    

    pub fn create3(basicEmailInfo: ?*BasicEmailInfo, htmlAttachment: ?*String, contentBase: ?*String) *Self {
        const this = allocator.create(Self) catch unreachable;
        this.* = .{};
        Inheritance.setDynamic(this);
        this.jinit3(basicEmailInfo, htmlAttachment, contentBase);
        return this;
    }

    pub fn jinit3(this: *Self, basicEmailInfo: ?*BasicEmailInfo, htmlAttachment: ?*String, contentBase: ?*String) void {
        _ = &this;
        _ = htmlAttachment;
        _ = contentBase;
        this.initFields();
        if (Inheritance.call((jclinit_N66159: { Inheritance.clinit(LogConfigTypes); break :jclinit_N66159 Inheritance.Declaring(LogConfigTypes, "LOGGING").LOGGING; }).?, "contains", .{ Inheritance.fieldPointer(LogConfigTypeFactory.getInstance().?, "EMAILLOGGING").* })) {
            const commonStrings: ?*CommonStrings = Inheritance.upcast(?*CommonStrings, CommonStrings.getInstance());
            _ = Inheritance.call(this.logUtil.?, "putF", .{ Inheritance.fieldPointer(commonStrings.?, "START").*, this, Inheritance.fieldPointer(commonStrings.?, "CONSTRUCTOR").* });
        }
        _ = Inheritance.call(this, "init", .{ basicEmailInfo, null, null });
    }
    

    pub fn init(self: *Self, basicEmailInfo: ?*BasicEmailInfo, htmlAttachment: ?*String, contentBase: ?*String) void {
        self.basicEmailInfo = basicEmailInfo;
        self.htmlAttachment = htmlAttachment;
        self.contentBase = contentBase;
    }
    

    pub fn getBasicEmailInfo(self: *Self) ?*BasicEmailInfo {
        return Inheritance.upcast(?*BasicEmailInfo, self.basicEmailInfo);
    }
    

    pub fn getHtmlAttachment(self: *Self) ?*String {
        return Inheritance.upcast(?*String, self.htmlAttachment);
    }
    

    pub fn getContentBase(self: *Self) ?*String {
        return Inheritance.upcast(?*String, self.contentBase);
    }
    

    pub fn toString(self: *Self) ?*String {
        return Inheritance.upcast(?*String, String.plus(String.literal("Email Info: \n "), Object.toString(Object.of(self.getBasicEmailInfo()))));
    }
};

