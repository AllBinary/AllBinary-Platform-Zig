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
// package org.allbinary.logic.communication.http.request.session

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
// const HttpServletRequest = @import("javax/servlet/http/HttpServletRequest.zig").HttpServletRequest;
// const HttpSession = @import("javax/servlet/http/HttpSession.zig").HttpSession;
// const PageContext = @import("javax/servlet/jsp/PageContext.zig").PageContext;
const StoreFrontData = @import("org/allbinary/business/context/modules/storefront/StoreFrontData.zig").StoreFrontData;
const UserData = @import("org/allbinary/business/user/UserData.zig").UserData;
const PaymentGatewayData = @import("org/allbinary/business/user/commerce/money/payment/gateway/PaymentGatewayData.zig").PaymentGatewayData;
const BasicUserRole = @import("org/allbinary/business/user/role/BasicUserRole.zig").BasicUserRole;
const BasicUserRoleData = @import("org/allbinary/business/user/role/BasicUserRoleData.zig").BasicUserRoleData;
const BooleanFactory = @import("org/allbinary/logic/java/bool/BooleanFactory.zig").BooleanFactory;
const GLOBALS2 = @import("org/allbinary/globals/GLOBALS2.zig").GLOBALS2;
const WeblisketSessionData = @import("org/allbinary/logic/communication/http/request/session/WeblisketSessionData.zig").WeblisketSessionData;
const Integer = @import("java/lang/Integer.zig").Integer;

pub const BasicWeblisketSession = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.logic.communication.http.request.session.BasicWeblisketSession";
    session: ?*HttpSession = null,
    pageContext: ?*PageContext = null,

    fn initFields(this: *Self) void {
        _ = this;
        
        
    }
    

    pub fn create1(pageContext: ?*PageContext) *Self {
        const this = allocator.create(Self) catch unreachable;
        this.* = .{};
        Inheritance.setDynamic(this);
        this.jinit1(pageContext);
        return this;
    }

    pub fn jinit1(this: *Self, pageContext: ?*PageContext) void {
        _ = &this;
        this.initFields();
        this.pageContext = pageContext;
        const request: ?*HttpServletRequest = Inheritance.upcast(?*HttpServletRequest, Inheritance.cast(?*HttpServletRequest, pageContext.?.getRequest()));
        this.session = Inheritance.upcast(@TypeOf(this.session), Inheritance.call(request.?, "getSession", .{ true }));
    }
    

    pub fn setRole(self: *Self, aRole: ?*BasicUserRole) void {
        _ = Inheritance.call(self.session.?, "setAttribute", .{ Object.toString(Object.of((jclinit_N66201: { Inheritance.clinit(BasicUserRoleData); break :jclinit_N66201 Inheritance.Declaring(BasicUserRoleData, "NAME").NAME; }))), aRole });
    }
    

    pub fn getRole(self: *Self) ?*BasicUserRole {
        return Inheritance.upcast(?*BasicUserRole, Inheritance.upcast(?*BasicUserRole, Inheritance.cast(?*BasicUserRole, Inheritance.call(self.session.?, "getAttribute", .{ Object.toString(Object.of((jclinit_N66307: { Inheritance.clinit(BasicUserRoleData); break :jclinit_N66307 Inheritance.Declaring(BasicUserRoleData, "NAME").NAME; }))) }))));
    }
    

    pub fn setPassword(self: *Self, password: ?*String) void {
        _ = Inheritance.call(self.session.?, "setAttribute", .{ (jclinit_N66389: { Inheritance.clinit(UserData); break :jclinit_N66389 Inheritance.Declaring(UserData, "PASSWORD").PASSWORD; }), password });
    }
    

    pub fn setUserName(self: *Self, userName: ?*String) void {
        _ = Inheritance.call(self.session.?, "setAttribute", .{ (jclinit_N66484: { Inheritance.clinit(UserData); break :jclinit_N66484 Inheritance.Declaring(UserData, "USERNAME").USERNAME; }), userName });
    }
    

    pub fn setPaymentMethod(self: *Self, value: ?*String) void {
        _ = Inheritance.call(self.session.?, "setAttribute", .{ Object.toString(Object.of((jclinit_N66586: { Inheritance.clinit(PaymentGatewayData); break :jclinit_N66586 Inheritance.Declaring(PaymentGatewayData, "NAME").NAME; }))), value });
    }
    

    pub fn setAuthenticated(self: *Self) void {
        _ = Inheritance.call(self.session.?, "setAttribute", .{ (jclinit_N66682: { Inheritance.clinit(WeblisketSessionData); break :jclinit_N66682 Inheritance.Declaring(WeblisketSessionData, "AUTHENTICATED").AUTHENTICATED; }), Inheritance.fieldPointer(BooleanFactory.getInstance().?, "TRUE_STRING").* });
    }
    

    pub fn setAttempts(self: *Self, value: ?*Integer) void {
        _ = Inheritance.call(self.session.?, "setAttribute", .{ (jclinit_N66773: { Inheritance.clinit(WeblisketSessionData); break :jclinit_N66773 Inheritance.Declaring(WeblisketSessionData, "ATTEMPTS").ATTEMPTS; }), value });
    }
    

    pub fn setTimeout(self: *Self, value: ?*String) void {
        _ = Inheritance.call(self.session.?, "setAttribute", .{ (jclinit_N66868: { Inheritance.clinit(WeblisketSessionData); break :jclinit_N66868 Inheritance.Declaring(WeblisketSessionData, "TIMEOUT").TIMEOUT; }), value });
    }
    

    pub fn setStoreName(self: *Self, value: ?*String) void {
        _ = Inheritance.call(self.session.?, "setAttribute", .{ Inheritance.fieldPointer(StoreFrontData.getInstance().?, "NAME").*, value });
    }
    

    pub fn getWebAppPath(self: *Self) ?*String {
        return Inheritance.upcast(?*String, Inheritance.upcast(?*String, Inheritance.cast(?*String, Inheritance.call(self.session.?, "getAttribute", .{ (jclinit_N67069: { Inheritance.clinit(GLOBALS2); break :jclinit_N67069 Inheritance.Declaring(GLOBALS2, "WEBAPPPATH").WEBAPPPATH; }) }))));
    }
    

    pub fn getUserName(self: *Self) ?*String {
        return Inheritance.upcast(?*String, Inheritance.upcast(?*String, Inheritance.cast(?*String, Inheritance.call(self.session.?, "getAttribute", .{ (jclinit_N67153: { Inheritance.clinit(UserData); break :jclinit_N67153 Inheritance.Declaring(UserData, "USERNAME").USERNAME; }) }))));
    }
    

    pub fn getPassword(self: *Self) ?*String {
        return Inheritance.upcast(?*String, Inheritance.upcast(?*String, Inheritance.cast(?*String, Inheritance.call(self.session.?, "getAttribute", .{ (jclinit_N67237: { Inheritance.clinit(UserData); break :jclinit_N67237 Inheritance.Declaring(UserData, "PASSWORD").PASSWORD; }) }))));
    }
    

    pub fn getPaymentMethod(self: *Self) ?*String {
        return Inheritance.upcast(?*String, Inheritance.upcast(?*String, Inheritance.cast(?*String, Inheritance.call(self.session.?, "getAttribute", .{ Object.toString(Object.of((jclinit_N67328: { Inheritance.clinit(PaymentGatewayData); break :jclinit_N67328 Inheritance.Declaring(PaymentGatewayData, "NAME").NAME; }))) }))));
    }
    

    pub fn getAuthentication(self: *Self) ?*String {
        return Inheritance.upcast(?*String, Inheritance.upcast(?*String, Inheritance.cast(?*String, Inheritance.call(self.session.?, "getAttribute", .{ (jclinit_N67413: { Inheritance.clinit(WeblisketSessionData); break :jclinit_N67413 Inheritance.Declaring(WeblisketSessionData, "AUTHENTICATED").AUTHENTICATED; }) }))));
    }
    

    pub fn getAttempts(self: *Self) ?*Integer {
        return Inheritance.upcast(?*Integer, Inheritance.upcast(?*Integer, Inheritance.cast(?*Integer, Inheritance.call(self.session.?, "getAttribute", .{ (jclinit_N67497: { Inheritance.clinit(WeblisketSessionData); break :jclinit_N67497 Inheritance.Declaring(WeblisketSessionData, "ATTEMPTS").ATTEMPTS; }) }))));
    }
    

    pub fn getTimeout(self: *Self) ?*String {
        return Inheritance.upcast(?*String, Inheritance.upcast(?*String, Inheritance.cast(?*String, Inheritance.call(self.session.?, "getAttribute", .{ (jclinit_N67581: { Inheritance.clinit(WeblisketSessionData); break :jclinit_N67581 Inheritance.Declaring(WeblisketSessionData, "TIMEOUT").TIMEOUT; }) }))));
    }
    

    pub fn getStoreName(self: *Self) ?*String {
        return Inheritance.upcast(?*String, Inheritance.upcast(?*String, Inheritance.cast(?*String, Inheritance.call(self.session.?, "getAttribute", .{ Inheritance.fieldPointer(StoreFrontData.getInstance().?, "NAME").* }))));
    }
    

    pub fn setAuthenticated1(self: *Self, value: bool) void {
        _ = value;
        _ = Inheritance.call(self.session.?, "setAttribute", .{ (jclinit_N67754: { Inheritance.clinit(WeblisketSessionData); break :jclinit_N67754 Inheritance.Declaring(WeblisketSessionData, "AUTHENTICATED").AUTHENTICATED; }), Inheritance.fieldPointer(BooleanFactory.getInstance().?, "FALSE_STRING").* });
    }
    

    pub fn clear(self: *Self) void {
        _ = Inheritance.call(self.session.?, "removeAttribute", .{ (jclinit_N67861: { Inheritance.clinit(WeblisketSessionData); break :jclinit_N67861 Inheritance.Declaring(WeblisketSessionData, "AUTHENTICATED").AUTHENTICATED; }) });
        _ = Inheritance.call(self.session.?, "removeAttribute", .{ (jclinit_N67903: { Inheritance.clinit(WeblisketSessionData); break :jclinit_N67903 Inheritance.Declaring(WeblisketSessionData, "TIMEOUT").TIMEOUT; }) });
        _ = Inheritance.call(self.session.?, "removeAttribute", .{ Object.toString(Object.of((jclinit_N67952: { Inheritance.clinit(BasicUserRoleData); break :jclinit_N67952 Inheritance.Declaring(BasicUserRoleData, "NAME").NAME; }))) });
        _ = Inheritance.call(self.session.?, "removeAttribute", .{ (jclinit_N67995: { Inheritance.clinit(UserData); break :jclinit_N67995 Inheritance.Declaring(UserData, "USERNAME").USERNAME; }) });
    }
    

    pub fn getCreationTime(self: *Self) i64 {
        return self.session.?.getCreationTime();
    }
    

    pub fn getLastAccessedTime(self: *Self) i64 {
        const lastAccessedTime: i64 = self.session.?.getLastAccessedTime();
        return lastAccessedTime;
    }
};

