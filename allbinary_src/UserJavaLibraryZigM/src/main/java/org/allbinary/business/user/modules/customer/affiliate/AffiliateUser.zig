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
// package org.allbinary.business.user.modules.customer.affiliate

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const HashMap = @import("java/util/HashMap.zig").HashMap;
const AffiliateSales = @import("org/allbinary/business/advertisement/affiliate/sales/AffiliateSales.zig").AffiliateSales;
const User = @import("org/allbinary/business/user/modules/User.zig").User;
const WeblisketSessionInterface = @import("org/allbinary/logic/communication/http/request/session/WeblisketSessionInterface.zig").WeblisketSessionInterface;
const Boolean = @import("java/lang/Boolean.zig").Boolean;
const Exception = @import("java/lang/Exception.zig").Exception;

pub const AffiliateUser = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.business.user.modules.customer.affiliate.AffiliateUser";
    base: User = undefined,
    affiliateSales: ?*AffiliateSales = null,

    fn initFields(this: *Self) void {
        _ = this;
        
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
        Inheritance.construct(&this.base, "create", .{  });
        this.initFields();
        this.affiliateSales = AffiliateSales.create();
        Inheritance.bindOverrides(this);
    }
    

    pub fn create1(userHashMap: ?*HashMap) *Self {
        const this = allocator.create(Self) catch unreachable;
        this.* = .{};
        Inheritance.setDynamic(this);
        this.jinit1(userHashMap);
        return this;
    }

    pub fn jinit1(this: *Self, userHashMap: ?*HashMap) void {
        _ = &this;
        Inheritance.construct(&this.base, "create1", .{ userHashMap });
        this.initFields();
        this.affiliateSales = AffiliateSales.create();
        Inheritance.bindOverrides(this);
    }
    

    pub fn validateSession(self: *Self, weblisketSession: ?*WeblisketSessionInterface) void {
        _ = Inheritance.callSuper(&self.base, "validateSession", .{ weblisketSession });
        _ = Inheritance.call(self, "updateSession", .{ weblisketSession });
    }
    

    pub fn updateSession(self: *Self, weblisketSession: ?*WeblisketSessionInterface) void {
        _ = Inheritance.call(weblisketSession.?, "setStoreName", .{ Inheritance.receiver(self, "getPermissions").getPermissions() });
    }
    

    pub fn isSessionValid(self: *Self) ?*Boolean {
        return Inheritance.upcast(?*Boolean, self.affiliateSales.?.isValid());
    }
};

