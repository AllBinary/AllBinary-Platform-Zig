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
// package admin.taghelpers

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const HashMap = @import("java/util/HashMap.zig").HashMap;
// const HttpServletRequest = @import("javax/servlet/http/HttpServletRequest.zig").HttpServletRequest;
// const PageContext = @import("javax/servlet/jsp/PageContext.zig").PageContext;
const Portion = @import("org/allbinary/business/installer/Portion.zig").Portion;
const UserData = @import("org/allbinary/business/user/UserData.zig").UserData;
const StreetAddress = @import("org/allbinary/business/user/address/StreetAddress.zig").StreetAddress;
const BillingAddressesEntity = @import("org/allbinary/data/tables/user/address/billing/BillingAddressesEntity.zig").BillingAddressesEntity;
const BillingAddressesEntityFactory = @import("org/allbinary/data/tables/user/address/billing/BillingAddressesEntityFactory.zig").BillingAddressesEntityFactory;
const ShippingAddressesEntityFactory = @import("org/allbinary/data/tables/user/address/shipping/ShippingAddressesEntityFactory.zig").ShippingAddressesEntityFactory;
const WeblisketSession = @import("org/allbinary/logic/communication/http/request/session/WeblisketSession.zig").WeblisketSession;
const WeblisketSessionData = @import("org/allbinary/logic/communication/http/request/session/WeblisketSessionData.zig").WeblisketSessionData;
const LogUtil = @import("org/allbinary/logic/communication/log/LogUtil.zig").LogUtil;
const AbSqlTableUtil = @import("org/allbinary/logic/communication/sql/AbSqlTableUtil.zig").AbSqlTableUtil;
const StringUtil = @import("org/allbinary/logic/string/StringUtil.zig").StringUtil;
const LogConfigTypeFactory = @import("org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory.zig").LogConfigTypeFactory;
const LogConfigTypes = @import("org/allbinary/logic/communication/log/config/type/LogConfigTypes.zig").LogConfigTypes;
const Table = @import("admin/taghelpers/Table.zig").Table;
const Integer = @import("java/lang/Integer.zig").Integer;
const Exception = @import("java/lang/Exception.zig").Exception;

pub const BillingAddressHelper = struct {
    const Self = @This();
    pub const java_name = "admin.taghelpers.BillingAddressHelper";
    base: Table = undefined,
    logUtil: ?*LogUtil = null,
    stringUtil: ?*StringUtil = null,
    weblisketSession: ?*WeblisketSession = null,
    request: ?*HttpServletRequest = null,
    userName: ?*String = null,
    streetAddress: ?*StreetAddress = null,
    portion: ?*Portion = null,

    fn initFields(this: *Self) void {
        this.logUtil = Inheritance.upcast(?*LogUtil, LogUtil.getInstance());
        this.stringUtil = Inheritance.upcast(?*StringUtil, StringUtil.getInstance());
        
        
        this.userName = null;
        this.streetAddress = null;
        
    }
    

    pub fn create2(hashMap: ?*HashMap, pageContext: ?*PageContext) *Self {
        const this = allocator.create(Self) catch unreachable;
        this.* = .{};
        Inheritance.setDynamic(this);
        this.jinit2(hashMap, pageContext);
        return this;
    }

    pub fn jinit2(this: *Self, hashMap: ?*HashMap, pageContext: ?*PageContext) void {
        _ = &this;
        Inheritance.construct(&this.base, "create", .{});
        this.initFields();
        this.request = Inheritance.upcast(@TypeOf(this.request), Inheritance.cast(?*HttpServletRequest, pageContext.?.getRequest()));
        this.weblisketSession = Inheritance.callStatic(WeblisketSession, "create2", .{ hashMap, pageContext });
        this.portion = Inheritance.callStatic(Portion, "create1", .{ hashMap });
        _ = this.getAddressForm();
        Inheritance.bindOverrides(this);
    }
    

    pub fn getAddressForm(self: *Self) void {
        self.userName = Inheritance.upcast(@TypeOf(self.userName), Inheritance.call(self.request.?, "getParameter", .{ (jclinit_N66680: { Inheritance.clinit(UserData); break :jclinit_N66680 Inheritance.Declaring(UserData, "USERNAME").USERNAME; }) }));
        if (Object.isNull(self.userName)) {
            self.userName = Inheritance.upcast(@TypeOf(self.userName), Inheritance.call(self.request.?, "getParameter", .{ (jclinit_N66765: { Inheritance.clinit(WeblisketSessionData); break :jclinit_N66765 Inheritance.Declaring(WeblisketSessionData, "REMOVABLEUSERNAME").REMOVABLEUSERNAME; }) }));
        }
        self.streetAddress = Inheritance.callStatic(StreetAddress, "create1", .{ self.request });
    }
    

    pub fn drop(self: *Self) ?*String {
        { // try
            const success: ?*String = Inheritance.upcast(?*String, Inheritance.receiver(Inheritance.callStatic(BillingAddressesEntity, "create1", .{ Inheritance.fieldPointer(self.stringUtil.?, "EMPTY_STRING").* }), "drop").drop());
            if (Inheritance.call((jclinit_N66946: { Inheritance.clinit(LogConfigTypes); break :jclinit_N66946 Inheritance.Declaring(LogConfigTypes, "LOGGING").LOGGING; }).?, "contains", .{ Inheritance.fieldPointer(LogConfigTypeFactory.getInstance().?, "SQLTAGS").* })) {
                _ = Inheritance.call(self.logUtil.?, "putF", .{ success, self, Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "DROP").* });
            }
            return Inheritance.upcast(?*String, success);
        }
        // catch (Exception e):
//             const @"error": ?*String = String.literal("Failed to drop Admin table"); _ = @"error";
//             if (Inheritance.call((jclinit_N67119: { Inheritance.clinit(LogConfigTypes); break :jclinit_N67119 Inheritance.Declaring(LogConfigTypes, "LOGGING").LOGGING; }).?, "contains", .{ Inheritance.fieldPointer(LogConfigTypeFactory.getInstance().?, "SQLTAGSERROR").* })) {
//                 _ = Inheritance.call(self.logUtil.?, "put", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "EXCEPTION").*, self, Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "DROP").*, e });
//             }
//             return Inheritance.upcast(?*String, @"error");
    }
    

    pub fn create_Method(self: *Self) ?*String {
        { // try
            const success: ?*String = Inheritance.upcast(?*String, Inheritance.receiver(Inheritance.callStatic(BillingAddressesEntity, "create1", .{ Inheritance.fieldPointer(self.stringUtil.?, "EMPTY_STRING").* }), "createTable").createTable());
            if (Inheritance.call((jclinit_N67397: { Inheritance.clinit(LogConfigTypes); break :jclinit_N67397 Inheritance.Declaring(LogConfigTypes, "LOGGING").LOGGING; }).?, "contains", .{ Inheritance.fieldPointer(LogConfigTypeFactory.getInstance().?, "SQLTAGS").* })) {
                _ = Inheritance.call(self.logUtil.?, "putF", .{ success, self, String.literal("create()") });
            }
            return Inheritance.upcast(?*String, success);
        }
        // catch (Exception e):
//             const @"error": ?*String = String.literal("Failed to create user table"); _ = @"error";
//             if (Inheritance.call((jclinit_N67555: { Inheritance.clinit(LogConfigTypes); break :jclinit_N67555 Inheritance.Declaring(LogConfigTypes, "LOGGING").LOGGING; }).?, "contains", .{ Inheritance.fieldPointer(LogConfigTypeFactory.getInstance().?, "SQLTAGSERROR").* })) {
//                 _ = Inheritance.call(self.logUtil.?, "put", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "EXCEPTION").*, self, String.literal("create()"), e });
//             }
//             return Inheritance.upcast(?*String, @"error");
    }
    

    pub fn restore(self: *Self) ?*String {
        { // try
            const success: ?*String = String.literal("Restore Successful");
            const billingAddressesEntity: ?*BillingAddressesEntity = Inheritance.callStatic(BillingAddressesEntity, "create1", .{ Inheritance.fieldPointer(StringUtil.getInstance().?, "EMPTY_STRING").* });
            const result: ?*String = Inheritance.upcast(?*String, Inheritance.call(AbSqlTableUtil.getInstance().?, "restoreTable", .{ billingAddressesEntity, self.portion }));
            if (Inheritance.call((jclinit_N67940: { Inheritance.clinit(LogConfigTypes); break :jclinit_N67940 Inheritance.Declaring(LogConfigTypes, "LOGGING").LOGGING; }).?, "contains", .{ Inheritance.fieldPointer(LogConfigTypeFactory.getInstance().?, "SQLTAGS").* })) {
                _ = Inheritance.call(self.logUtil.?, "putF", .{ success, self, String.literal("restore()") });
            }
            return Inheritance.upcast(?*String, result);
        }
        // catch (Exception e):
//             const @"error": ?*String = String.literal("Failed to restore backup"); _ = @"error";
//             if (Inheritance.call((jclinit_N68098: { Inheritance.clinit(LogConfigTypes); break :jclinit_N68098 Inheritance.Declaring(LogConfigTypes, "LOGGING").LOGGING; }).?, "contains", .{ Inheritance.fieldPointer(LogConfigTypeFactory.getInstance().?, "SQLTAGSERROR").* })) {
//                 _ = Inheritance.call(self.logUtil.?, "put", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "EXCEPTION").*, self, String.literal("restore()"), e });
//             }
//             return Inheritance.upcast(?*String, @"error");
    }
    

    pub fn backup(self: *Self) ?*String {
        { // try
            const success: ?*String = String.literal("Backup Successful");
            const result: ?*String = Inheritance.upcast(?*String, Inheritance.call(AbSqlTableUtil.getInstance().?, "backupTable", .{ Inheritance.callStatic(BillingAddressesEntity, "create1", .{ Inheritance.fieldPointer(StringUtil.getInstance().?, "EMPTY_STRING").* }) }));
            if (Inheritance.call((jclinit_N68430: { Inheritance.clinit(LogConfigTypes); break :jclinit_N68430 Inheritance.Declaring(LogConfigTypes, "LOGGING").LOGGING; }).?, "contains", .{ Inheritance.fieldPointer(LogConfigTypeFactory.getInstance().?, "SQLTAGS").* })) {
                _ = Inheritance.call(self.logUtil.?, "putF", .{ success, self, String.literal("backup()") });
            }
            return Inheritance.upcast(?*String, result);
        }
        // catch (Exception e):
//             const @"error": ?*String = String.literal("Failed to make backup"); _ = @"error";
//             if (Inheritance.call((jclinit_N68588: { Inheritance.clinit(LogConfigTypes); break :jclinit_N68588 Inheritance.Declaring(LogConfigTypes, "LOGGING").LOGGING; }).?, "contains", .{ Inheritance.fieldPointer(LogConfigTypeFactory.getInstance().?, "SQLTAGSERROR").* })) {
//                 _ = Inheritance.call(self.logUtil.?, "put", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "EXCEPTION").*, self, String.literal("backup()"), e });
//             }
//             return Inheritance.upcast(?*String, @"error");
    }
    

    pub fn insert(self: *Self) ?*String {
        { // try
            const success: ?*String = String.literal("Successfully Added Billing Address");
            _ = Inheritance.call(Inheritance.call(BillingAddressesEntityFactory.getInstance().?, "getInstance", .{ self.weblisketSession.?.getUserName() }).?, "add", .{ self.streetAddress });
            if (Inheritance.call((jclinit_N68885: { Inheritance.clinit(LogConfigTypes); break :jclinit_N68885 Inheritance.Declaring(LogConfigTypes, "LOGGING").LOGGING; }).?, "contains", .{ Inheritance.fieldPointer(LogConfigTypeFactory.getInstance().?, "SQLTAGS").* })) {
                _ = Inheritance.call(self.logUtil.?, "putF", .{ success, self, String.literal("add()") });
            }
            return Inheritance.upcast(?*String, success);
        }
        // catch (Exception e):
//             const @"error": ?*String = String.literal("Failed to add Billing Address"); _ = @"error";
//             if (Inheritance.call((jclinit_N69043: { Inheritance.clinit(LogConfigTypes); break :jclinit_N69043 Inheritance.Declaring(LogConfigTypes, "LOGGING").LOGGING; }).?, "contains", .{ Inheritance.fieldPointer(LogConfigTypeFactory.getInstance().?, "SQLTAGSERROR").* })) {
//                 _ = Inheritance.call(self.logUtil.?, "put", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "EXCEPTION").*, self, String.literal("add()"), e });
//             }
//             return Inheritance.upcast(?*String, @"error");
    }
    

    pub fn update(self: *Self) ?*String {
        { // try
            const success: ?*String = String.literal("Successfully Updated Billing Address");
            _ = Inheritance.call(Inheritance.call(BillingAddressesEntityFactory.getInstance().?, "getInstance", .{ self.weblisketSession.?.getUserName() }).?, "update", .{ self.streetAddress });
            if (Inheritance.call((jclinit_N69340: { Inheritance.clinit(LogConfigTypes); break :jclinit_N69340 Inheritance.Declaring(LogConfigTypes, "LOGGING").LOGGING; }).?, "contains", .{ Inheritance.fieldPointer(LogConfigTypeFactory.getInstance().?, "SQLTAGS").* })) {
                _ = Inheritance.call(self.logUtil.?, "putF", .{ String.literal("Successfull update of a user Billing Address table"), self, String.literal("update()") });
            }
            return Inheritance.upcast(?*String, success);
        }
        // catch (Exception e):
//             const @"error": ?*String = String.literal("Failed update of a User Billing Address Table"); _ = @"error";
//             if (Inheritance.call((jclinit_N69494: { Inheritance.clinit(LogConfigTypes); break :jclinit_N69494 Inheritance.Declaring(LogConfigTypes, "LOGGING").LOGGING; }).?, "contains", .{ Inheritance.fieldPointer(LogConfigTypeFactory.getInstance().?, "SQLTAGSERROR").* })) {
//                 _ = Inheritance.call(self.logUtil.?, "put", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "EXCEPTION").*, self, String.literal("update()"), e });
//             }
//             return Inheritance.upcast(?*String, @"error");
    }
    

    pub fn setToShippingAddress(self: *Self) ?*String {
        { // try
            const shippingAddressesEntityFactory: ?*ShippingAddressesEntityFactory = Inheritance.upcast(?*ShippingAddressesEntityFactory, ShippingAddressesEntityFactory.getInstance());
            const streetAddress: ?*StreetAddress = Inheritance.upcast(?*StreetAddress, Inheritance.receiverOf(Inheritance.call(shippingAddressesEntityFactory.?, "getInstance", .{ self.weblisketSession.?.getUserName() }).?, "getDefault").getDefault());
            if (!Object.isNull(streetAddress)) {
                _ = Inheritance.call(Inheritance.call(shippingAddressesEntityFactory.?, "getInstance", .{ self.weblisketSession.?.getUserName() }).?, "add", .{ streetAddress });
            } else {
                return String.literal("No Shipping Address");
            }
            return Inheritance.upcast(?*String, Inheritance.upcast(?*String, Inheritance.fieldPointer(StringUtil.getInstance().?, "EMPTY_STRING").*));
        }
        // catch (Exception e):
//             const @"error": ?*String = String.literal("Failed to Set Billing address to Shipping Address"); _ = @"error";
//             if (Inheritance.call((jclinit_N69978: { Inheritance.clinit(LogConfigTypes); break :jclinit_N69978 Inheritance.Declaring(LogConfigTypes, "LOGGING").LOGGING; }).?, "contains", .{ Inheritance.fieldPointer(LogConfigTypeFactory.getInstance().?, "SQLTAGSERROR").* })) {
//                 _ = Inheritance.call(self.logUtil.?, "put", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "EXCEPTION").*, self, String.literal("setToShippingAddress()"), e });
//             }
//             return Inheritance.upcast(?*String, @"error");
    }
    

    pub fn delete(self: *Self) ?*String {
        { // try
            const success: ?*String = String.literal("Successfully Removed Billing Address");
            _ = Inheritance.call(Inheritance.call(BillingAddressesEntityFactory.getInstance().?, "getInstance", .{ self.weblisketSession.?.getUserName() }).?, "remove", .{ Inheritance.callStatic(Integer, "create1", .{ self.streetAddress.?.getId() }) });
            if (Inheritance.call((jclinit_N70298: { Inheritance.clinit(LogConfigTypes); break :jclinit_N70298 Inheritance.Declaring(LogConfigTypes, "LOGGING").LOGGING; }).?, "contains", .{ Inheritance.fieldPointer(LogConfigTypeFactory.getInstance().?, "SQLTAGS").* })) {
                _ = Inheritance.call(self.logUtil.?, "putF", .{ success, self, String.literal("delete()") });
            }
            return Inheritance.upcast(?*String, success);
        }
        // catch (Exception e):
//             const @"error": ?*String = String.literal("Failed to remove Billing Address"); _ = @"error";
//             if (Inheritance.call((jclinit_N70456: { Inheritance.clinit(LogConfigTypes); break :jclinit_N70456 Inheritance.Declaring(LogConfigTypes, "LOGGING").LOGGING; }).?, "contains", .{ Inheritance.fieldPointer(LogConfigTypeFactory.getInstance().?, "SQLTAGSERROR").* })) {
//                 _ = Inheritance.call(self.logUtil.?, "put", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "EXCEPTION").*, self, String.literal("delete()"), e });
//             }
//             return Inheritance.upcast(?*String, @"error");
    }
    

    pub fn set(self: *Self) ?*String {
        { // try
            const success: ?*String = String.literal("Successfully Set Billing Address");
            _ = Inheritance.call(Inheritance.call(BillingAddressesEntityFactory.getInstance().?, "getInstance", .{ self.weblisketSession.?.getUserName() }).?, "setDefault", .{ self.streetAddress.?.getId() });
            if (Inheritance.call((jclinit_N70761: { Inheritance.clinit(LogConfigTypes); break :jclinit_N70761 Inheritance.Declaring(LogConfigTypes, "LOGGING").LOGGING; }).?, "contains", .{ Inheritance.fieldPointer(LogConfigTypeFactory.getInstance().?, "SQLTAGS").* })) {
                _ = Inheritance.call(self.logUtil.?, "putF", .{ success, self, String.literal("set()") });
            }
            return Inheritance.upcast(?*String, success);
        }
        // catch (Exception e):
//             const @"error": ?*String = String.literal("Failed to set billing Address"); _ = @"error";
//             if (Inheritance.call((jclinit_N70919: { Inheritance.clinit(LogConfigTypes); break :jclinit_N70919 Inheritance.Declaring(LogConfigTypes, "LOGGING").LOGGING; }).?, "contains", .{ Inheritance.fieldPointer(LogConfigTypeFactory.getInstance().?, "SQLTAGSERROR").* })) {
//                 _ = Inheritance.call(self.logUtil.?, "put", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "EXCEPTION").*, self, String.literal("set()"), e });
//             }
//             return Inheritance.upcast(?*String, @"error");
    }
};

