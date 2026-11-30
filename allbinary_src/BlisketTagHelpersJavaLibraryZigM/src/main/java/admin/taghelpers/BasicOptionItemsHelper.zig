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
// const PageContext = @import("javax/servlet/jsp/PageContext.zig").PageContext;
const Portion = @import("org/allbinary/business/installer/Portion.zig").Portion;
const BasicOptionItemsEntity = @import("org/allbinary/data/tables/user/commerce/inventory/item/options/BasicOptionItemsEntity.zig").BasicOptionItemsEntity;
const BasicOptionItemsEntityFactory = @import("org/allbinary/data/tables/user/commerce/inventory/item/options/BasicOptionItemsEntityFactory.zig").BasicOptionItemsEntityFactory;
const LogUtil = @import("org/allbinary/logic/communication/log/LogUtil.zig").LogUtil;
const AbSqlTableUtil = @import("org/allbinary/logic/communication/sql/AbSqlTableUtil.zig").AbSqlTableUtil;
const LogConfigTypeFactory = @import("org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory.zig").LogConfigTypeFactory;
const LogConfigTypes = @import("org/allbinary/logic/communication/log/config/type/LogConfigTypes.zig").LogConfigTypes;
const BasicTable = @import("admin/taghelpers/BasicTable.zig").BasicTable;
const Exception = @import("java/lang/Exception.zig").Exception;

pub const BasicOptionItemsHelper = struct {
    const Self = @This();
    pub const java_name = "admin.taghelpers.BasicOptionItemsHelper";
    base: BasicTable = undefined,
    logUtil: ?*LogUtil = null,
    portion: ?*Portion = null,

    fn initFields(this: *Self) void {
        this.logUtil = Inheritance.upcast(?*LogUtil, LogUtil.getInstance());
        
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
        _ = pageContext;
        Inheritance.construct(&this.base, "create", .{});
        this.initFields();
        this.portion = Inheritance.callStatic(Portion, "create1", .{ hashMap });
        Inheritance.bindOverrides(this);
    }
    

    pub fn create_Method(self: *Self) ?*String {
        { // try
            const success: ?*String = Inheritance.upcast(?*String, Inheritance.receiverOf(Inheritance.receiverOf(BasicOptionItemsEntityFactory.getInstance().?, "getBasicOptionItemsEntityInstance").getBasicOptionItemsEntityInstance().?, "createTable").createTable());
            if (Inheritance.call((jclinit_N66200: { Inheritance.clinit(LogConfigTypes); break :jclinit_N66200 Inheritance.Declaring(LogConfigTypes, "LOGGING").LOGGING; }).?, "contains", .{ Inheritance.fieldPointer(LogConfigTypeFactory.getInstance().?, "SQLTAGS").* })) {
                _ = Inheritance.call(self.logUtil.?, "putF", .{ success, self, String.literal("create()") });
            }
            return Inheritance.upcast(?*String, success);
        }
        // catch (Exception e):
//             const @"error": ?*String = String.literal("Failed to create table"); _ = @"error";
//             if (Inheritance.call((jclinit_N66358: { Inheritance.clinit(LogConfigTypes); break :jclinit_N66358 Inheritance.Declaring(LogConfigTypes, "LOGGING").LOGGING; }).?, "contains", .{ Inheritance.fieldPointer(LogConfigTypeFactory.getInstance().?, "SQLTAGSERROR").* })) {
//                 _ = Inheritance.call(self.logUtil.?, "put", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "EXCEPTION").*, self, String.literal("create()"), e });
//             }
//             return Inheritance.upcast(?*String, @"error");
    }
    

    pub fn drop(self: *Self) ?*String {
        { // try
            const success: ?*String = Inheritance.upcast(?*String, Inheritance.receiverOf(Inheritance.receiverOf(BasicOptionItemsEntityFactory.getInstance().?, "getBasicOptionItemsEntityInstance").getBasicOptionItemsEntityInstance().?, "dropTable").dropTable());
            if (Inheritance.call((jclinit_N66611: { Inheritance.clinit(LogConfigTypes); break :jclinit_N66611 Inheritance.Declaring(LogConfigTypes, "LOGGING").LOGGING; }).?, "contains", .{ Inheritance.fieldPointer(LogConfigTypeFactory.getInstance().?, "SQLTAGS").* })) {
                _ = Inheritance.call(self.logUtil.?, "putF", .{ success, self, Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "DROP").* });
            }
            return Inheritance.upcast(?*String, success);
        }
        // catch (Exception e):
//             const @"error": ?*String = String.literal("Failed to drop pricing tables"); _ = @"error";
//             if (Inheritance.call((jclinit_N66784: { Inheritance.clinit(LogConfigTypes); break :jclinit_N66784 Inheritance.Declaring(LogConfigTypes, "LOGGING").LOGGING; }).?, "contains", .{ Inheritance.fieldPointer(LogConfigTypeFactory.getInstance().?, "SQLTAGSERROR").* })) {
//                 _ = Inheritance.call(self.logUtil.?, "put", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "EXCEPTION").*, self, Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "DROP").*, e });
//             }
//             return Inheritance.upcast(?*String, @"error");
    }
    

    pub fn restore(self: *Self) ?*String {
        { // try
            const success: ?*String = String.literal("Restore Successful");
            const basicOptionItemsEntity: ?*BasicOptionItemsEntity = Inheritance.upcast(?*BasicOptionItemsEntity, Inheritance.receiverOf(BasicOptionItemsEntityFactory.getInstance().?, "getBasicOptionItemsEntityInstance").getBasicOptionItemsEntityInstance());
            const result: ?*String = Inheritance.upcast(?*String, Inheritance.call(AbSqlTableUtil.getInstance().?, "restoreTable", .{ basicOptionItemsEntity, self.portion }));
            if (Inheritance.call((jclinit_N67169: { Inheritance.clinit(LogConfigTypes); break :jclinit_N67169 Inheritance.Declaring(LogConfigTypes, "LOGGING").LOGGING; }).?, "contains", .{ Inheritance.fieldPointer(LogConfigTypeFactory.getInstance().?, "SQLTAGS").* })) {
                _ = Inheritance.call(self.logUtil.?, "putF", .{ success, self, String.literal("restore()") });
            }
            return Inheritance.upcast(?*String, result);
        }
        // catch (Exception e):
//             const @"error": ?*String = String.literal("Failed to restore backup"); _ = @"error";
//             if (Inheritance.call((jclinit_N67327: { Inheritance.clinit(LogConfigTypes); break :jclinit_N67327 Inheritance.Declaring(LogConfigTypes, "LOGGING").LOGGING; }).?, "contains", .{ Inheritance.fieldPointer(LogConfigTypeFactory.getInstance().?, "SQLTAGSERROR").* })) {
//                 _ = Inheritance.call(self.logUtil.?, "put", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "EXCEPTION").*, self, String.literal("restore()"), e });
//             }
//             return Inheritance.upcast(?*String, @"error");
    }
    

    pub fn backup(self: *Self) ?*String {
        { // try
            const success: ?*String = String.literal("Restore Successful");
            const result: ?*String = Inheritance.upcast(?*String, Inheritance.call(AbSqlTableUtil.getInstance().?, "backupTable", .{ Inheritance.receiverOf(BasicOptionItemsEntityFactory.getInstance().?, "getBasicOptionItemsEntityInstance").getBasicOptionItemsEntityInstance() }));
            if (Inheritance.call((jclinit_N67644: { Inheritance.clinit(LogConfigTypes); break :jclinit_N67644 Inheritance.Declaring(LogConfigTypes, "LOGGING").LOGGING; }).?, "contains", .{ Inheritance.fieldPointer(LogConfigTypeFactory.getInstance().?, "SQLTAGS").* })) {
                _ = Inheritance.call(self.logUtil.?, "putF", .{ success, self, String.literal("backup()") });
            }
            return Inheritance.upcast(?*String, result);
        }
        // catch (Exception e):
//             const @"error": ?*String = String.literal("Failed to make backup"); _ = @"error";
//             if (Inheritance.call((jclinit_N67802: { Inheritance.clinit(LogConfigTypes); break :jclinit_N67802 Inheritance.Declaring(LogConfigTypes, "LOGGING").LOGGING; }).?, "contains", .{ Inheritance.fieldPointer(LogConfigTypeFactory.getInstance().?, "SQLTAGSERROR").* })) {
//                 _ = Inheritance.call(self.logUtil.?, "put", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "EXCEPTION").*, self, String.literal("backup()"), e });
//             }
//             return Inheritance.upcast(?*String, @"error");
    }
};

