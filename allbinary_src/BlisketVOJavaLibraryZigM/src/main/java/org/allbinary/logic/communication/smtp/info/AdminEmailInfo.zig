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
const ContextConfigurationInterface = @import("org/allbinary/business/context/configuration/ContextConfigurationInterface.zig").ContextConfigurationInterface;
const AdminConfiguration = @import("org/allbinary/business/user/modules/admin/configuration/AdminConfiguration.zig").AdminConfiguration;
const AdminConfigurationInterface = @import("org/allbinary/business/user/modules/admin/configuration/AdminConfigurationInterface.zig").AdminConfigurationInterface;
const LogUtil = @import("org/allbinary/logic/communication/log/LogUtil.zig").LogUtil;
const EmailServerConfigurationInterface = @import("org/allbinary/logic/communication/smtp/configuration/server/EmailServerConfigurationInterface.zig").EmailServerConfigurationInterface;
const CommonStrings = @import("org/allbinary/string/CommonStrings.zig").CommonStrings;
const LogConfigTypeFactory = @import("org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory.zig").LogConfigTypeFactory;
const LogConfigTypes = @import("org/allbinary/logic/communication/log/config/type/LogConfigTypes.zig").LogConfigTypes;
const BasicEmailInfo = @import("org/allbinary/logic/communication/smtp/info/BasicEmailInfo.zig").BasicEmailInfo;
const Exception = @import("java/lang/Exception.zig").Exception;

pub const AdminEmailInfo = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.logic.communication.smtp.info.AdminEmailInfo";
    base: BasicEmailInfo = undefined,
    logUtil: ?*LogUtil = null,

    fn initFields(this: *Self) void {
        this.logUtil = Inheritance.upcast(?*LogUtil, LogUtil.getInstance());
    }
    

    pub fn create2(subject: ?*String, textBody: ?*String) *Self {
        const this = allocator.create(Self) catch unreachable;
        this.* = .{};
        Inheritance.setDynamic(this);
        this.jinit2(subject, textBody);
        return this;
    }

    pub fn jinit2(this: *Self, subject: ?*String, textBody: ?*String) void {
        _ = &this;
        Inheritance.construct(&this.base, "create2", .{ subject, textBody });
        this.initFields();
        if (Inheritance.call((jclinit_N66016: { Inheritance.clinit(LogConfigTypes); break :jclinit_N66016 Inheritance.Declaring(LogConfigTypes, "LOGGING").LOGGING; }).?, "contains", .{ Inheritance.fieldPointer(LogConfigTypeFactory.getInstance().?, "EMAILLOGGING").* })) {
            const commonStrings: ?*CommonStrings = Inheritance.upcast(?*CommonStrings, CommonStrings.getInstance());
            _ = Inheritance.call(this.logUtil.?, "putF", .{ Inheritance.fieldPointer(commonStrings.?, "START").*, this, Inheritance.fieldPointer(commonStrings.?, "CONSTRUCTOR").* });
        }
        _ = this.init();
        Inheritance.bindOverrides(this);
    }
    

    // throws Exception
    pub fn init(self: *Self) void {
        const adminConfigurationInterface: ?*AdminConfigurationInterface = Inheritance.upcast(?*AdminConfigurationInterface, Inheritance.cast(?*AdminConfigurationInterface, AdminConfiguration.create()));
        const contextConfigurationInterface: ?*ContextConfigurationInterface = Inheritance.upcast(?*ContextConfigurationInterface, adminConfigurationInterface.?.getContextConfigurationInterface());
        const emailServerConfigurationInterface: ?*EmailServerConfigurationInterface = Inheritance.upcast(?*EmailServerConfigurationInterface, contextConfigurationInterface.?.getEmailServerConfigurationInterface());
        _ = Inheritance.call(self, "setEmailServerConfigurationInterface", .{ emailServerConfigurationInterface });
    }
};

