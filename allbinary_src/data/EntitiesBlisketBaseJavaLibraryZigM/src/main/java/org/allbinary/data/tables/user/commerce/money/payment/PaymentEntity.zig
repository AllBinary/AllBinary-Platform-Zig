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
// package org.allbinary.data.tables.user.commerce.money.payment

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const Calendar = @import("java/util/Calendar.zig").Calendar;
const HashMap = @import("java/util/HashMap.zig").HashMap;
const Random = @import("java/util/Random.zig").Random;
const BasicArrayList = @import("org/allbinary/util/BasicArrayList.zig").BasicArrayList;
const BasicArrayListD = @import("org/allbinary/util/BasicArrayListD.zig").BasicArrayListD;
const EntryData = @import("org/allbinary/business/entry/EntryData.zig").EntryData;
const UserDbInitInfo = @import("org/allbinary/business/init/db/UserDbInitInfo.zig").UserDbInitInfo;
const UserData = @import("org/allbinary/business/user/UserData.zig").UserData;
const Payment = @import("org/allbinary/business/user/commerce/money/payment/Payment.zig").Payment;
const PaymentData = @import("org/allbinary/business/user/commerce/money/payment/PaymentData.zig").PaymentData;
const PaymentInterface = @import("org/allbinary/business/user/commerce/money/payment/PaymentInterface.zig").PaymentInterface;
const PaymentIdGenerator = @import("org/allbinary/data/generator/PaymentIdGenerator.zig").PaymentIdGenerator;
const StdUtil = @import("org/allbinary/logic/StdUtil.zig").StdUtil;
const LogUtil = @import("org/allbinary/logic/communication/log/LogUtil.zig").LogUtil;
const AbSqlBean = @import("org/allbinary/logic/communication/sql/AbSqlBean.zig").AbSqlBean;
const SuperCrypt = @import("org/allbinary/logic/control/crypt/SuperCrypt.zig").SuperCrypt;
const StringMaker = @import("org/allbinary/logic/string/StringMaker.zig").StringMaker;
const StringUtil = @import("org/allbinary/logic/string/StringUtil.zig").StringUtil;
const LogConfigTypeFactory = @import("org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory.zig").LogConfigTypeFactory;
const LogConfigTypes = @import("org/allbinary/logic/communication/log/config/type/LogConfigTypes.zig").LogConfigTypes;
const PaymentEntityInterface = @import("org/allbinary/data/tables/user/commerce/money/payment/PaymentEntityInterface.zig").PaymentEntityInterface;
const Integer = @import("java/lang/Integer.zig").Integer;
const Long = @import("java/lang/Long.zig").Long;
const Exception = @import("java/lang/Exception.zig").Exception;

pub const PaymentEntity = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.data.tables.user.commerce.money.payment.PaymentEntity";
    pub const java_interfaces = .{ PaymentEntityInterface };
    base: AbSqlBean = undefined,
    logUtil: ?*LogUtil = null,
    tableName: ?*String = null,
    // Implements PaymentEntityInterface

    fn initFields(this: *Self) void {
        this.logUtil = Inheritance.upcast(?*LogUtil, LogUtil.getInstance());
        this.tableName = String.literal("payment");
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
    

    pub fn getLastId(self: *Self, userName: ?*String) ?*String {
        return Inheritance.upcast(?*String, Inheritance.callSuper(&self.base, "getLargestIntegerInColumnWhere", .{ (jclinit_N66457: { Inheritance.clinit(PaymentData); break :jclinit_N66457 Inheritance.Declaring(PaymentData, "ID").ID; }), (jclinit_N66473: { Inheritance.clinit(UserData); break :jclinit_N66473 Inheritance.Declaring(UserData, "USERNAME").USERNAME; }), userName }));
    }
    

    pub fn setDefault(self: *Self, userName: ?*String, index: ?*Integer) void {
        { // try
            const updateKeyAndValue: ?*HashMap = Inheritance.upcast(?*HashMap, Inheritance.receiverOf(StdUtil.getInstance().?, "createHashMap").createHashMap());
            const whereKeyAndValue: ?*HashMap = Inheritance.upcast(?*HashMap, Inheritance.receiverOf(StdUtil.getInstance().?, "createHashMap").createHashMap());
            _ = Inheritance.call(whereKeyAndValue.?, "put", .{ (jclinit_N66680: { Inheritance.clinit(UserData); break :jclinit_N66680 Inheritance.Declaring(UserData, "USERNAME").USERNAME; }), userName });
            const paymentInterface: ?*PaymentInterface = Inheritance.upcast(?*PaymentInterface, Inheritance.call(self, "getDefault", .{ userName }));
            if (!Object.isNull(paymentInterface)) {
                _ = Inheritance.call(updateKeyAndValue.?, "put", .{ Inheritance.fieldPointer(EntryData.getInstance().?, "DEFAULT").*, Inheritance.fieldPointer(StringUtil.getInstance().?, "EMPTY_STRING").* });
                _ = Inheritance.call(whereKeyAndValue.?, "put", .{ (jclinit_N66875: { Inheritance.clinit(PaymentData); break :jclinit_N66875 Inheritance.Declaring(PaymentData, "ID").ID; }), paymentInterface.?.getId() });
                _ = Inheritance.callSuper(&self.base, "updateWhere", .{ whereKeyAndValue, updateKeyAndValue });
            }
            _ = Inheritance.call(updateKeyAndValue.?, "put", .{ Inheritance.fieldPointer(EntryData.getInstance().?, "DEFAULT").*, Inheritance.fieldPointer(EntryData.getInstance().?, "DEFAULT").* });
            _ = Inheritance.call(whereKeyAndValue.?, "put", .{ (jclinit_N67038: { Inheritance.clinit(PaymentData); break :jclinit_N67038 Inheritance.Declaring(PaymentData, "ID").ID; }), String.valueOf(index.?) });
            _ = Inheritance.callSuper(&self.base, "updateWhere", .{ whereKeyAndValue, updateKeyAndValue });
            if (Inheritance.call((jclinit_N67117: { Inheritance.clinit(LogConfigTypes); break :jclinit_N67117 Inheritance.Declaring(LogConfigTypes, "LOGGING").LOGGING; }).?, "contains", .{ Inheritance.fieldPointer(LogConfigTypeFactory.getInstance().?, "SQLLOGGING").* })) {
                _ = Inheritance.call(self.logUtil.?, "putF", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "SUCCESS").*, self, String.literal("setDefault") });
            }
        }
        // catch (Exception e):
//             if (Inheritance.call((jclinit_N67243: { Inheritance.clinit(LogConfigTypes); break :jclinit_N67243 Inheritance.Declaring(LogConfigTypes, "LOGGING").LOGGING; }).?, "contains", .{ Inheritance.fieldPointer(LogConfigTypeFactory.getInstance().?, "SQLLOGGING").* })) {
//                 _ = Inheritance.call(self.logUtil.?, "put", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "FAILURE").*, self, String.literal("setDefault"), e });
//             }
    }
    

    pub fn get(self: *Self, userName: ?*String) ?*BasicArrayList {
        { // try
            const paymentVector: ?*BasicArrayList = Inheritance.upcast(?*BasicArrayList, BasicArrayListD.create());
            const keyAndValue: ?*HashMap = Inheritance.upcast(?*HashMap, Inheritance.receiverOf(StdUtil.getInstance().?, "createHashMap").createHashMap());
            _ = Inheritance.call(keyAndValue.?, "put", .{ (jclinit_N67557: { Inheritance.clinit(UserData); break :jclinit_N67557 Inheritance.Declaring(UserData, "USERNAME").USERNAME; }), userName });
            const paymentList: ?*BasicArrayList = Inheritance.upcast(?*BasicArrayList, Inheritance.callSuper(&self.base, "getRows", .{ keyAndValue }));
            const size: i32 = paymentList.?.size();
            {
                var index: i32 = 0;
                while (index < size) : (index += 1) {
                const paymentHashMap: ?*HashMap = Inheritance.upcast(?*HashMap, Inheritance.cast(?*HashMap, Inheritance.call(paymentList.?, "get", .{ index })));
                const payment: ?*Payment = Inheritance.callStatic(Payment, "create1", .{ paymentHashMap });
                if (!Object.isNull(payment)) {
                    _ = Inheritance.call(paymentVector.?, "add", .{ payment });
                }
                }
            }
            return Inheritance.upcast(?*BasicArrayList, paymentVector);
        }
        // catch (Exception e):
//             if (Inheritance.call((jclinit_N67961: { Inheritance.clinit(LogConfigTypes); break :jclinit_N67961 Inheritance.Declaring(LogConfigTypes, "LOGGING").LOGGING; }).?, "contains", .{ Inheritance.fieldPointer(LogConfigTypeFactory.getInstance().?, "SQLLOGGING").* })) {
//                 _ = Inheritance.call(self.logUtil.?, "put", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "FAILURE").*, self, Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "GET").*, e });
//             }
//             return null;
    }
    

    pub fn getDefault(self: *Self, userName: ?*String) ?*PaymentInterface {
        { // try
            var paymentHashMap: ?*HashMap = Inheritance.upcast(?*HashMap, Inheritance.receiverOf(StdUtil.getInstance().?, "createHashMap").createHashMap());
            const updateKeyAndValue: ?*HashMap = Inheritance.upcast(?*HashMap, Inheritance.receiverOf(StdUtil.getInstance().?, "createHashMap").createHashMap());
            _ = Inheritance.call(updateKeyAndValue.?, "put", .{ Inheritance.fieldPointer(EntryData.getInstance().?, "DEFAULT").*, Inheritance.fieldPointer(EntryData.getInstance().?, "DEFAULT").* });
            _ = Inheritance.call(updateKeyAndValue.?, "put", .{ (jclinit_N68368: { Inheritance.clinit(UserData); break :jclinit_N68368 Inheritance.Declaring(UserData, "USERNAME").USERNAME; }), userName });
            paymentHashMap = Inheritance.upcast(@TypeOf(paymentHashMap), Inheritance.callSuper(&self.base, "getRow", .{ updateKeyAndValue }));
            if (!Object.isNull(paymentHashMap)) {
                const payment: ?*Payment = Inheritance.callStatic(Payment, "create1", .{ paymentHashMap });
                if (Inheritance.call((jclinit_N68532: { Inheritance.clinit(LogConfigTypes); break :jclinit_N68532 Inheritance.Declaring(LogConfigTypes, "LOGGING").LOGGING; }).?, "contains", .{ Inheritance.fieldPointer(LogConfigTypeFactory.getInstance().?, "SQLLOGGING").* })) {
                    _ = Inheritance.call(self.logUtil.?, "putF", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "SUCCESS").*, self, String.literal("getDefault") });
                }
                return Inheritance.upcast(?*PaymentInterface, Inheritance.upcast(?*PaymentInterface, Inheritance.cast(?*PaymentInterface, payment)));
            } else {
                return null;
            }
        }
        // catch (Exception e):
//             if (Inheritance.call((jclinit_N68685: { Inheritance.clinit(LogConfigTypes); break :jclinit_N68685 Inheritance.Declaring(LogConfigTypes, "LOGGING").LOGGING; }).?, "contains", .{ Inheritance.fieldPointer(LogConfigTypeFactory.getInstance().?, "SQLLOGGING").* })) {
//                 _ = Inheritance.call(self.logUtil.?, "put", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "FAILURE").*, self, String.literal("getDefault"), e });
//             }
//             return null;
    }
    

    pub fn remove(self: *Self, userName: ?*String, index: ?*Integer) void {
        { // try
            const whereHashMap: ?*HashMap = Inheritance.upcast(?*HashMap, Inheritance.receiverOf(StdUtil.getInstance().?, "createHashMap").createHashMap());
            _ = Inheritance.call(whereHashMap.?, "put", .{ (jclinit_N68955: { Inheritance.clinit(UserData); break :jclinit_N68955 Inheritance.Declaring(UserData, "USERNAME").USERNAME; }), userName });
            _ = Inheritance.call(whereHashMap.?, "put", .{ (jclinit_N69002: { Inheritance.clinit(PaymentData); break :jclinit_N69002 Inheritance.Declaring(PaymentData, "ID").ID; }), Inheritance.cast(?*String, String.valueOf(index.?)) });
            _ = Inheritance.callSuper(&self.base, "deleteWhere", .{ whereHashMap });
            if (Inheritance.call((jclinit_N69085: { Inheritance.clinit(LogConfigTypes); break :jclinit_N69085 Inheritance.Declaring(LogConfigTypes, "LOGGING").LOGGING; }).?, "contains", .{ Inheritance.fieldPointer(LogConfigTypeFactory.getInstance().?, "SQLLOGGING").* })) {
                _ = Inheritance.call(self.logUtil.?, "putF", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "SUCCESS").*, self, String.literal("remove") });
            }
        }
        // catch (Exception e):
//             if (Inheritance.call((jclinit_N69211: { Inheritance.clinit(LogConfigTypes); break :jclinit_N69211 Inheritance.Declaring(LogConfigTypes, "LOGGING").LOGGING; }).?, "contains", .{ Inheritance.fieldPointer(LogConfigTypeFactory.getInstance().?, "SQLLOGGING").* })) {
//                 _ = Inheritance.call(self.logUtil.?, "put", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "FAILURE").*, self, String.literal("remove"), e });
//             }
    }
    

    pub fn add(self: *Self, userName: ?*String, paymentInterface: ?*PaymentInterface) void {
        { // try
            const vector: ?*BasicArrayList = Inheritance.upcast(?*BasicArrayList, BasicArrayListD.create());
            _ = Inheritance.call(vector.?, "add", .{ Inheritance.receiver(PaymentIdGenerator.create(), "getNext").getNext() });
            _ = Inheritance.call(vector.?, "add", .{ userName });
            _ = Inheritance.call(vector.?, "add", .{ Inheritance.fieldPointer(StringUtil.getInstance().?, "EMPTY_STRING").* });
            _ = Inheritance.call(vector.?, "add", .{ paymentInterface.?.getName() });
            _ = Inheritance.call(vector.?, "add", .{ paymentInterface.?.getType() });
            _ = Inheritance.call(vector.?, "add", .{ paymentInterface.?.getExpiration() });
            const random: i32 = Random.create().nextIntBound((jclinit_N69728: { Inheritance.clinit(SuperCrypt); break :jclinit_N69728 Inheritance.Declaring(SuperCrypt, "KEYMAX").KEYMAX; }));
            _ = Inheritance.call(vector.?, "add", .{ Inheritance.call(Inheritance.callStatic(SuperCrypt, "create1", .{ random }), "encrypt", .{ paymentInterface.?.getNumber() }) });
            _ = Inheritance.call(vector.?, "add", .{ String.valueOf(Inheritance.callStatic(Integer, "create1", .{ random })) });
            const calendar: ?*Calendar = Inheritance.upcast(?*Calendar, Calendar.getInstance());
            const time: ?*String = Inheritance.callStatic(String, "create1", .{ String.valueOf(Inheritance.callStatic(Long, "create1", .{ calendar.?.getTimeInMillis() })) });
            _ = Inheritance.call(vector.?, "add", .{ time });
            _ = Inheritance.callSuper(&self.base, "insert", .{ vector });
            if (Inheritance.call((jclinit_N70076: { Inheritance.clinit(LogConfigTypes); break :jclinit_N70076 Inheritance.Declaring(LogConfigTypes, "LOGGING").LOGGING; }).?, "contains", .{ Inheritance.fieldPointer(LogConfigTypeFactory.getInstance().?, "SQLLOGGING").* })) {
                _ = Inheritance.call(self.logUtil.?, "putF", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "SUCCESS").*, self, String.literal("add") });
            }
        }
        // catch (Exception e):
//             if (Inheritance.call((jclinit_N70202: { Inheritance.clinit(LogConfigTypes); break :jclinit_N70202 Inheritance.Declaring(LogConfigTypes, "LOGGING").LOGGING; }).?, "contains", .{ Inheritance.fieldPointer(LogConfigTypeFactory.getInstance().?, "SQLLOGGING").* })) {
//                 _ = Inheritance.call(self.logUtil.?, "put", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "FAILURE").*, self, String.literal("add"), e });
//             }
    }
    

    pub fn createTableStatement(self: *Self) ?*String {
        const entryData: ?*EntryData = Inheritance.upcast(?*EntryData, EntryData.getInstance());
        const stringBuffer: ?*StringMaker = StringMaker.create();
        _ = Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(stringBuffer.?, "append", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(self, "sqlStrings").*.?, "CREATE_TABLE").* }).?, "append", .{ self.tableName }).?, "append", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(self, "sqlStrings").*.?, "START").* }).?, "append", .{ (jclinit_N70719: { Inheritance.clinit(PaymentData); break :jclinit_N70719 Inheritance.Declaring(PaymentData, "ID").ID; }) }).?, "append", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(self, "sqlTypeStrings").*.?, "MAX_BIG_INT_UNSIGNED_AUTO_INCREMENT_NOT_NULL").* }).?, "append", .{ (jclinit_N70762: { Inheritance.clinit(UserData); break :jclinit_N70762 Inheritance.Declaring(UserData, "USERNAME").USERNAME; }) }).?, "append", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(self, "sqlTypeStrings").*.?, "MAX_CHAR_COLUMN_NOT_NULL").* }).?, "append", .{ Inheritance.fieldPointer(entryData.?, "DEFAULT").* }).?, "append", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(self, "sqlTypeStrings").*.?, "MAX_CHAR_COLUMN_NOT_NULL").* }).?, "append", .{ (jclinit_N70848: { Inheritance.clinit(PaymentData); break :jclinit_N70848 Inheritance.Declaring(PaymentData, "NAME").NAME; }) }).?, "append", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(self, "sqlTypeStrings").*.?, "MAX_CHAR_COLUMN_NOT_NULL").* }).?, "append", .{ (jclinit_N70891: { Inheritance.clinit(PaymentData); break :jclinit_N70891 Inheritance.Declaring(PaymentData, "TYPE").TYPE; }) }).?, "append", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(self, "sqlTypeStrings").*.?, "MAX_CHAR_COLUMN_NOT_NULL").* }).?, "append", .{ (jclinit_N70934: { Inheritance.clinit(PaymentData); break :jclinit_N70934 Inheritance.Declaring(PaymentData, "EXPIRATION").EXPIRATION; }) }).?, "append", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(self, "sqlTypeStrings").*.?, "MAX_CHAR_COLUMN_NOT_NULL").* }).?, "append", .{ (jclinit_N70977: { Inheritance.clinit(PaymentData); break :jclinit_N70977 Inheritance.Declaring(PaymentData, "NUMBER").NUMBER; }) }).?, "append", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(self, "sqlTypeStrings").*.?, "MAX_CHAR_COLUMN_NOT_NULL").* }).?, "append", .{ Inheritance.fieldPointer(entryData.?, "ENCRYPTION").* }).?, "append", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(self, "sqlTypeStrings").*.?, "MAX_BIG_INT_UNSIGNED_NOT_NULL").* }).?, "append", .{ Inheritance.fieldPointer(entryData.?, "TIMECREATED").* }).?, "append", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(self, "sqlTypeStrings").*.?, "MAX_BIG_INT_UNSIGNED_NOT_NULL").* }).?, "append", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(self, "sqlStrings").*.?, "PRIMARY_KEY").* }).?, "append", .{ (jclinit_N71129: { Inheritance.clinit(PaymentData); break :jclinit_N71129 Inheritance.Declaring(PaymentData, "ID").ID; }) }).?, "append", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(self, "sqlStrings").*.?, "END").* });
        return Inheritance.upcast(?*String, Object.toString(Object.of(stringBuffer)));
    }
    

    pub fn createTable(self: *Self) ?*String {
        return Inheritance.upcast(?*String, Inheritance.callSuper(&self.base, "createTable", .{ self.createTableStatement() }));
    }
    

    pub fn drop(self: *Self) ?*String {
        return Inheritance.upcast(?*String, Inheritance.receiver(&self.base, "dropTable").dropTable());
    }
    

    pub fn insert(self: *Self, values: ?*BasicArrayList) void {
        _ = Inheritance.callSuper(&self.base, "insert", .{ values });
    }
    

    pub fn dropTable(self: *Self) ?*String {
        return Inheritance.upcast(?*String, Inheritance.receiver(&self.base, "dropTable").dropTable());
    }
};

