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
// package org.allbinary.data.tables.user.address

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const Calendar = @import("java/util/Calendar.zig").Calendar;
const HashMap = @import("java/util/HashMap.zig").HashMap;
const BasicArrayList = @import("org/allbinary/util/BasicArrayList.zig").BasicArrayList;
const BasicArrayListD = @import("org/allbinary/util/BasicArrayListD.zig").BasicArrayListD;
const EntryData = @import("org/allbinary/business/entry/EntryData.zig").EntryData;
const UserDbInitInfo = @import("org/allbinary/business/init/db/UserDbInitInfo.zig").UserDbInitInfo;
const UserData = @import("org/allbinary/business/user/UserData.zig").UserData;
const StreetAddress = @import("org/allbinary/business/user/address/StreetAddress.zig").StreetAddress;
const StreetAddressData = @import("org/allbinary/business/user/address/StreetAddressData.zig").StreetAddressData;
const TableDataFactory = @import("org/allbinary/data/tables/TableDataFactory.zig").TableDataFactory;
const StdUtil = @import("org/allbinary/logic/StdUtil.zig").StdUtil;
const LogUtil = @import("org/allbinary/logic/communication/log/LogUtil.zig").LogUtil;
const AbSqlBean = @import("org/allbinary/logic/communication/sql/AbSqlBean.zig").AbSqlBean;
const StringMaker = @import("org/allbinary/logic/string/StringMaker.zig").StringMaker;
const StringUtil = @import("org/allbinary/logic/string/StringUtil.zig").StringUtil;
const LogConfigTypeFactory = @import("org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory.zig").LogConfigTypeFactory;
const LogConfigTypes = @import("org/allbinary/logic/communication/log/config/type/LogConfigTypes.zig").LogConfigTypes;
const StreetAddressesEntityInterface = @import("org/allbinary/data/tables/user/address/StreetAddressesEntityInterface.zig").StreetAddressesEntityInterface;
const Integer = @import("java/lang/Integer.zig").Integer;
const Long = @import("java/lang/Long.zig").Long;
const Exception = @import("java/lang/Exception.zig").Exception;

pub const StreetAddressesEntity = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.data.tables.user.address.StreetAddressesEntity";
    pub const java_interfaces = .{ StreetAddressesEntityInterface };
    base: AbSqlBean = undefined,
    logUtil: ?*LogUtil = null,
    userName: ?*String = null,
    // Implements StreetAddressesEntityInterface

    fn initFields(this: *Self) void {
        this.logUtil = Inheritance.upcast(?*LogUtil, LogUtil.getInstance());
        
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
        Inheritance.bindOverrides(this);
    }
    

    pub fn create1(userName: ?*String) *Self {
        const this = allocator.create(Self) catch unreachable;
        this.* = .{};
        Inheritance.setDynamic(this);
        this.jinit1(userName);
        return this;
    }

    pub fn jinit1(this: *Self, userName: ?*String) void {
        _ = &this;
        Inheritance.construct(&this.base, "create1", .{ UserDbInitInfo.create() });
        this.initFields();
        this.userName = userName;
        Inheritance.bindOverrides(this);
    }
    

    pub fn remove(self: *Self, index: ?*Integer) void {
        { // try
            const whereHashMap: ?*HashMap = Inheritance.upcast(?*HashMap, Inheritance.receiverOf(StdUtil.getInstance().?, "createHashMap").createHashMap());
            _ = Inheritance.call(whereHashMap.?, "put", .{ (jclinit_N66444: { Inheritance.clinit(UserData); break :jclinit_N66444 Inheritance.Declaring(UserData, "USERNAME").USERNAME; }), self.userName });
            _ = Inheritance.call(whereHashMap.?, "put", .{ (jclinit_N66494: { Inheritance.clinit(StreetAddressData); break :jclinit_N66494 Inheritance.Declaring(StreetAddressData, "ID").ID; }), Inheritance.cast(?*String, String.valueOf(index.?)) });
            _ = Inheritance.callSuper(&self.base, "deleteWhere", .{ whereHashMap });
            if (Inheritance.call((jclinit_N66577: { Inheritance.clinit(LogConfigTypes); break :jclinit_N66577 Inheritance.Declaring(LogConfigTypes, "LOGGING").LOGGING; }).?, "contains", .{ Inheritance.fieldPointer(LogConfigTypeFactory.getInstance().?, "SQLLOGGING").* })) {
                _ = Inheritance.call(self.logUtil.?, "putF", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "SUCCESS").*, self, String.literal("remove") });
            }
        }
        // catch (Exception e):
//             if (Inheritance.call((jclinit_N66703: { Inheritance.clinit(LogConfigTypes); break :jclinit_N66703 Inheritance.Declaring(LogConfigTypes, "LOGGING").LOGGING; }).?, "contains", .{ Inheritance.fieldPointer(LogConfigTypeFactory.getInstance().?, "SQLLOGGING").* })) {
//                 _ = Inheritance.call(self.logUtil.?, "put", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "FAILURE").*, self, String.literal("remove"), e });
//             }
    }
    

    pub fn add(self: *Self, address: ?*StreetAddress) void {
        _ = Inheritance.call(self, "add", .{ address, Inheritance.fieldPointer(TableDataFactory.getInstance().?, "INTEGER_MAX_VALUE_STRING").* });
    }
    

    pub fn add2(self: *Self, address: ?*StreetAddress, index: ?*String) void {
        { // try
            const values: ?*BasicArrayList = Inheritance.upcast(?*BasicArrayList, BasicArrayListD.create());
            _ = Inheritance.call(values.?, "add", .{ index });
            _ = Inheritance.call(values.?, "add", .{ self.userName });
            _ = Inheritance.call(values.?, "add", .{ Inheritance.fieldPointer(StringUtil.getInstance().?, "EMPTY_STRING").* });
            _ = Inheritance.call(values.?, "add", .{ address.?.getName() });
            _ = Inheritance.call(values.?, "add", .{ address.?.getStreet() });
            _ = Inheritance.call(values.?, "add", .{ address.?.getCity() });
            _ = Inheritance.call(values.?, "add", .{ address.?.getState() });
            _ = Inheritance.call(values.?, "add", .{ address.?.getCode() });
            _ = Inheritance.call(values.?, "add", .{ address.?.getCountry() });
            const calendar: ?*Calendar = Inheritance.upcast(?*Calendar, Calendar.getInstance());
            const time: ?*String = Inheritance.callStatic(String, "create1", .{ String.valueOf(Inheritance.callStatic(Long, "create1", .{ calendar.?.getTimeInMillis() })) });
            _ = Inheritance.call(values.?, "add", .{ time });
            _ = Inheritance.callSuper(&self.base, "insert", .{ values });
            _ = Inheritance.call(self, "setDefault", .{ self.getLastId() });
            if (Inheritance.call((jclinit_N67587: { Inheritance.clinit(LogConfigTypes); break :jclinit_N67587 Inheritance.Declaring(LogConfigTypes, "LOGGING").LOGGING; }).?, "contains", .{ Inheritance.fieldPointer(LogConfigTypeFactory.getInstance().?, "SQLLOGGING").* })) {
                _ = Inheritance.call(self.logUtil.?, "putF", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "SUCCESS").*, self, String.literal("add") });
            }
        }
        // catch (Exception e):
//             if (Inheritance.call((jclinit_N67713: { Inheritance.clinit(LogConfigTypes); break :jclinit_N67713 Inheritance.Declaring(LogConfigTypes, "LOGGING").LOGGING; }).?, "contains", .{ Inheritance.fieldPointer(LogConfigTypeFactory.getInstance().?, "SQLLOGGING").* })) {
//                 _ = Inheritance.call(self.logUtil.?, "put", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "FAILURE").*, self, String.literal("add"), e });
//             }
    }
    

    pub fn update(self: *Self, address: ?*StreetAddress) void {
        { // try
            const addressHashMap: ?*HashMap = Inheritance.upcast(?*HashMap, address.?.toHashMap());
            const whereKeyValuePairs: ?*HashMap = Inheritance.upcast(?*HashMap, Inheritance.receiverOf(StdUtil.getInstance().?, "createHashMap").createHashMap());
            _ = Inheritance.call(whereKeyValuePairs.?, "put", .{ (jclinit_N68035: { Inheritance.clinit(StreetAddressData); break :jclinit_N68035 Inheritance.Declaring(StreetAddressData, "ID").ID; }), address.?.getId() });
            _ = Inheritance.call(whereKeyValuePairs.?, "put", .{ (jclinit_N68090: { Inheritance.clinit(UserData); break :jclinit_N68090 Inheritance.Declaring(UserData, "USERNAME").USERNAME; }), self.userName });
            _ = Inheritance.callSuper(&self.base, "updateWhere", .{ whereKeyValuePairs, addressHashMap });
            _ = Inheritance.call(self, "setDefault", .{ address.?.getId() });
            if (Inheritance.call((jclinit_N68198: { Inheritance.clinit(LogConfigTypes); break :jclinit_N68198 Inheritance.Declaring(LogConfigTypes, "LOGGING").LOGGING; }).?, "contains", .{ Inheritance.fieldPointer(LogConfigTypeFactory.getInstance().?, "SQLLOGGING").* })) {
                _ = Inheritance.call(self.logUtil.?, "putF", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "SUCCESS").*, self, String.literal("update") });
            }
        }
        // catch (Exception e):
//             if (Inheritance.call((jclinit_N68324: { Inheritance.clinit(LogConfigTypes); break :jclinit_N68324 Inheritance.Declaring(LogConfigTypes, "LOGGING").LOGGING; }).?, "contains", .{ Inheritance.fieldPointer(LogConfigTypeFactory.getInstance().?, "SQLLOGGING").* })) {
//                 _ = Inheritance.call(self.logUtil.?, "put", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "FAILURE").*, self, String.literal("add"), e });
//             }
    }
    

    pub fn getLastId(self: *Self) ?*String {
        return Inheritance.upcast(?*String, Inheritance.callSuper(&self.base, "getLargestIntegerInColumnWhere", .{ (jclinit_N68518: { Inheritance.clinit(StreetAddressData); break :jclinit_N68518 Inheritance.Declaring(StreetAddressData, "ID").ID; }), (jclinit_N68534: { Inheritance.clinit(UserData); break :jclinit_N68534 Inheritance.Declaring(UserData, "USERNAME").USERNAME; }), self.userName }));
    }
    

    pub fn get(self: *Self) ?*BasicArrayList {
        { // try
            const streetAddressVector: ?*BasicArrayList = Inheritance.upcast(?*BasicArrayList, BasicArrayListD.create());
            const keyAndValue: ?*HashMap = Inheritance.upcast(?*HashMap, Inheritance.receiverOf(StdUtil.getInstance().?, "createHashMap").createHashMap());
            _ = Inheritance.call(keyAndValue.?, "put", .{ (jclinit_N68709: { Inheritance.clinit(UserData); break :jclinit_N68709 Inheritance.Declaring(UserData, "USERNAME").USERNAME; }), self.userName });
            const addressList: ?*BasicArrayList = Inheritance.upcast(?*BasicArrayList, Inheritance.callSuper(&self.base, "getRows", .{ keyAndValue }));
            const size: i32 = addressList.?.size();
            {
                var index: i32 = 0;
                while (index < size) : (index += 1) {
                const addressHashMap: ?*HashMap = Inheritance.upcast(?*HashMap, Inheritance.cast(?*HashMap, Inheritance.call(addressList.?, "get", .{ index })));
                const streetAddress: ?*StreetAddress = Inheritance.callStatic(StreetAddress, "create1", .{ addressHashMap });
                if (!Object.isNull(streetAddress)) {
                    _ = Inheritance.call(streetAddressVector.?, "add", .{ streetAddress });
                }
                }
            }
            return Inheritance.upcast(?*BasicArrayList, streetAddressVector);
        }
        // catch (Exception e):
//             if (Inheritance.call((jclinit_N69116: { Inheritance.clinit(LogConfigTypes); break :jclinit_N69116 Inheritance.Declaring(LogConfigTypes, "LOGGING").LOGGING; }).?, "contains", .{ Inheritance.fieldPointer(LogConfigTypeFactory.getInstance().?, "SQLLOGGING").* })) {
//                 _ = Inheritance.call(self.logUtil.?, "put", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "FAILURE").*, self, Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "GET").*, e });
//             }
//             return null;
    }
    

    pub fn get1(self: *Self, index: ?*Integer) ?*StreetAddress {
        { // try
            const keyAndValue: ?*HashMap = Inheritance.upcast(?*HashMap, Inheritance.receiverOf(StdUtil.getInstance().?, "createHashMap").createHashMap());
            _ = Inheritance.call(keyAndValue.?, "put", .{ (jclinit_N69389: { Inheritance.clinit(UserData); break :jclinit_N69389 Inheritance.Declaring(UserData, "USERNAME").USERNAME; }), self.userName });
            _ = Inheritance.call(keyAndValue.?, "put", .{ (jclinit_N69439: { Inheritance.clinit(StreetAddressData); break :jclinit_N69439 Inheritance.Declaring(StreetAddressData, "ID").ID; }), String.valueOf(index.?) });
            const addressHashMap: ?*HashMap = Inheritance.upcast(?*HashMap, Inheritance.callSuper(&self.base, "getRow", .{ keyAndValue }));
            if (!Object.isNull(addressHashMap)) {
                return Inheritance.callStatic(StreetAddress, "create1", .{ addressHashMap });
            } else {
                return null;
            }
        }
        // catch (Exception e):
//             if (Inheritance.call((jclinit_N69613: { Inheritance.clinit(LogConfigTypes); break :jclinit_N69613 Inheritance.Declaring(LogConfigTypes, "LOGGING").LOGGING; }).?, "contains", .{ Inheritance.fieldPointer(LogConfigTypeFactory.getInstance().?, "SQLLOGGING").* })) {
//                 _ = Inheritance.call(self.logUtil.?, "put", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "FAILURE").*, self, Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "GET").*, e });
//             }
//             return null;
    }
    

    pub fn getDefault(self: *Self) ?*StreetAddress {
        { // try
            var addressHashMap: ?*HashMap = Inheritance.upcast(?*HashMap, Inheritance.receiverOf(StdUtil.getInstance().?, "createHashMap").createHashMap());
            const updateKeyAndValue: ?*HashMap = Inheritance.upcast(?*HashMap, Inheritance.receiverOf(StdUtil.getInstance().?, "createHashMap").createHashMap());
            _ = Inheritance.call(updateKeyAndValue.?, "put", .{ (jclinit_N69949: { Inheritance.clinit(StreetAddressData); break :jclinit_N69949 Inheritance.Declaring(StreetAddressData, "DEFAULT").DEFAULT; }), (jclinit_N69965: { Inheritance.clinit(StreetAddressData); break :jclinit_N69965 Inheritance.Declaring(StreetAddressData, "DEFAULT").DEFAULT; }) });
            _ = Inheritance.call(updateKeyAndValue.?, "put", .{ (jclinit_N70004: { Inheritance.clinit(UserData); break :jclinit_N70004 Inheritance.Declaring(UserData, "USERNAME").USERNAME; }), self.userName });
            addressHashMap = Inheritance.upcast(@TypeOf(addressHashMap), Inheritance.callSuper(&self.base, "getRow", .{ updateKeyAndValue }));
            if (!Object.isNull(addressHashMap)) {
                const streetAddress: ?*StreetAddress = Inheritance.callStatic(StreetAddress, "create1", .{ addressHashMap });
                if (Inheritance.call((jclinit_N70270: { Inheritance.clinit(LogConfigTypes); break :jclinit_N70270 Inheritance.Declaring(LogConfigTypes, "LOGGING").LOGGING; }).?, "contains", .{ Inheritance.fieldPointer(LogConfigTypeFactory.getInstance().?, "SQLLOGGING").* })) {
                    _ = Inheritance.call(self.logUtil.?, "putF", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "SUCCESS").*, self, String.literal("getDefault") });
                }
                return Inheritance.upcast(?*StreetAddress, streetAddress);
            } else {
                if (Inheritance.call((jclinit_N70107: { Inheritance.clinit(LogConfigTypes); break :jclinit_N70107 Inheritance.Declaring(LogConfigTypes, "LOGGING").LOGGING; }).?, "contains", .{ Inheritance.fieldPointer(LogConfigTypeFactory.getInstance().?, "SQLLOGGING").* })) {
                    _ = Inheritance.call(self.logUtil.?, "putF", .{ String.literal("No Default Address Found"), self, String.literal("getDefault") });
                }
                return null;
            }
        }
        // catch (Exception e):
//             if (Inheritance.call((jclinit_N70411: { Inheritance.clinit(LogConfigTypes); break :jclinit_N70411 Inheritance.Declaring(LogConfigTypes, "LOGGING").LOGGING; }).?, "contains", .{ Inheritance.fieldPointer(LogConfigTypeFactory.getInstance().?, "SQLLOGGING").* })) {
//                 _ = Inheritance.call(self.logUtil.?, "put", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "FAILURE").*, self, String.literal("getDefault"), e });
//             }
//             return null;
    }
    

    pub fn setDefault(self: *Self, value: ?*String) void {
        { // try
            const updateKeyAndValue: ?*HashMap = Inheritance.upcast(?*HashMap, Inheritance.receiverOf(StdUtil.getInstance().?, "createHashMap").createHashMap());
            const whereKeyAndValue: ?*HashMap = Inheritance.upcast(?*HashMap, Inheritance.receiverOf(StdUtil.getInstance().?, "createHashMap").createHashMap());
            _ = Inheritance.call(whereKeyAndValue.?, "put", .{ (jclinit_N70712: { Inheritance.clinit(UserData); break :jclinit_N70712 Inheritance.Declaring(UserData, "USERNAME").USERNAME; }), self.userName });
            const streetAddress: ?*StreetAddress = Inheritance.upcast(?*StreetAddress, self.getDefault());
            if (!Object.isNull(streetAddress)) {
                _ = Inheritance.call(updateKeyAndValue.?, "put", .{ (jclinit_N70828: { Inheritance.clinit(StreetAddressData); break :jclinit_N70828 Inheritance.Declaring(StreetAddressData, "DEFAULT").DEFAULT; }), Inheritance.fieldPointer(StringUtil.getInstance().?, "EMPTY_STRING").* });
                _ = Inheritance.call(whereKeyAndValue.?, "put", .{ (jclinit_N70891: { Inheritance.clinit(StreetAddressData); break :jclinit_N70891 Inheritance.Declaring(StreetAddressData, "ID").ID; }), streetAddress.?.getId() });
                _ = Inheritance.callSuper(&self.base, "updateWhere", .{ whereKeyAndValue, updateKeyAndValue });
            }
            _ = Inheritance.call(whereKeyAndValue.?, "put", .{ (jclinit_N70983: { Inheritance.clinit(StreetAddressData); break :jclinit_N70983 Inheritance.Declaring(StreetAddressData, "ID").ID; }), value });
            _ = Inheritance.call(updateKeyAndValue.?, "put", .{ (jclinit_N71034: { Inheritance.clinit(StreetAddressData); break :jclinit_N71034 Inheritance.Declaring(StreetAddressData, "DEFAULT").DEFAULT; }), (jclinit_N71050: { Inheritance.clinit(StreetAddressData); break :jclinit_N71050 Inheritance.Declaring(StreetAddressData, "DEFAULT").DEFAULT; }) });
            _ = Inheritance.callSuper(&self.base, "updateWhere", .{ whereKeyAndValue, updateKeyAndValue });
            if (Inheritance.call((jclinit_N71113: { Inheritance.clinit(LogConfigTypes); break :jclinit_N71113 Inheritance.Declaring(LogConfigTypes, "LOGGING").LOGGING; }).?, "contains", .{ Inheritance.fieldPointer(LogConfigTypeFactory.getInstance().?, "SQLLOGGING").* })) {
                _ = Inheritance.call(self.logUtil.?, "putF", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "SUCCESS").*, self, String.literal("setDefault") });
            }
        }
        // catch (Exception e):
//             if (Inheritance.call((jclinit_N71239: { Inheritance.clinit(LogConfigTypes); break :jclinit_N71239 Inheritance.Declaring(LogConfigTypes, "LOGGING").LOGGING; }).?, "contains", .{ Inheritance.fieldPointer(LogConfigTypeFactory.getInstance().?, "SQLLOGGING").* })) {
//                 _ = Inheritance.call(self.logUtil.?, "put", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "FAILURE").*, self, String.literal("setShippingAddress"), e });
//             }
    }
    

    pub fn getUserName(self: *Self) ?*String {
        return Inheritance.upcast(?*String, self.userName);
    }
    

    pub fn createTableStatement(self: *Self) ?*String {
        const stringBuffer: ?*StringMaker = StringMaker.create();
        _ = Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(stringBuffer.?, "append", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(self, "sqlStrings").*.?, "CREATE_TABLE").* }).?, "append", .{ Inheritance.receiver(self, "getTableName").getTableName() }).?, "append", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(self, "sqlStrings").*.?, "START").* }).?, "append", .{ (jclinit_N71758: { Inheritance.clinit(StreetAddressData); break :jclinit_N71758 Inheritance.Declaring(StreetAddressData, "ID").ID; }) }).?, "append", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(self, "sqlTypeStrings").*.?, "MAX_BIG_INT_UNSIGNED_AUTO_INCREMENT_NOT_NULL").* }).?, "append", .{ (jclinit_N71801: { Inheritance.clinit(UserData); break :jclinit_N71801 Inheritance.Declaring(UserData, "USERNAME").USERNAME; }) }).?, "append", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(self, "sqlTypeStrings").*.?, "MAX_CHAR_COLUMN_NOT_NULL").* }).?, "append", .{ (jclinit_N71844: { Inheritance.clinit(StreetAddressData); break :jclinit_N71844 Inheritance.Declaring(StreetAddressData, "DEFAULT").DEFAULT; }) }).?, "append", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(self, "sqlTypeStrings").*.?, "MAX_CHAR_COLUMN_NOT_NULL").* }).?, "append", .{ (jclinit_N71887: { Inheritance.clinit(StreetAddressData); break :jclinit_N71887 Inheritance.Declaring(StreetAddressData, "NAME").NAME; }) }).?, "append", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(self, "sqlTypeStrings").*.?, "MAX_CHAR_COLUMN_NOT_NULL").* }).?, "append", .{ (jclinit_N71930: { Inheritance.clinit(StreetAddressData); break :jclinit_N71930 Inheritance.Declaring(StreetAddressData, "STREET").STREET; }) }).?, "append", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(self, "sqlTypeStrings").*.?, "MAX_CHAR_COLUMN").* }).?, "append", .{ (jclinit_N71973: { Inheritance.clinit(StreetAddressData); break :jclinit_N71973 Inheritance.Declaring(StreetAddressData, "CITY").CITY; }) }).?, "append", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(self, "sqlTypeStrings").*.?, "MAX_CHAR_COLUMN").* }).?, "append", .{ (jclinit_N72016: { Inheritance.clinit(StreetAddressData); break :jclinit_N72016 Inheritance.Declaring(StreetAddressData, "STATE").STATE; }) }).?, "append", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(self, "sqlTypeStrings").*.?, "MAX_CHAR_COLUMN").* }).?, "append", .{ (jclinit_N72059: { Inheritance.clinit(StreetAddressData); break :jclinit_N72059 Inheritance.Declaring(StreetAddressData, "CODE").CODE; }) }).?, "append", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(self, "sqlTypeStrings").*.?, "MAX_CHAR_COLUMN").* }).?, "append", .{ (jclinit_N72102: { Inheritance.clinit(StreetAddressData); break :jclinit_N72102 Inheritance.Declaring(StreetAddressData, "COUNTRY").COUNTRY; }) }).?, "append", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(self, "sqlTypeStrings").*.?, "MAX_CHAR_COLUMN").* }).?, "append", .{ Inheritance.fieldPointer(EntryData.getInstance().?, "TIMECREATED").* }).?, "append", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(self, "sqlTypeStrings").*.?, "MAX_BIG_INT_UNSIGNED_NOT_NULL").* }).?, "append", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(self, "sqlStrings").*.?, "PRIMARY_KEY").* }).?, "append", .{ (jclinit_N72219: { Inheritance.clinit(StreetAddressData); break :jclinit_N72219 Inheritance.Declaring(StreetAddressData, "ID").ID; }) }).?, "append", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(self, "sqlStrings").*.?, "END").* });
        return Inheritance.upcast(?*String, Object.toString(Object.of(stringBuffer)));
    }
    

    pub fn createTable(self: *Self) ?*String {
        return Inheritance.upcast(?*String, Inheritance.callSuper(&self.base, "createTable", .{ self.createTableStatement() }));
    }
    

    pub fn drop(self: *Self) ?*String {
        return Inheritance.upcast(?*String, Inheritance.receiver(&self.base, "dropTable").dropTable());
    }
    

    pub fn dropTable(self: *Self) ?*String {
        return Inheritance.upcast(?*String, Inheritance.receiver(&self.base, "dropTable").dropTable());
    }
};

