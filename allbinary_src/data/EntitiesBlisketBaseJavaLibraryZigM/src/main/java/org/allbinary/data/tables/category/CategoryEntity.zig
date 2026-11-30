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
// package org.allbinary.data.tables.category

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const HashMap = @import("java/util/HashMap.zig").HashMap;
const BasicArrayList = @import("org/allbinary/util/BasicArrayList.zig").BasicArrayList;
const BasicArrayListD = @import("org/allbinary/util/BasicArrayListD.zig").BasicArrayListD;
const Category = @import("org/allbinary/business/category/Category.zig").Category;
const CategoryData = @import("org/allbinary/business/category/CategoryData.zig").CategoryData;
const CategoryFactoryInterface = @import("org/allbinary/business/category/CategoryFactoryInterface.zig").CategoryFactoryInterface;
const InventoryDbInitInfo = @import("org/allbinary/business/init/db/InventoryDbInitInfo.zig").InventoryDbInitInfo;
const StdUtil = @import("org/allbinary/logic/StdUtil.zig").StdUtil;
const LogUtil = @import("org/allbinary/logic/communication/log/LogUtil.zig").LogUtil;
const AbSqlBean = @import("org/allbinary/logic/communication/sql/AbSqlBean.zig").AbSqlBean;
const StringMaker = @import("org/allbinary/logic/string/StringMaker.zig").StringMaker;
const LogConfigTypeFactory = @import("org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory.zig").LogConfigTypeFactory;
const LogConfigTypes = @import("org/allbinary/logic/communication/log/config/type/LogConfigTypes.zig").LogConfigTypes;
const CategoryEntityInterface = @import("org/allbinary/data/tables/category/CategoryEntityInterface.zig").CategoryEntityInterface;
const Exception = @import("java/lang/Exception.zig").Exception;

pub const CategoryEntity = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.data.tables.category.CategoryEntity";
    pub const java_interfaces = .{ CategoryEntityInterface };
    base: AbSqlBean = undefined,
    logUtil: ?*LogUtil = null,
    tableName: ?*String = null,
    // Implements CategoryEntityInterface

    fn initFields(this: *Self) void {
        this.logUtil = Inheritance.upcast(?*LogUtil, LogUtil.getInstance());
        this.tableName = String.literal("categories");
    }
    

    pub fn create1(categoryFactoryInterface: ?*CategoryFactoryInterface) *Self {
        const this = allocator.create(Self) catch unreachable;
        this.* = .{};
        Inheritance.setDynamic(this);
        this.jinit1(categoryFactoryInterface);
        return this;
    }

    pub fn jinit1(this: *Self, categoryFactoryInterface: ?*CategoryFactoryInterface) void {
        _ = &this;
        _ = categoryFactoryInterface;
        Inheritance.construct(&this.base, "create1", .{ InventoryDbInitInfo.create() });
        this.initFields();
        _ = Inheritance.call(this, "setTableName", .{ this.tableName });
        Inheritance.bindOverrides(this);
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
        Inheritance.construct(&this.base, "create1", .{ InventoryDbInitInfo.create() });
        this.initFields();
        _ = Inheritance.call(this, "setTableName", .{ this.tableName });
        Inheritance.bindOverrides(this);
    }
    

    pub fn insert__Category(self: *Self, category: ?*Category) void {
        { // try
            const categoryVector: ?*BasicArrayList = Inheritance.upcast(?*BasicArrayList, category.?.toVector());
            const values: ?*BasicArrayList = Inheritance.upcast(?*BasicArrayList, BasicArrayListD.create());
            _ = Inheritance.call(values.?, "add", .{ Inheritance.call(categoryVector.?, "get", .{ 0 }) });
            _ = Inheritance.call(values.?, "add", .{ Inheritance.call(categoryVector.?, "get", .{ 1 }) });
            _ = Inheritance.callSuper(&self.base, "insert", .{ values });
            if (Inheritance.call((jclinit_N66504: { Inheritance.clinit(LogConfigTypes); break :jclinit_N66504 Inheritance.Declaring(LogConfigTypes, "LOGGING").LOGGING; }).?, "contains", .{ Inheritance.fieldPointer(LogConfigTypeFactory.getInstance().?, "SQLLOGGING").* })) {
                _ = Inheritance.call(self.logUtil.?, "putF", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "SUCCESS").*, self, Inheritance.Declaring(Self, "INSERT").INSERT });
            }
        }
        // catch (Exception e):
//             if (Inheritance.call((jclinit_N66634: { Inheritance.clinit(LogConfigTypes); break :jclinit_N66634 Inheritance.Declaring(LogConfigTypes, "LOGGING").LOGGING; }).?, "contains", .{ Inheritance.fieldPointer(LogConfigTypeFactory.getInstance().?, "SQLLOGGING").* })) {
//                 _ = Inheritance.call(self.logUtil.?, "put", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "FAILURE").*, self, Inheritance.Declaring(Self, "INSERT").INSERT, e });
//             }
    }
    

    pub fn delete(self: *Self, value: ?*String) void {
        { // try
            _ = Inheritance.callSuper(&self.base, "deleteWhere", .{ Inheritance.fieldPointer(CategoryData.getInstance().?, "NAME").*, value });
            if (Inheritance.call((jclinit_N66889: { Inheritance.clinit(LogConfigTypes); break :jclinit_N66889 Inheritance.Declaring(LogConfigTypes, "LOGGING").LOGGING; }).?, "contains", .{ Inheritance.fieldPointer(LogConfigTypeFactory.getInstance().?, "SQLLOGGING").* })) {
                _ = Inheritance.call(self.logUtil.?, "putF", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "SUCCESS").*, self, Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "delete").* });
            }
        }
        // catch (Exception e):
//             if (Inheritance.call((jclinit_N67030: { Inheritance.clinit(LogConfigTypes); break :jclinit_N67030 Inheritance.Declaring(LogConfigTypes, "LOGGING").LOGGING; }).?, "contains", .{ Inheritance.fieldPointer(LogConfigTypeFactory.getInstance().?, "SQLLOGGING").* })) {
//                 _ = Inheritance.call(self.logUtil.?, "put", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "FAILURE").*, self, Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "delete").*, e });
//             }
    }
    

    pub fn createTableStatement(self: *Self) ?*String {
        const stringBuffer: ?*StringMaker = StringMaker.create();
        _ = Inheritance.call(stringBuffer.?, "append", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(self, "sqlStrings").*.?, "CREATE_TABLE").* });
        _ = Inheritance.call(stringBuffer.?, "append", .{ self.tableName });
        _ = Inheritance.call(stringBuffer.?, "append", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(self, "sqlStrings").*.?, "START").* });
        _ = Inheritance.call(stringBuffer.?, "append", .{ Inheritance.fieldPointer(CategoryData.getInstance().?, "NAME").* });
        _ = Inheritance.call(stringBuffer.?, "append", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(self, "sqlTypeStrings").*.?, "MAX_CHAR_COLUMN_NOT_NULL").* });
        _ = Inheritance.call(stringBuffer.?, "append", .{ Inheritance.fieldPointer(CategoryData.getInstance().?, "LEVEL").* });
        _ = Inheritance.call(stringBuffer.?, "append", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(self, "sqlTypeStrings").*.?, "MAX_BIG_INT_UNSIGNED_NOT_NULL").* });
        _ = Inheritance.call(stringBuffer.?, "append", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(self, "sqlStrings").*.?, "PRIMARY_KEY").* });
        _ = Inheritance.call(stringBuffer.?, "append", .{ Inheritance.fieldPointer(CategoryData.getInstance().?, "NAME").* });
        _ = Inheritance.call(stringBuffer.?, "append", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(self, "sqlStrings").*.?, "END").* });
        return Inheritance.upcast(?*String, Object.toString(Object.of(stringBuffer)));
    }
    

    pub fn createTable(self: *Self) ?*String {
        return Inheritance.upcast(?*String, Inheritance.callSuper(&self.base, "createTable", .{ self.createTableStatement() }));
    }
    

    pub fn update(self: *Self, updatedValues: ?*HashMap) void {
        _ = Inheritance.callSuper(&self.base, "updateWhere", .{ Inheritance.fieldPointer(CategoryData.getInstance().?, "NAME").*, Inheritance.cast(?*String, Inheritance.call(updatedValues.?, "get", .{ Inheritance.fieldPointer(CategoryData.getInstance().?, "NAME").* })), updatedValues });
    }
    

    pub fn dropTable(self: *Self) ?*String {
        return Inheritance.upcast(?*String, Inheritance.receiver(&self.base, "dropTable").dropTable());
    }
    

    // Java overloaded method with the same parameter count: Zig needs a different name
    pub fn insert__BasicArrayList(self: *Self, values: ?*BasicArrayList) void {
        _ = Inheritance.callSuper(&self.base, "insert", .{ values });
    }
};

