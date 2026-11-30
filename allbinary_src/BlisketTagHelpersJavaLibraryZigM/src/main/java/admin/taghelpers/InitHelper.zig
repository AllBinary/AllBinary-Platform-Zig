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
const InitInfoEntity = @import("org/allbinary/business/init/InitInfoEntity.zig").InitInfoEntity;
const LogUtil = @import("org/allbinary/logic/communication/log/LogUtil.zig").LogUtil;
const LogConfigTypeFactory = @import("org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory.zig").LogConfigTypeFactory;
const LogConfigTypes = @import("org/allbinary/logic/communication/log/config/type/LogConfigTypes.zig").LogConfigTypes;
const BasicTable = @import("admin/taghelpers/BasicTable.zig").BasicTable;
const Exception = @import("java/lang/Exception.zig").Exception;

pub const InitHelper = struct {
    const Self = @This();
    pub const java_name = "admin.taghelpers.InitHelper";
    base: BasicTable = undefined,
    logUtil: ?*LogUtil = null,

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
        _ = hashMap;
        _ = pageContext;
        Inheritance.construct(&this.base, "create", .{});
        this.initFields();
        Inheritance.bindOverrides(this);
    }
    

    pub fn drop(self: *Self) ?*String {
        _ = &self;
        { // try
            if (Inheritance.receiver(InitInfoEntity.create(), "dropTable").dropTable()) {
                return String.literal("Table Dropped Successfully");
            } else {
                return String.literal("Failed To Drop Table");
            }
        }
        // catch (Exception e):
//             const @"error": ?*String = String.literal("Failed to drop log table"); _ = @"error";
//             if (Inheritance.call((jclinit_N66002: { Inheritance.clinit(LogConfigTypes); break :jclinit_N66002 Inheritance.Declaring(LogConfigTypes, "LOGGING").LOGGING; }).?, "contains", .{ Inheritance.fieldPointer(LogConfigTypeFactory.getInstance().?, "SQLTAGSERROR").* })) {
//                 _ = Inheritance.call(self.logUtil.?, "put", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "EXCEPTION").*, self, Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "DROP").*, e });
//             }
//             return Inheritance.upcast(?*String, @"error");
    }
    

    pub fn create_Method(self: *Self) ?*String {
        _ = &self;
        { // try
            return Inheritance.upcast(?*String, Inheritance.receiver(InitInfoEntity.create(), "createTable").createTable());
        }
        // catch (Exception e):
//             const @"error": ?*String = String.literal("Failed to create new log table"); _ = @"error";
//             if (Inheritance.call((jclinit_N66278: { Inheritance.clinit(LogConfigTypes); break :jclinit_N66278 Inheritance.Declaring(LogConfigTypes, "LOGGING").LOGGING; }).?, "contains", .{ Inheritance.fieldPointer(LogConfigTypeFactory.getInstance().?, "SQLTAGSERROR").* })) {
//                 _ = Inheritance.call(self.logUtil.?, "put", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "EXCEPTION").*, self, String.literal("create()"), e });
//             }
//             return Inheritance.upcast(?*String, @"error");
    }
    

    pub fn view(self: *Self) ?*String {
        { // try
            const success: ?*String = String.literal("Fix Me");
            if (Inheritance.call((jclinit_N66507: { Inheritance.clinit(LogConfigTypes); break :jclinit_N66507 Inheritance.Declaring(LogConfigTypes, "LOGGING").LOGGING; }).?, "contains", .{ Inheritance.fieldPointer(LogConfigTypeFactory.getInstance().?, "SQLTAGS").* })) {
                _ = Inheritance.call(self.logUtil.?, "putF", .{ success, self, String.literal("view()") });
            }
            return Inheritance.upcast(?*String, success);
        }
        // catch (Exception e):
//             const @"error": ?*String = String.literal("Failed to view Log table"); _ = @"error";
//             if (Inheritance.call((jclinit_N66665: { Inheritance.clinit(LogConfigTypes); break :jclinit_N66665 Inheritance.Declaring(LogConfigTypes, "LOGGING").LOGGING; }).?, "contains", .{ Inheritance.fieldPointer(LogConfigTypeFactory.getInstance().?, "SQLTAGSERROR").* })) {
//                 _ = Inheritance.call(self.logUtil.?, "put", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "EXCEPTION").*, self, String.literal("view()"), e });
//             }
//             return Inheritance.upcast(?*String, @"error");
    }
    

    pub fn restore(self: *Self) ?*String {
        { // try
            const success: ?*String = String.literal("Restore Successful");
            const result: ?*String = String.literal("Fix Me");
            if (Inheritance.call((jclinit_N66925: { Inheritance.clinit(LogConfigTypes); break :jclinit_N66925 Inheritance.Declaring(LogConfigTypes, "LOGGING").LOGGING; }).?, "contains", .{ Inheritance.fieldPointer(LogConfigTypeFactory.getInstance().?, "SQLTAGS").* })) {
                _ = Inheritance.call(self.logUtil.?, "putF", .{ success, self, String.literal("restore()") });
            }
            return Inheritance.upcast(?*String, result);
        }
        // catch (Exception e):
//             const @"error": ?*String = String.literal("Failed to restore backup"); _ = @"error";
//             if (Inheritance.call((jclinit_N67083: { Inheritance.clinit(LogConfigTypes); break :jclinit_N67083 Inheritance.Declaring(LogConfigTypes, "LOGGING").LOGGING; }).?, "contains", .{ Inheritance.fieldPointer(LogConfigTypeFactory.getInstance().?, "SQLTAGSERROR").* })) {
//                 _ = Inheritance.call(self.logUtil.?, "put", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "EXCEPTION").*, self, String.literal("restore()"), e });
//             }
//             return Inheritance.upcast(?*String, @"error");
    }
    

    pub fn backup(self: *Self) ?*String {
        { // try
            const success: ?*String = String.literal("Restore Successful");
            const result: ?*String = String.literal("Fix Me");
            if (Inheritance.call((jclinit_N67339: { Inheritance.clinit(LogConfigTypes); break :jclinit_N67339 Inheritance.Declaring(LogConfigTypes, "LOGGING").LOGGING; }).?, "contains", .{ Inheritance.fieldPointer(LogConfigTypeFactory.getInstance().?, "SQLTAGS").* })) {
                _ = Inheritance.call(self.logUtil.?, "putF", .{ success, self, String.literal("backup()") });
            }
            return Inheritance.upcast(?*String, result);
        }
        // catch (Exception e):
//             const @"error": ?*String = String.literal("Failed to make backup"); _ = @"error";
//             if (Inheritance.call((jclinit_N67501: { Inheritance.clinit(LogConfigTypes); break :jclinit_N67501 Inheritance.Declaring(LogConfigTypes, "LOGGING").LOGGING; }).?, "contains", .{ Inheritance.fieldPointer(LogConfigTypeFactory.getInstance().?, "SQLTAGSERROR").* })) {
//                 _ = Inheritance.call(self.logUtil.?, "put", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "EXCEPTION").*, self, String.literal("backup()"), e });
//             }
//             return Inheritance.upcast(?*String, @"error");
    }
};

