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
// package org.allbinary.logic.communication.smtp.event

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const HashMap = @import("java/util/HashMap.zig").HashMap;
const OrderHistoryData = @import("org/allbinary/business/user/commerce/inventory/order/OrderHistoryData.zig").OrderHistoryData;
const StdUtil = @import("org/allbinary/logic/StdUtil.zig").StdUtil;
const Exception = @import("java/lang/Exception.zig").Exception;

pub const UserEmailEventNameData = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.logic.communication.smtp.event.UserEmailEventNameData";
    eventNameId: i32 = 0,
    eventHandlerName: ?*String = null,
    var userNameEvenNameHashMap: ?*HashMap = null;
    var nextId: i32 = 0;
    pub var INSTALLER: ?*UserEmailEventNameData = null;
    pub var EXCEPTION: ?*UserEmailEventNameData = null;
    pub var LOGGEDEXCEPTION: ?*UserEmailEventNameData = null;
    pub var ERROR: ?*UserEmailEventNameData = null;
    pub var OUTOFMEMORY: ?*UserEmailEventNameData = null;
    pub var ADMINGENERATINGSTATICPAGES: ?*UserEmailEventNameData = null;
    pub var STOREERROROCCURRED: ?*UserEmailEventNameData = null;
    pub var STOREOUTOFMEMORY: ?*UserEmailEventNameData = null;
    pub var STORECREATED: ?*UserEmailEventNameData = null;
    pub var STOREOPENED: ?*UserEmailEventNameData = null;
    pub var STORECLOSED: ?*UserEmailEventNameData = null;
    pub var STOREGENERATINGSTATICPAGES: ?*UserEmailEventNameData = null;
    pub var PRODUCTISOUT: ?*UserEmailEventNameData = null;
    pub var PRODUCTISAVAILABLE: ?*UserEmailEventNameData = null;
    pub var PRODUCTISOLD: ?*UserEmailEventNameData = null;
    pub var PRODUCTISONSALE: ?*UserEmailEventNameData = null;
    pub var PRODUCTSALEISOVER: ?*UserEmailEventNameData = null;
    pub var ORDERPREPROCESSING: ?*UserEmailEventNameData = null;
    pub var ORDERPROCESSING: ?*UserEmailEventNameData = null;
    pub var ORDERCANCELLED: ?*UserEmailEventNameData = null;
    pub var ORDERPARTIALLYSHIPPED: ?*UserEmailEventNameData = null;
    pub var ORDERSHIPPED: ?*UserEmailEventNameData = null;
    pub var QUOTEREQUEST: ?*UserEmailEventNameData = null;
    pub var NEWPASSWORD: ?*UserEmailEventNameData = null;

    // Static fields with runtime initializers: call staticInit once at startup
    pub fn staticInit() void {
        userNameEvenNameHashMap = Inheritance.upcast(?*HashMap, Inheritance.receiverOf(StdUtil.getInstance().?, "createHashMap").createHashMap());
        INSTALLER = Inheritance.callStatic(UserEmailEventNameData, "create1", .{ String.literal("Installer") });
        EXCEPTION = Inheritance.callStatic(UserEmailEventNameData, "create1", .{ String.literal("Exception") });
        LOGGEDEXCEPTION = Inheritance.callStatic(UserEmailEventNameData, "create1", .{ String.literal("Logged Exception") });
        ERROR = Inheritance.callStatic(UserEmailEventNameData, "create1", .{ String.literal("Error") });
        OUTOFMEMORY = Inheritance.callStatic(UserEmailEventNameData, "create1", .{ String.literal("Out Of Memory Error") });
        ADMINGENERATINGSTATICPAGES = Inheritance.callStatic(UserEmailEventNameData, "create1", .{ String.literal("Admin Generating Static Pages") });
        STOREERROROCCURRED = Inheritance.callStatic(UserEmailEventNameData, "create1", .{ String.literal("Store Error Occurred") });
        STOREOUTOFMEMORY = Inheritance.callStatic(UserEmailEventNameData, "create1", .{ String.literal("Store Out Of Memory Error") });
        STORECREATED = Inheritance.callStatic(UserEmailEventNameData, "create1", .{ String.literal("Store Created") });
        STOREOPENED = Inheritance.callStatic(UserEmailEventNameData, "create1", .{ String.literal("Store Opened") });
        STORECLOSED = Inheritance.callStatic(UserEmailEventNameData, "create1", .{ String.literal("Store Closed") });
        STOREGENERATINGSTATICPAGES = Inheritance.callStatic(UserEmailEventNameData, "create1", .{ String.literal("Store Generating Static Pages") });
        PRODUCTISOUT = Inheritance.callStatic(UserEmailEventNameData, "create1", .{ String.literal("Product Is Out") });
        PRODUCTISAVAILABLE = Inheritance.callStatic(UserEmailEventNameData, "create1", .{ String.literal("Product Is Available") });
        PRODUCTISOLD = Inheritance.callStatic(UserEmailEventNameData, "create1", .{ String.literal("Product Is Old") });
        PRODUCTISONSALE = Inheritance.callStatic(UserEmailEventNameData, "create1", .{ String.literal("Product Is On Sale") });
        PRODUCTSALEISOVER = Inheritance.callStatic(UserEmailEventNameData, "create1", .{ String.literal("Product Sale Is Over") });
        ORDERPREPROCESSING = Inheritance.callStatic(UserEmailEventNameData, "create1", .{ (jclinit_N67076: { Inheritance.clinit(OrderHistoryData); break :jclinit_N67076 Inheritance.Declaring(OrderHistoryData, "PREPROCESSING").PREPROCESSING; }) });
        ORDERPROCESSING = Inheritance.callStatic(UserEmailEventNameData, "create1", .{ (jclinit_N67145: { Inheritance.clinit(OrderHistoryData); break :jclinit_N67145 Inheritance.Declaring(OrderHistoryData, "PROCESSING").PROCESSING; }) });
        ORDERCANCELLED = Inheritance.callStatic(UserEmailEventNameData, "create1", .{ (jclinit_N67214: { Inheritance.clinit(OrderHistoryData); break :jclinit_N67214 Inheritance.Declaring(OrderHistoryData, "CANCELLED").CANCELLED; }) });
        ORDERPARTIALLYSHIPPED = Inheritance.callStatic(UserEmailEventNameData, "create1", .{ (jclinit_N67283: { Inheritance.clinit(OrderHistoryData); break :jclinit_N67283 Inheritance.Declaring(OrderHistoryData, "PARTIALLYSHIPPED").PARTIALLYSHIPPED; }) });
        ORDERSHIPPED = Inheritance.callStatic(UserEmailEventNameData, "create1", .{ (jclinit_N67352: { Inheritance.clinit(OrderHistoryData); break :jclinit_N67352 Inheritance.Declaring(OrderHistoryData, "SHIPPED").SHIPPED; }) });
        QUOTEREQUEST = Inheritance.callStatic(UserEmailEventNameData, "create1", .{ String.literal("Quote Request") });
        NEWPASSWORD = Inheritance.callStatic(UserEmailEventNameData, "create1", .{ String.literal("New Password") });
    }

    var jclinit_done: bool = false;
    pub fn jclinit() void {
        if (jclinit_done) return;
        jclinit_done = true;
        staticInit();
    }

    fn initFields(this: *Self) void {
        this.eventNameId = 0;
        
    }
    

    pub fn create1(eventHandlerName: ?*String) *Self {
        Self.jclinit();
        const this = allocator.create(Self) catch unreachable;
        this.* = .{};
        Inheritance.setDynamic(this);
        this.jinit1(eventHandlerName);
        return this;
    }

    pub fn jinit1(this: *Self, eventHandlerName: ?*String) void {
        _ = &this;
        this.initFields();
        this.eventHandlerName = eventHandlerName;
        _ = this.initNextId();
        _ = Inheritance.call(UserEmailEventNameData.userNameEvenNameHashMap.?, "put", .{ this.eventHandlerName, this });
    }
    

    pub fn initNextId(self: *Self) void {
        // Java synchronized method
        const javaMonitor = Object.monitor(self).enter();
        defer javaMonitor.exit();
        self.eventNameId = UserEmailEventNameData.nextId;
        UserEmailEventNameData.nextId += 1;
    }
    

    pub fn isEvent(self: *Self, userEmailEventNameString: ?*String) bool {
        _ = &self;
        return Inheritance.call(UserEmailEventNameData.userNameEvenNameHashMap.?, "containsKey", .{ userEmailEventNameString });
    }
    

    // throws Exception
    pub fn getInstance(userEmailEventNameString: ?*String) ?*UserEmailEventNameData {
        Self.jclinit();
        // Java synchronized method
        const javaMonitor = Object.classMonitor(Self).enter();
        defer javaMonitor.exit();
        const userEmailEventNameData: ?*UserEmailEventNameData = Inheritance.upcast(?*UserEmailEventNameData, Inheritance.cast(?*UserEmailEventNameData, Inheritance.call(UserEmailEventNameData.userNameEvenNameHashMap.?, "get", .{ userEmailEventNameString })));
        if (Object.isNull(userEmailEventNameData)) {
            std.debug.panic("{any}", .{error.Exception});
        } else {
            return Inheritance.upcast(?*UserEmailEventNameData, userEmailEventNameData);
        }
    }
    

    pub fn toString(self: *Self) ?*String {
        return Inheritance.upcast(?*String, self.eventHandlerName);
    }
};

