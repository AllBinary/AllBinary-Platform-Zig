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
// package org.allbinary.logic.communication.smtp.event.handler.factory

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const HashMap = @import("java/util/HashMap.zig").HashMap;
const BasicArrayList = @import("org/allbinary/util/BasicArrayList.zig").BasicArrayList;
const BasicArrayListD = @import("org/allbinary/util/BasicArrayListD.zig").BasicArrayListD;
const StoreFrontInterface = @import("org/allbinary/business/context/modules/storefront/StoreFrontInterface.zig").StoreFrontInterface;
const UserEntityFactory = @import("org/allbinary/data/tables/user/UserEntityFactory.zig").UserEntityFactory;
const StdUtil = @import("org/allbinary/logic/StdUtil.zig").StdUtil;
const LogUtil = @import("org/allbinary/logic/communication/log/LogUtil.zig").LogUtil;
const UserEmailEventNameData = @import("org/allbinary/logic/communication/smtp/event/UserEmailEventNameData.zig").UserEmailEventNameData;
const EmailEventHandlerUtil = @import("org/allbinary/logic/communication/smtp/event/handler/EmailEventHandlerUtil.zig").EmailEventHandlerUtil;
const UserEmailEventHandler = @import("org/allbinary/logic/communication/smtp/event/handler/UserEmailEventHandler.zig").UserEmailEventHandler;
const AbeClientInformationInterface = @import("org/allbinary/logic/system/security/licensing/AbeClientInformationInterface.zig").AbeClientInformationInterface;
const CommonStrings = @import("org/allbinary/string/CommonStrings.zig").CommonStrings;
const LogConfigTypeFactory = @import("org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory.zig").LogConfigTypeFactory;
const LogConfigTypes = @import("org/allbinary/logic/communication/log/config/type/LogConfigTypes.zig").LogConfigTypes;
const Exception = @import("java/lang/Exception.zig").Exception;

pub const StoreAdminUserEmailEventHandlerSingletons = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.logic.communication.smtp.event.handler.factory.StoreAdminUserEmailEventHandlerSingletons";
    logUtil: ?*LogUtil = null,
    commonStrings: ?*CommonStrings = null,
    userEmailEventHandlerHashMap: ?*HashMap = null,
    var instance: ?*StoreAdminUserEmailEventHandlerSingletons = null;

    // Static fields with runtime initializers: call staticInit once at startup
    pub fn staticInit() void {
        instance = StoreAdminUserEmailEventHandlerSingletons.create();
    }

    var jclinit_done: bool = false;
    pub fn jclinit() void {
        if (jclinit_done) return;
        jclinit_done = true;
        staticInit();
    }

    fn initFields(this: *Self) void {
        this.logUtil = Inheritance.upcast(?*LogUtil, LogUtil.getInstance());
        this.commonStrings = Inheritance.upcast(?*CommonStrings, CommonStrings.getInstance());
        this.userEmailEventHandlerHashMap = Inheritance.upcast(?*HashMap, Inheritance.receiverOf(StdUtil.getInstance().?, "createHashMap").createHashMap());
    }
    

    pub fn getInstance() ?*StoreAdminUserEmailEventHandlerSingletons {
        Self.jclinit();
        return Inheritance.upcast(?*StoreAdminUserEmailEventHandlerSingletons, Inheritance.upcast(?*StoreAdminUserEmailEventHandlerSingletons, StoreAdminUserEmailEventHandlerSingletons.instance));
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
        if (Inheritance.call((jclinit_N66373: { Inheritance.clinit(LogConfigTypes); break :jclinit_N66373 Inheritance.Declaring(LogConfigTypes, "LOGGING").LOGGING; }).?, "contains", .{ Inheritance.fieldPointer(LogConfigTypeFactory.getInstance().?, "EMAILLOGGING").* })) {
            _ = Inheritance.call(this.logUtil.?, "putF", .{ Inheritance.fieldPointer(this.commonStrings.?, "START").*, this, Inheritance.fieldPointer(this.commonStrings.?, "CONSTRUCTOR").* });
        }
    }
    

    // throws Exception
    pub fn getInstance3(self: *Self, userEmailEventNameData: ?*UserEmailEventNameData, abeClientInformation: ?*AbeClientInformationInterface, storeFrontInterface: ?*StoreFrontInterface) ?*UserEmailEventHandler {
        if (Inheritance.call((jclinit_N66524: { Inheritance.clinit(LogConfigTypes); break :jclinit_N66524 Inheritance.Declaring(LogConfigTypes, "LOGGING").LOGGING; }).?, "contains", .{ Inheritance.fieldPointer(LogConfigTypeFactory.getInstance().?, "EMAILLOGGING").* })) {
            _ = Inheritance.call(self.logUtil.?, "putF", .{ Inheritance.fieldPointer(self.commonStrings.?, "START").*, self, Inheritance.fieldPointer(self.commonStrings.?, "GET_INSTANCE").* });
        }
        const userEmailEventHandler: ?*UserEmailEventHandler = Inheritance.upcast(?*UserEmailEventHandler, Inheritance.cast(?*UserEmailEventHandler, Inheritance.call(self.userEmailEventHandlerHashMap.?, "get", .{ userEmailEventNameData })));
        if (Object.isNull(userEmailEventHandler)) {
            if (Inheritance.call((jclinit_N66883: { Inheritance.clinit(LogConfigTypes); break :jclinit_N66883 Inheritance.Declaring(LogConfigTypes, "LOGGING").LOGGING; }).?, "contains", .{ Inheritance.fieldPointer(LogConfigTypeFactory.getInstance().?, "EMAILLOGGING").* })) {
                _ = Inheritance.call(self.logUtil.?, "putF", .{ String.literal("Creating New Named UserEmailEventHandler"), self, Inheritance.fieldPointer(self.commonStrings.?, "GET_INSTANCE").* });
            }
            const userVector: ?*BasicArrayList = Inheritance.upcast(?*BasicArrayList, Inheritance.call(UserEntityFactory.getInstance().?, "getStoreManagers", .{ storeFrontInterface }));
            const newUserEmailEventHandler: ?*UserEmailEventHandler = Inheritance.upcast(?*UserEmailEventHandler, Inheritance.call(EmailEventHandlerUtil.getInstance().?, "getEventHandler", .{ abeClientInformation, userEmailEventNameData, userVector }));
            _ = Inheritance.call(self.userEmailEventHandlerHashMap.?, "put", .{ userEmailEventNameData, newUserEmailEventHandler });
            return Inheritance.upcast(?*UserEmailEventHandler, newUserEmailEventHandler);
        } else {
            if (Inheritance.call((jclinit_N66746: { Inheritance.clinit(LogConfigTypes); break :jclinit_N66746 Inheritance.Declaring(LogConfigTypes, "LOGGING").LOGGING; }).?, "contains", .{ Inheritance.fieldPointer(LogConfigTypeFactory.getInstance().?, "EMAILLOGGING").* })) {
                _ = Inheritance.call(self.logUtil.?, "putF", .{ String.literal("Returning existing UserEmailEventHandler"), self, Inheritance.fieldPointer(self.commonStrings.?, "GET_INSTANCE").* });
            }
            return Inheritance.upcast(?*UserEmailEventHandler, userEmailEventHandler);
        }
    }
};

