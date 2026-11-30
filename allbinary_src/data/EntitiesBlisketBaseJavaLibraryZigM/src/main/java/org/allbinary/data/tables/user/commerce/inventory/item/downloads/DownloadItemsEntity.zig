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
// package org.allbinary.data.tables.user.commerce.inventory.item.downloads

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const HashMap = @import("java/util/HashMap.zig").HashMap;
const BasicArrayList = @import("org/allbinary/util/BasicArrayList.zig").BasicArrayList;
const BasicArrayListD = @import("org/allbinary/util/BasicArrayListD.zig").BasicArrayListD;
const EntryData = @import("org/allbinary/business/entry/EntryData.zig").EntryData;
const InventoryDbInitInfo = @import("org/allbinary/business/init/db/InventoryDbInitInfo.zig").InventoryDbInitInfo;
const BasicItemData = @import("org/allbinary/business/user/commerce/inventory/item/BasicItemData.zig").BasicItemData;
const DownloadItemData = @import("org/allbinary/business/user/commerce/inventory/item/download/DownloadItemData.zig").DownloadItemData;
const DownloadableItem = @import("org/allbinary/business/user/commerce/inventory/item/download/DownloadableItem.zig").DownloadableItem;
const StdUtil = @import("org/allbinary/logic/StdUtil.zig").StdUtil;
const LogUtil = @import("org/allbinary/logic/communication/log/LogUtil.zig").LogUtil;
const AbSqlBean = @import("org/allbinary/logic/communication/sql/AbSqlBean.zig").AbSqlBean;
const StringMaker = @import("org/allbinary/logic/string/StringMaker.zig").StringMaker;
const LogConfigTypeFactory = @import("org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory.zig").LogConfigTypeFactory;
const LogConfigTypes = @import("org/allbinary/logic/communication/log/config/type/LogConfigTypes.zig").LogConfigTypes;
const DownloadItemsEntityInterface = @import("org/allbinary/data/tables/user/commerce/inventory/item/downloads/DownloadItemsEntityInterface.zig").DownloadItemsEntityInterface;
const Exception = @import("java/lang/Exception.zig").Exception;

pub const DownloadItemsEntity = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.data.tables.user.commerce.inventory.item.downloads.DownloadItemsEntity";
    pub const java_interfaces = .{ DownloadItemsEntityInterface };
    base: AbSqlBean = undefined,
    logUtil: ?*LogUtil = null,
    basicItemData: ?*BasicItemData = null,
    tableName: ?*String = null,
    // Implements DownloadItemsEntityInterface

    fn initFields(this: *Self) void {
        this.logUtil = Inheritance.upcast(?*LogUtil, LogUtil.getInstance());
        this.basicItemData = Inheritance.upcast(?*BasicItemData, BasicItemData.getInstance());
        this.tableName = String.literal("downloaditems");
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
    

    pub fn insert(self: *Self, values: ?*BasicArrayList) void {
        { // try
            _ = Inheritance.callSuper(&self.base, "insert", .{ values });
            if (Inheritance.call((jclinit_N66386: { Inheritance.clinit(LogConfigTypes); break :jclinit_N66386 Inheritance.Declaring(LogConfigTypes, "LOGGING").LOGGING; }).?, "contains", .{ Inheritance.fieldPointer(LogConfigTypeFactory.getInstance().?, "SQLLOGGING").* })) {
                _ = Inheritance.call(self.logUtil.?, "putF", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "SUCCESS").*, self, Inheritance.Declaring(Self, "INSERT").INSERT });
            }
        }
        // catch (Exception e):
//             if (Inheritance.call((jclinit_N66516: { Inheritance.clinit(LogConfigTypes); break :jclinit_N66516 Inheritance.Declaring(LogConfigTypes, "LOGGING").LOGGING; }).?, "contains", .{ Inheritance.fieldPointer(LogConfigTypeFactory.getInstance().?, "SQLLOGGING").* })) {
//                 _ = Inheritance.call(self.logUtil.?, "put", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "FAILURE").*, self, Inheritance.Declaring(Self, "INSERT").INSERT, e });
//             }
    }
    

    pub fn delete(self: *Self, value: ?*String) void {
        { // try
            _ = Inheritance.callSuper(&self.base, "deleteWhere", .{ (jclinit_N66722: { Inheritance.clinit(DownloadItemData); break :jclinit_N66722 Inheritance.Declaring(DownloadItemData, "ID").ID; }), value });
            if (Inheritance.call((jclinit_N66759: { Inheritance.clinit(LogConfigTypes); break :jclinit_N66759 Inheritance.Declaring(LogConfigTypes, "LOGGING").LOGGING; }).?, "contains", .{ Inheritance.fieldPointer(LogConfigTypeFactory.getInstance().?, "SQLLOGGING").* })) {
                _ = Inheritance.call(self.logUtil.?, "putF", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "SUCCESS").*, self, Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "delete").* });
            }
        }
        // catch (Exception e):
//             if (Inheritance.call((jclinit_N66900: { Inheritance.clinit(LogConfigTypes); break :jclinit_N66900 Inheritance.Declaring(LogConfigTypes, "LOGGING").LOGGING; }).?, "contains", .{ Inheritance.fieldPointer(LogConfigTypeFactory.getInstance().?, "SQLLOGGING").* })) {
//                 _ = Inheritance.call(self.logUtil.?, "put", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "FAILURE").*, self, Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "delete").*, e });
//             }
    }
    

    pub fn update(self: *Self, updatedValues: ?*HashMap) void {
        _ = Inheritance.callSuper(&self.base, "updateWhere", .{ (jclinit_N67109: { Inheritance.clinit(DownloadItemData); break :jclinit_N67109 Inheritance.Declaring(DownloadItemData, "ID").ID; }), Inheritance.cast(?*String, Inheritance.call(updatedValues.?, "get", .{ (jclinit_N67145: { Inheritance.clinit(DownloadItemData); break :jclinit_N67145 Inheritance.Declaring(DownloadItemData, "ID").ID; }) })), updatedValues });
    }
    

    pub fn getForItem(self: *Self, id: ?*String) ?*BasicArrayList {
        const returnVector: ?*BasicArrayList = Inheritance.upcast(?*BasicArrayList, BasicArrayListD.create());
        const keysAndValues: ?*HashMap = Inheritance.upcast(?*HashMap, Inheritance.receiverOf(StdUtil.getInstance().?, "createHashMap").createHashMap());
        _ = Inheritance.call(keysAndValues.?, "put", .{ Inheritance.fieldPointer(self.basicItemData.?, "ID").*, id });
        const vector: ?*BasicArrayList = Inheritance.upcast(?*BasicArrayList, Inheritance.callSuper(&self.base, "getRows", .{ keysAndValues }));
        const size: i32 = vector.?.size();
        {
            var index: i32 = 0;
            while (index < size) : (index += 1) {
            const hashMap: ?*HashMap = Inheritance.upcast(?*HashMap, Inheritance.cast(?*HashMap, Inheritance.call(vector.?, "get", .{ index })));
            _ = Inheritance.call(returnVector.?, "add", .{ Inheritance.callStatic(DownloadableItem, "create1", .{ hashMap }) });
            }
        }
        if (Inheritance.call((jclinit_N67656: { Inheritance.clinit(LogConfigTypes); break :jclinit_N67656 Inheritance.Declaring(LogConfigTypes, "LOGGING").LOGGING; }).?, "contains", .{ Inheritance.fieldPointer(LogConfigTypeFactory.getInstance().?, "SQLLOGGING").* })) {
            _ = Inheritance.call(self.logUtil.?, "putF", .{ String.plus(String.literal("Found: "), size), self, String.literal("getForItem") });
        }
        return Inheritance.upcast(?*BasicArrayList, returnVector);
    }
    

    pub fn getForItem2(self: *Self, id: ?*String, downloadItemId: ?*String) ?*BasicArrayList {
        const returnVector: ?*BasicArrayList = Inheritance.upcast(?*BasicArrayList, BasicArrayListD.create());
        const keysAndValues: ?*HashMap = Inheritance.upcast(?*HashMap, Inheritance.receiverOf(StdUtil.getInstance().?, "createHashMap").createHashMap());
        _ = Inheritance.call(keysAndValues.?, "put", .{ Inheritance.fieldPointer(self.basicItemData.?, "ID").*, id });
        _ = Inheritance.call(keysAndValues.?, "put", .{ (jclinit_N67977: { Inheritance.clinit(DownloadItemData); break :jclinit_N67977 Inheritance.Declaring(DownloadItemData, "ID").ID; }), downloadItemId });
        const vector: ?*BasicArrayList = Inheritance.upcast(?*BasicArrayList, Inheritance.callSuper(&self.base, "getRows", .{ keysAndValues }));
        const size: i32 = vector.?.size();
        {
            var index: i32 = 0;
            while (index < size) : (index += 1) {
            const hashMap: ?*HashMap = Inheritance.upcast(?*HashMap, Inheritance.cast(?*HashMap, Inheritance.call(vector.?, "get", .{ index })));
            _ = Inheritance.call(returnVector.?, "add", .{ Inheritance.callStatic(DownloadableItem, "create1", .{ hashMap }) });
            }
        }
        if (Inheritance.call((jclinit_N68295: { Inheritance.clinit(LogConfigTypes); break :jclinit_N68295 Inheritance.Declaring(LogConfigTypes, "LOGGING").LOGGING; }).?, "contains", .{ Inheritance.fieldPointer(LogConfigTypeFactory.getInstance().?, "SQLLOGGING").* })) {
            _ = Inheritance.call(self.logUtil.?, "putF", .{ String.plus(String.literal("Found: "), size), self, String.literal("getForItem") });
        }
        return Inheritance.upcast(?*BasicArrayList, returnVector);
    }
    

    pub fn createTableStatement(self: *Self) ?*String {
        const stringBuffer: ?*StringMaker = StringMaker.create();
        _ = Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(stringBuffer.?, "append", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(self, "sqlStrings").*.?, "CREATE_TABLE").* }).?, "append", .{ self.tableName }).?, "append", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(self, "sqlStrings").*.?, "START").* }).?, "append", .{ (jclinit_N68733: { Inheritance.clinit(DownloadItemData); break :jclinit_N68733 Inheritance.Declaring(DownloadItemData, "ID").ID; }) }).?, "append", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(self, "sqlTypeStrings").*.?, "MAX_BIG_INT_UNSIGNED_NOT_NULL").* }).?, "append", .{ Inheritance.fieldPointer(self.basicItemData.?, "ID").* }).?, "append", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(self, "sqlTypeStrings").*.?, "MAX_BIG_INT_UNSIGNED_NOT_NULL").* }).?, "append", .{ Inheritance.fieldPointer(EntryData.getInstance().?, "ENABLE").* }).?, "append", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(self, "sqlTypeStrings").*.?, "MAX_CHAR_COLUMN_NOT_NULL").* }).?, "append", .{ (jclinit_N68870: { Inheritance.clinit(DownloadItemData); break :jclinit_N68870 Inheritance.Declaring(DownloadItemData, "SPECIAL_NAME").SPECIAL_NAME; }) }).?, "append", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(self, "sqlTypeStrings").*.?, "MAX_CHAR_COLUMN_NOT_NULL").* }).?, "append", .{ (jclinit_N68913: { Inheritance.clinit(DownloadItemData); break :jclinit_N68913 Inheritance.Declaring(DownloadItemData, "VERSION").VERSION; }) }).?, "append", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(self, "sqlTypeStrings").*.?, "MAX_CHAR_COLUMN_NOT_NULL").* }).?, "append", .{ (jclinit_N68956: { Inheritance.clinit(DownloadItemData); break :jclinit_N68956 Inheritance.Declaring(DownloadItemData, "CHANGES").CHANGES; }) }).?, "append", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(self, "sqlTypeStrings").*.?, "BLOB_NOT_NULL").* }).?, "append", .{ (jclinit_N68999: { Inheritance.clinit(DownloadItemData); break :jclinit_N68999 Inheritance.Declaring(DownloadItemData, "SYSTEM").SYSTEM; }) }).?, "append", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(self, "sqlTypeStrings").*.?, "MAX_CHAR_COLUMN_NOT_NULL").* }).?, "append", .{ (jclinit_N69042: { Inheritance.clinit(DownloadItemData); break :jclinit_N69042 Inheritance.Declaring(DownloadItemData, "PLATFORM").PLATFORM; }) }).?, "append", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(self, "sqlTypeStrings").*.?, "MAX_CHAR_COLUMN_NOT_NULL").* }).?, "append", .{ (jclinit_N69085: { Inheritance.clinit(DownloadItemData); break :jclinit_N69085 Inheritance.Declaring(DownloadItemData, "LICENSE_FILE").LICENSE_FILE; }) }).?, "append", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(self, "sqlTypeStrings").*.?, "MAX_CHAR_COLUMN_NOT_NULL").* });
        _ = Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(stringBuffer.?, "append", .{ (jclinit_N69245: { Inheritance.clinit(DownloadItemData); break :jclinit_N69245 Inheritance.Declaring(DownloadItemData, "FILE").FILE; }) }).?, "append", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(self, "sqlTypeStrings").*.?, "MAX_CHAR_COLUMN_NOT_NULL").* }).?, "append", .{ (jclinit_N69288: { Inheritance.clinit(DownloadItemData); break :jclinit_N69288 Inheritance.Declaring(DownloadItemData, "SIZE").SIZE; }) }).?, "append", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(self, "sqlTypeStrings").*.?, "MAX_BIG_INT_UNSIGNED_NOT_NULL").* }).?, "append", .{ (jclinit_N69331: { Inheritance.clinit(DownloadItemData); break :jclinit_N69331 Inheritance.Declaring(DownloadItemData, "VALID_TIME").VALID_TIME; }) }).?, "append", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(self, "sqlTypeStrings").*.?, "MAX_BIG_INT_UNSIGNED_NOT_NULL").* }).?, "append", .{ (jclinit_N69374: { Inheritance.clinit(DownloadItemData); break :jclinit_N69374 Inheritance.Declaring(DownloadItemData, "RETRIES").RETRIES; }) }).?, "append", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(self, "sqlTypeStrings").*.?, "MAX_BIG_INT_UNSIGNED_NOT_NULL").* }).?, "append", .{ Inheritance.fieldPointer(EntryData.getInstance().?, "TIMECREATED").* }).?, "append", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(self, "sqlTypeStrings").*.?, "MAX_BIG_INT_UNSIGNED_NOT_NULL").* }).?, "append", .{ Inheritance.fieldPointer(EntryData.getInstance().?, "LASTMODIFIED").* }).?, "append", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(self, "sqlTypeStrings").*.?, "MAX_BIG_INT_UNSIGNED_NOT_NULL").* }).?, "append", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(self, "sqlStrings").*.?, "PRIMARY_KEY").* }).?, "append", .{ (jclinit_N69542: { Inheritance.clinit(DownloadItemData); break :jclinit_N69542 Inheritance.Declaring(DownloadItemData, "ID").ID; }) }).?, "append", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(self, "sqlStrings").*.?, "END").* });
        return Inheritance.upcast(?*String, Object.toString(Object.of(stringBuffer)));
    }
    

    pub fn createTable(self: *Self) ?*String {
        return Inheritance.upcast(?*String, Inheritance.callSuper(&self.base, "createTable", .{ self.createTableStatement() }));
    }
    

    pub fn dropTable(self: *Self) ?*String {
        return Inheritance.upcast(?*String, Inheritance.receiver(&self.base, "dropTable").dropTable());
    }
};

