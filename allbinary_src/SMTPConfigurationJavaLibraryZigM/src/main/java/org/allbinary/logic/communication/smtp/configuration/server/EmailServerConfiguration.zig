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
// package org.allbinary.logic.communication.smtp.configuration.server

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const HashMap = @import("java/util/HashMap.zig").HashMap;
const LogUtil = @import("org/allbinary/logic/communication/log/LogUtil.zig").LogUtil;
const StringUtil = @import("org/allbinary/logic/string/StringUtil.zig").StringUtil;
const CommonStrings = @import("org/allbinary/string/CommonStrings.zig").CommonStrings;
const LogConfigTypeFactory = @import("org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory.zig").LogConfigTypeFactory;
const LogConfigTypes = @import("org/allbinary/logic/communication/log/config/type/LogConfigTypes.zig").LogConfigTypes;
const EmailServerConfigurationData = @import("org/allbinary/logic/communication/smtp/configuration/server/EmailServerConfigurationData.zig").EmailServerConfigurationData;
const EmailServerConfigurationInterface = @import("org/allbinary/logic/communication/smtp/configuration/server/EmailServerConfigurationInterface.zig").EmailServerConfigurationInterface;

pub const EmailServerConfiguration = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.logic.communication.smtp.configuration.server.EmailServerConfiguration";
    pub const java_interfaces = .{ EmailServerConfigurationInterface };
    logUtil: ?*LogUtil = null,
    accountName: ?*String = null,
    password: ?*String = null,
    smtpServer: ?*String = null,
    // Implements EmailServerConfigurationInterface

    fn initFields(this: *Self) void {
        this.logUtil = Inheritance.upcast(?*LogUtil, LogUtil.getInstance());
        this.accountName = null;
        this.password = null;
        this.smtpServer = null;
    }
    

    pub fn create() *Self {
        const this = allocator.create(Self) catch unreachable;
        this.* = .{};
        Inheritance.setDynamic(this);
        this.jinit();
        return this;
    }

    pub fn jinit(this: *Self) void {
        _ = &this;
        this.initFields();
        if (Inheritance.call((jclinit_N65967: { Inheritance.clinit(LogConfigTypes); break :jclinit_N65967 Inheritance.Declaring(LogConfigTypes, "LOGGING").LOGGING; }).?, "contains", .{ Inheritance.fieldPointer(LogConfigTypeFactory.getInstance().?, "EMAILLOGGING").* })) {
            const commonStrings: ?*CommonStrings = Inheritance.upcast(?*CommonStrings, CommonStrings.getInstance());
            _ = Inheritance.call(this.logUtil.?, "putF", .{ Inheritance.fieldPointer(commonStrings.?, "START").*, this, Inheritance.fieldPointer(commonStrings.?, "CONSTRUCTOR").* });
        }
        _ = Inheritance.call(this, "setSmtpServer", .{ Inheritance.fieldPointer(StringUtil.getInstance().?, "EMPTY_STRING").* });
    }
    

    pub fn create1(hashMap: ?*HashMap) *Self {
        const this = allocator.create(Self) catch unreachable;
        this.* = .{};
        Inheritance.setDynamic(this);
        this.jinit1(hashMap);
        return this;
    }

    pub fn jinit1(this: *Self, hashMap: ?*HashMap) void {
        _ = &this;
        this.initFields();
        if (Inheritance.call((jclinit_N66204: { Inheritance.clinit(LogConfigTypes); break :jclinit_N66204 Inheritance.Declaring(LogConfigTypes, "LOGGING").LOGGING; }).?, "contains", .{ Inheritance.fieldPointer(LogConfigTypeFactory.getInstance().?, "EMAILLOGGING").* })) {
            const commonStrings: ?*CommonStrings = Inheritance.upcast(?*CommonStrings, CommonStrings.getInstance());
            _ = Inheritance.call(this.logUtil.?, "putF", .{ Inheritance.fieldPointer(commonStrings.?, "START").*, this, String.literal("EmailServerConfiguration(HashMap)") });
        }
        _ = Inheritance.call(this, "setAccountName", .{ Inheritance.cast(?*String, Inheritance.call(hashMap.?, "get", .{ (jclinit_N66390: { Inheritance.clinit(EmailServerConfigurationData); break :jclinit_N66390 Inheritance.Declaring(EmailServerConfigurationData, "ACCOUNT").ACCOUNT; }) })) });
        _ = Inheritance.call(this, "setPassword", .{ Inheritance.cast(?*String, Inheritance.call(hashMap.?, "get", .{ (jclinit_N66455: { Inheritance.clinit(EmailServerConfigurationData); break :jclinit_N66455 Inheritance.Declaring(EmailServerConfigurationData, "PASSWORD").PASSWORD; }) })) });
        _ = Inheritance.call(this, "setSmtpServer", .{ Inheritance.cast(?*String, Inheritance.call(hashMap.?, "get", .{ (jclinit_N66520: { Inheritance.clinit(EmailServerConfigurationData); break :jclinit_N66520 Inheritance.Declaring(EmailServerConfigurationData, "SERVER").SERVER; }) })) });
        _ = this.log();
    }
    

    pub fn create3(account: ?*String, password: ?*String, server: ?*String) *Self {
        const this = allocator.create(Self) catch unreachable;
        this.* = .{};
        Inheritance.setDynamic(this);
        this.jinit3(account, password, server);
        return this;
    }

    pub fn jinit3(this: *Self, account: ?*String, password: ?*String, server: ?*String) void {
        _ = &this;
        this.initFields();
        if (Inheritance.call((jclinit_N66617: { Inheritance.clinit(LogConfigTypes); break :jclinit_N66617 Inheritance.Declaring(LogConfigTypes, "LOGGING").LOGGING; }).?, "contains", .{ Inheritance.fieldPointer(LogConfigTypeFactory.getInstance().?, "EMAILLOGGING").* })) {
            const commonStrings: ?*CommonStrings = Inheritance.upcast(?*CommonStrings, CommonStrings.getInstance());
            _ = Inheritance.call(this.logUtil.?, "putF", .{ Inheritance.fieldPointer(commonStrings.?, "START").*, this, String.literal("EmailServerConfiguration(HashMap)") });
        }
        _ = Inheritance.call(this, "setAccountName", .{ account });
        _ = Inheritance.call(this, "setPassword", .{ password });
        _ = Inheritance.call(this, "setSmtpServer", .{ server });
        _ = this.log();
    }
    

    pub fn setSmtpServer(self: *Self, value: ?*String) void {
        self.smtpServer = value;
    }
    

    pub fn getSmtpServer(self: *Self) ?*String {
        return Inheritance.upcast(?*String, self.smtpServer);
    }
    

    pub fn getAccountName(self: *Self) ?*String {
        return Inheritance.upcast(?*String, self.accountName);
    }
    

    pub fn setAccountName(self: *Self, accountName: ?*String) void {
        self.accountName = accountName;
    }
    

    pub fn getPassword(self: *Self) ?*String {
        return Inheritance.upcast(?*String, self.password);
    }
    

    pub fn setPassword(self: *Self, password: ?*String) void {
        self.password = password;
    }
    

    pub fn log(self: *Self) void {
        if (Inheritance.call((jclinit_N67301: { Inheritance.clinit(LogConfigTypes); break :jclinit_N67301 Inheritance.Declaring(LogConfigTypes, "LOGGING").LOGGING; }).?, "contains", .{ Inheritance.fieldPointer(LogConfigTypeFactory.getInstance().?, "EMAILLOGGING").* })) {
            _ = Inheritance.call(self.logUtil.?, "putF", .{ Object.toString(Object.of(self)), self, String.literal("EmailServerConfiguration") });
        }
    }
    

    pub fn toString(self: *Self) ?*String {
        return Inheritance.upcast(?*String, String.plus(String.plus(String.plus(String.plus(String.plus(String.plus(String.literal("Email Server Configuration:\n"), String.literal("Smtp Server: \n")), self.getSmtpServer()), String.literal("\nAccount Name: ")), self.getAccountName()), String.literal("\nPassword: ")), self.getPassword()));
    }
};

