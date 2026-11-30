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
// package org.allbinary.logic.communication.smtp.configuration.user

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const HashMap = @import("java/util/HashMap.zig").HashMap;
const LogUtil = @import("org/allbinary/logic/communication/log/LogUtil.zig").LogUtil;
const UserEmailEventsConfiguration = @import("org/allbinary/logic/communication/smtp/configuration/user/event/UserEmailEventsConfiguration.zig").UserEmailEventsConfiguration;
const UserEmailEventsConfigurationInterface = @import("org/allbinary/logic/communication/smtp/configuration/user/event/UserEmailEventsConfigurationInterface.zig").UserEmailEventsConfigurationInterface;
const CommonStrings = @import("org/allbinary/string/CommonStrings.zig").CommonStrings;
const LogConfigTypeFactory = @import("org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory.zig").LogConfigTypeFactory;
const LogConfigTypes = @import("org/allbinary/logic/communication/log/config/type/LogConfigTypes.zig").LogConfigTypes;
const UserEmailConfigurationInterface = @import("org/allbinary/logic/communication/smtp/configuration/user/UserEmailConfigurationInterface.zig").UserEmailConfigurationInterface;

pub const UserEmailConfiguration = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.logic.communication.smtp.configuration.user.UserEmailConfiguration";
    pub const java_interfaces = .{ UserEmailConfigurationInterface };
    logUtil: ?*LogUtil = null,
    commonStrings: ?*CommonStrings = null,
    userEmailEventsConfigurationInterface: ?*UserEmailEventsConfigurationInterface = null,
    // Implements UserEmailConfigurationInterface

    fn initFields(this: *Self) void {
        this.logUtil = Inheritance.upcast(?*LogUtil, LogUtil.getInstance());
        this.commonStrings = Inheritance.upcast(?*CommonStrings, CommonStrings.getInstance());
        this.userEmailEventsConfigurationInterface = null;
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
        if (Inheritance.call((jclinit_N66027: { Inheritance.clinit(LogConfigTypes); break :jclinit_N66027 Inheritance.Declaring(LogConfigTypes, "LOGGING").LOGGING; }).?, "contains", .{ Inheritance.fieldPointer(LogConfigTypeFactory.getInstance().?, "EMAILLOGGING").* })) {
            _ = Inheritance.call(this.logUtil.?, "putF", .{ Inheritance.fieldPointer(this.commonStrings.?, "CONSTRUCTOR").*, this, Inheritance.fieldPointer(this.commonStrings.?, "CONSTRUCTOR").* });
        }
        _ = Inheritance.call(this, "setUserEmailEventsConfigurationInterface", .{ UserEmailEventsConfiguration.create() });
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
        if (Inheritance.call((jclinit_N66208: { Inheritance.clinit(LogConfigTypes); break :jclinit_N66208 Inheritance.Declaring(LogConfigTypes, "LOGGING").LOGGING; }).?, "contains", .{ Inheritance.fieldPointer(LogConfigTypeFactory.getInstance().?, "EMAILLOGGING").* })) {
            _ = Inheritance.call(this.logUtil.?, "putF", .{ Inheritance.fieldPointer(this.commonStrings.?, "CONSTRUCTOR").*, this, Inheritance.fieldPointer(this.commonStrings.?, "CONSTRUCTOR").* });
        }
        _ = Inheritance.call(this, "setUserEmailEventsConfigurationInterface", .{ Inheritance.callStatic(UserEmailEventsConfiguration, "create1", .{ hashMap }) });
    }
    

    pub fn getUserEmailEventsConfigurationInterface(self: *Self) ?*UserEmailEventsConfigurationInterface {
        return Inheritance.upcast(?*UserEmailEventsConfigurationInterface, self.userEmailEventsConfigurationInterface);
    }
    

    pub fn setUserEmailEventsConfigurationInterface(self: *Self, userEmailEventsConfigurationInterface: ?*UserEmailEventsConfigurationInterface) void {
        self.userEmailEventsConfigurationInterface = userEmailEventsConfigurationInterface;
    }
};

