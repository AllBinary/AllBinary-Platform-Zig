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
// package org.allbinary.data.tables.context.module.storefronts

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const HashMap = @import("java/util/HashMap.zig").HashMap;
const BasicArrayList = @import("org/allbinary/util/BasicArrayList.zig").BasicArrayList;
const BasicArrayListD = @import("org/allbinary/util/BasicArrayListD.zig").BasicArrayListD;
const StoreFront = @import("org/allbinary/business/context/modules/storefront/StoreFront.zig").StoreFront;
const StoreFrontData = @import("org/allbinary/business/context/modules/storefront/StoreFrontData.zig").StoreFrontData;
const EntryData = @import("org/allbinary/business/entry/EntryData.zig").EntryData;
const UserDbInitInfo = @import("org/allbinary/business/init/db/UserDbInitInfo.zig").UserDbInitInfo;
const StdUtil = @import("org/allbinary/logic/StdUtil.zig").StdUtil;
const LogUtil = @import("org/allbinary/logic/communication/log/LogUtil.zig").LogUtil;
const AbSqlBean = @import("org/allbinary/logic/communication/sql/AbSqlBean.zig").AbSqlBean;
const StringMaker = @import("org/allbinary/logic/string/StringMaker.zig").StringMaker;
const LogConfigTypeFactory = @import("org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory.zig").LogConfigTypeFactory;
const LogConfigTypes = @import("org/allbinary/logic/communication/log/config/type/LogConfigTypes.zig").LogConfigTypes;
const StoreFrontsEntityInterface = @import("org/allbinary/data/tables/context/module/storefronts/StoreFrontsEntityInterface.zig").StoreFrontsEntityInterface;
const Exception = @import("java/lang/Exception.zig").Exception;

pub const StoreFrontsEntity = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.data.tables.context.module.storefronts.StoreFrontsEntity";
    pub const java_interfaces = .{ StoreFrontsEntityInterface };
    base: AbSqlBean = undefined,
    logUtil: ?*LogUtil = null,
    tableName: ?*String = null,
    // Implements StoreFrontsEntityInterface

    fn initFields(this: *Self) void {
        this.logUtil = Inheritance.upcast(?*LogUtil, LogUtil.getInstance());
        this.tableName = String.literal("storefronts");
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
        Inheritance.construct(&this.base, "create1", .{ UserDbInitInfo.create() });
        this.initFields();
        _ = Inheritance.call(this, "setTableName", .{ this.tableName });
        Inheritance.bindOverrides(this);
    }
    

    pub fn insert(self: *Self, values: ?*BasicArrayList) void {
        { // try
            _ = Inheritance.callSuper(&self.base, "insert", .{ values });
            if (Inheritance.call((jclinit_N66261: { Inheritance.clinit(LogConfigTypes); break :jclinit_N66261 Inheritance.Declaring(LogConfigTypes, "LOGGING").LOGGING; }).?, "contains", .{ Inheritance.fieldPointer(LogConfigTypeFactory.getInstance().?, "SQLLOGGING").* })) {
                _ = Inheritance.call(self.logUtil.?, "putF", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "SUCCESS").*, self, Inheritance.Declaring(Self, "INSERT").INSERT });
            }
        }
        // catch (Exception e):
//             if (Inheritance.call((jclinit_N66391: { Inheritance.clinit(LogConfigTypes); break :jclinit_N66391 Inheritance.Declaring(LogConfigTypes, "LOGGING").LOGGING; }).?, "contains", .{ Inheritance.fieldPointer(LogConfigTypeFactory.getInstance().?, "SQLLOGGING").* })) {
//                 _ = Inheritance.call(self.logUtil.?, "put", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "FAILURE").*, self, Inheritance.Declaring(Self, "INSERT").INSERT, e });
//             }
    }
    

    pub fn delete(self: *Self, value: ?*String) void {
        { // try
            _ = Inheritance.callSuper(&self.base, "deleteWhere", .{ Inheritance.fieldPointer(StoreFrontData.getInstance().?, "NAME").*, value });
            if (Inheritance.call((jclinit_N66642: { Inheritance.clinit(LogConfigTypes); break :jclinit_N66642 Inheritance.Declaring(LogConfigTypes, "LOGGING").LOGGING; }).?, "contains", .{ Inheritance.fieldPointer(LogConfigTypeFactory.getInstance().?, "SQLLOGGING").* })) {
                _ = Inheritance.call(self.logUtil.?, "putF", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "SUCCESS").*, self, Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "delete").* });
            }
        }
        // catch (Exception e):
//             if (Inheritance.call((jclinit_N66783: { Inheritance.clinit(LogConfigTypes); break :jclinit_N66783 Inheritance.Declaring(LogConfigTypes, "LOGGING").LOGGING; }).?, "contains", .{ Inheritance.fieldPointer(LogConfigTypeFactory.getInstance().?, "SQLLOGGING").* })) {
//                 _ = Inheritance.call(self.logUtil.?, "put", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "FAILURE").*, self, Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "delete").*, e });
//             }
    }
    

    // throws Exception
    pub fn getStoreFrontInterface(self: *Self, name: ?*String) ?*StoreFront {
        const keysAndValues: ?*HashMap = Inheritance.upcast(?*HashMap, Inheritance.receiverOf(StdUtil.getInstance().?, "createHashMap").createHashMap());
        _ = Inheritance.call(keysAndValues.?, "put", .{ Inheritance.fieldPointer(StoreFrontData.getInstance().?, "NAME").*, name });
        const storeHashMap: ?*HashMap = Inheritance.upcast(?*HashMap, Inheritance.callSuper(&self.base, "getRow", .{ keysAndValues }));
        if (!Object.isNull(storeHashMap)) {
            return Inheritance.callStatic(StoreFront, "create1", .{ storeHashMap });
        } else {
            return StoreFront.create();
        }
    }
    

    pub fn getStoreFrontNames(self: *Self) ?*BasicArrayList {
        const storeFrontNames: ?*BasicArrayList = Inheritance.upcast(?*BasicArrayList, Inheritance.callSuper(&self.base, "getColumn", .{ Inheritance.fieldPointer(StoreFrontData.getInstance().?, "NAME").* }));
        return Inheritance.upcast(?*BasicArrayList, storeFrontNames);
    }
    

    pub fn update(self: *Self, updatedValues: ?*HashMap) void {
        _ = Inheritance.callSuper(&self.base, "updateWhere", .{ Inheritance.fieldPointer(StoreFrontData.getInstance().?, "NAME").*, Inheritance.cast(?*String, Inheritance.call(updatedValues.?, "get", .{ Inheritance.fieldPointer(StoreFrontData.getInstance().?, "NAME").* })), updatedValues });
    }
    

    pub fn createTableStatement(self: *Self) ?*String {
        const storeFrontData: ?*StoreFrontData = Inheritance.upcast(?*StoreFrontData, StoreFrontData.getInstance());
        const stringBuffer: ?*StringMaker = StringMaker.create();
        _ = Inheritance.call(stringBuffer.?, "append", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(self, "sqlStrings").*.?, "CREATE_TABLE").* });
        _ = Inheritance.call(stringBuffer.?, "append", .{ self.tableName });
        _ = Inheritance.call(stringBuffer.?, "append", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(self, "sqlStrings").*.?, "START").* });
        _ = Inheritance.call(stringBuffer.?, "append", .{ Inheritance.fieldPointer(storeFrontData.?, "NAME").* });
        _ = Inheritance.call(stringBuffer.?, "append", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(self, "sqlTypeStrings").*.?, "SIXTY_CHAR_COLUMN_NOT_NULL").* });
        _ = Inheritance.call(stringBuffer.?, "append", .{ Inheritance.fieldPointer(storeFrontData.?, "HOMEHOSTNAME").* });
        _ = Inheritance.call(stringBuffer.?, "append", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(self, "sqlTypeStrings").*.?, "MAX_CHAR_COLUMN_NOT_NULL").* });
        _ = Inheritance.call(stringBuffer.?, "append", .{ Inheritance.fieldPointer(storeFrontData.?, "HOMEHOSTNAMEPATH").* });
        _ = Inheritance.call(stringBuffer.?, "append", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(self, "sqlTypeStrings").*.?, "MAX_CHAR_COLUMN_NOT_NULL").* });
        _ = Inheritance.call(stringBuffer.?, "append", .{ Inheritance.fieldPointer(storeFrontData.?, "HOSTNAME").* });
        _ = Inheritance.call(stringBuffer.?, "append", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(self, "sqlTypeStrings").*.?, "MAX_CHAR_COLUMN_NOT_NULL").* });
        _ = Inheritance.call(stringBuffer.?, "append", .{ Inheritance.fieldPointer(storeFrontData.?, "HOSTNAMEPATH").* });
        _ = Inheritance.call(stringBuffer.?, "append", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(self, "sqlTypeStrings").*.?, "MAX_CHAR_COLUMN_NOT_NULL").* });
        _ = Inheritance.call(stringBuffer.?, "append", .{ Inheritance.fieldPointer(storeFrontData.?, "TESTHOMEHOSTNAME").* });
        _ = Inheritance.call(stringBuffer.?, "append", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(self, "sqlTypeStrings").*.?, "MAX_CHAR_COLUMN_NOT_NULL").* });
        _ = Inheritance.call(stringBuffer.?, "append", .{ Inheritance.fieldPointer(storeFrontData.?, "TESTHOMEHOSTNAMEPATH").* });
        _ = Inheritance.call(stringBuffer.?, "append", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(self, "sqlTypeStrings").*.?, "MAX_CHAR_COLUMN_NOT_NULL").* });
        _ = Inheritance.call(stringBuffer.?, "append", .{ Inheritance.fieldPointer(storeFrontData.?, "TESTHOSTNAME").* });
        _ = Inheritance.call(stringBuffer.?, "append", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(self, "sqlTypeStrings").*.?, "MAX_CHAR_COLUMN_NOT_NULL").* });
        _ = Inheritance.call(stringBuffer.?, "append", .{ Inheritance.fieldPointer(storeFrontData.?, "TESTHOSTNAMEPATH").* });
        _ = Inheritance.call(stringBuffer.?, "append", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(self, "sqlTypeStrings").*.?, "MAX_CHAR_COLUMN_NOT_NULL").* });
        _ = Inheritance.call(stringBuffer.?, "append", .{ Inheritance.fieldPointer(storeFrontData.?, "IMAGEPATH").* });
        _ = Inheritance.call(stringBuffer.?, "append", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(self, "sqlTypeStrings").*.?, "MAX_CHAR_COLUMN_NOT_NULL").* });
        _ = Inheritance.call(stringBuffer.?, "append", .{ Inheritance.fieldPointer(storeFrontData.?, "STATICPATH").* });
        _ = Inheritance.call(stringBuffer.?, "append", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(self, "sqlTypeStrings").*.?, "MAX_CHAR_COLUMN_NOT_NULL").* });
        _ = Inheritance.call(stringBuffer.?, "append", .{ Inheritance.fieldPointer(storeFrontData.?, "CATEGORYPATH").* });
        _ = Inheritance.call(stringBuffer.?, "append", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(self, "sqlTypeStrings").*.?, "MAX_CHAR_COLUMN_NOT_NULL").* });
        _ = Inheritance.call(stringBuffer.?, "append", .{ Inheritance.fieldPointer(storeFrontData.?, "INVENTORYCONTROL").* });
        _ = Inheritance.call(stringBuffer.?, "append", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(self, "sqlTypeStrings").*.?, "MAX_CHAR_COLUMN_NOT_NULL").* });
        _ = Inheritance.call(stringBuffer.?, "append", .{ Inheritance.fieldPointer(storeFrontData.?, "CONFIGURATION").* });
        _ = Inheritance.call(stringBuffer.?, "append", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(self, "sqlTypeStrings").*.?, "BLOB_NOT_NULL").* });
        _ = Inheritance.call(stringBuffer.?, "append", .{ Inheritance.fieldPointer(storeFrontData.?, "SUBSTORES").* });
        _ = Inheritance.call(stringBuffer.?, "append", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(self, "sqlTypeStrings").*.?, "MAX_CHAR_COLUMN_NOT_NULL").* });
        _ = Inheritance.call(stringBuffer.?, "append", .{ Inheritance.fieldPointer(storeFrontData.?, "TAGLOCATION").* });
        _ = Inheritance.call(stringBuffer.?, "append", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(self, "sqlTypeStrings").*.?, "MAX_CHAR_COLUMN_NOT_NULL").* });
        _ = Inheritance.call(stringBuffer.?, "append", .{ Inheritance.fieldPointer(storeFrontData.?, "PACKAGELOCATION").* });
        _ = Inheritance.call(stringBuffer.?, "append", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(self, "sqlTypeStrings").*.?, "MAX_CHAR_COLUMN_NOT_NULL").* });
        _ = Inheritance.call(stringBuffer.?, "append", .{ Inheritance.fieldPointer(storeFrontData.?, "FTP").* });
        _ = Inheritance.call(stringBuffer.?, "append", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(self, "sqlTypeStrings").*.?, "MAX_CHAR_COLUMN_NOT_NULL").* });
        _ = Inheritance.call(stringBuffer.?, "append", .{ Inheritance.fieldPointer(storeFrontData.?, "FTPPATH").* });
        _ = Inheritance.call(stringBuffer.?, "append", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(self, "sqlTypeStrings").*.?, "MAX_CHAR_COLUMN_NOT_NULL").* });
        _ = Inheritance.call(stringBuffer.?, "append", .{ Inheritance.fieldPointer(storeFrontData.?, "FTPUSERNAME").* });
        _ = Inheritance.call(stringBuffer.?, "append", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(self, "sqlTypeStrings").*.?, "MAX_CHAR_COLUMN_NOT_NULL").* });
        _ = Inheritance.call(stringBuffer.?, "append", .{ Inheritance.fieldPointer(storeFrontData.?, "FTPPASSWORD").* });
        _ = Inheritance.call(stringBuffer.?, "append", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(self, "sqlTypeStrings").*.?, "MAX_CHAR_COLUMN_NOT_NULL").* });
        _ = Inheritance.call(stringBuffer.?, "append", .{ Inheritance.fieldPointer(storeFrontData.?, "TESTFTP").* });
        _ = Inheritance.call(stringBuffer.?, "append", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(self, "sqlTypeStrings").*.?, "MAX_CHAR_COLUMN_NOT_NULL").* });
        _ = Inheritance.call(stringBuffer.?, "append", .{ Inheritance.fieldPointer(storeFrontData.?, "TESTFTPPATH").* });
        _ = Inheritance.call(stringBuffer.?, "append", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(self, "sqlTypeStrings").*.?, "MAX_CHAR_COLUMN_NOT_NULL").* });
        _ = Inheritance.call(stringBuffer.?, "append", .{ Inheritance.fieldPointer(storeFrontData.?, "TESTFTPUSERNAME").* });
        _ = Inheritance.call(stringBuffer.?, "append", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(self, "sqlTypeStrings").*.?, "MAX_CHAR_COLUMN_NOT_NULL").* });
        _ = Inheritance.call(stringBuffer.?, "append", .{ Inheritance.fieldPointer(storeFrontData.?, "TESTFTPPASSWORD").* });
        _ = Inheritance.call(stringBuffer.?, "append", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(self, "sqlTypeStrings").*.?, "MAX_CHAR_COLUMN_NOT_NULL").* });
        _ = Inheritance.call(stringBuffer.?, "append", .{ Inheritance.fieldPointer(EntryData.getInstance().?, "TIMECREATED").* });
        _ = Inheritance.call(stringBuffer.?, "append", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(self, "sqlTypeStrings").*.?, "MAX_BIG_INT_UNSIGNED_NOT_NULL").* });
        _ = Inheritance.call(stringBuffer.?, "append", .{ Inheritance.fieldPointer(Inheritance.receiverOf(EntryData.getInstance().?, "getInstance").getInstance().?, "LASTMODIFIED").* });
        _ = Inheritance.call(stringBuffer.?, "append", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(self, "sqlTypeStrings").*.?, "MAX_BIG_INT_UNSIGNED_NOT_NULL").* });
        _ = Inheritance.call(stringBuffer.?, "append", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(self, "sqlStrings").*.?, "PRIMARY_KEY").* });
        _ = Inheritance.call(stringBuffer.?, "append", .{ Inheritance.fieldPointer(storeFrontData.?, "NAME").* });
        _ = Inheritance.call(stringBuffer.?, "append", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(self, "sqlStrings").*.?, "END").* });
        return Inheritance.upcast(?*String, Object.toString(Object.of(stringBuffer)));
    }
    

    pub fn createTable(self: *Self) ?*String {
        return Inheritance.upcast(?*String, Inheritance.callSuper(&self.base, "createTable", .{ self.createTableStatement() }));
    }
    

    pub fn dropTable(self: *Self) ?*String {
        return Inheritance.upcast(?*String, Inheritance.receiver(&self.base, "dropTable").dropTable());
    }
};

