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
// package org.allbinary.data.tables.user.commerce.money.payment.gateway

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const Calendar = @import("java/util/Calendar.zig").Calendar;
const HashMap = @import("java/util/HashMap.zig").HashMap;
const BasicArrayList = @import("org/allbinary/util/BasicArrayList.zig").BasicArrayList;
const BasicArrayListD = @import("org/allbinary/util/BasicArrayListD.zig").BasicArrayListD;
const StoreFrontData = @import("org/allbinary/business/context/modules/storefront/StoreFrontData.zig").StoreFrontData;
const EntryData = @import("org/allbinary/business/entry/EntryData.zig").EntryData;
const UserDbInitInfo = @import("org/allbinary/business/init/db/UserDbInitInfo.zig").UserDbInitInfo;
const UserData = @import("org/allbinary/business/user/UserData.zig").UserData;
const PaymentData = @import("org/allbinary/business/user/commerce/money/payment/PaymentData.zig").PaymentData;
const PaymentGatewayData = @import("org/allbinary/business/user/commerce/money/payment/gateway/PaymentGatewayData.zig").PaymentGatewayData;
const PaymentGatewayEncryptedMapping = @import("org/allbinary/business/user/commerce/money/payment/gateway/PaymentGatewayEncryptedMapping.zig").PaymentGatewayEncryptedMapping;
const PaymentGatewayInterface = @import("org/allbinary/business/user/commerce/money/payment/gateway/PaymentGatewayInterface.zig").PaymentGatewayInterface;
const PaymentGatewayInterfaceFactory = @import("org/allbinary/business/user/commerce/money/payment/gateway/PaymentGatewayInterfaceFactory.zig").PaymentGatewayInterfaceFactory;
const BasicPaymentType = @import("org/allbinary/business/user/commerce/money/payment/types/BasicPaymentType.zig").BasicPaymentType;
const BasicPaymentTypeUtil = @import("org/allbinary/business/user/commerce/money/payment/types/BasicPaymentTypeUtil.zig").BasicPaymentTypeUtil;
const PaymentGatewayIdGenerator = @import("org/allbinary/data/generator/PaymentGatewayIdGenerator.zig").PaymentGatewayIdGenerator;
const StdUtil = @import("org/allbinary/logic/StdUtil.zig").StdUtil;
const LogUtil = @import("org/allbinary/logic/communication/log/LogUtil.zig").LogUtil;
const AbSqlBean = @import("org/allbinary/logic/communication/sql/AbSqlBean.zig").AbSqlBean;
const SuperCrypt = @import("org/allbinary/logic/control/crypt/SuperCrypt.zig").SuperCrypt;
const StringMaker = @import("org/allbinary/logic/string/StringMaker.zig").StringMaker;
const LogConfigTypeFactory = @import("org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory.zig").LogConfigTypeFactory;
const LogConfigTypes = @import("org/allbinary/logic/communication/log/config/type/LogConfigTypes.zig").LogConfigTypes;
const PaymentGatewayEntityInterface = @import("org/allbinary/data/tables/user/commerce/money/payment/gateway/PaymentGatewayEntityInterface.zig").PaymentGatewayEntityInterface;
const Long = @import("java/lang/Long.zig").Long;
const Exception = @import("java/lang/Exception.zig").Exception;

pub const PaymentGatewayEntity = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.data.tables.user.commerce.money.payment.gateway.PaymentGatewayEntity";
    pub const java_interfaces = .{ PaymentGatewayEntityInterface };
    base: AbSqlBean = undefined,
    logUtil: ?*LogUtil = null,
    tableName: ?*String = null,
    // Implements PaymentGatewayEntityInterface

    fn initFields(this: *Self) void {
        this.logUtil = Inheritance.upcast(?*LogUtil, LogUtil.getInstance());
        this.tableName = String.literal("paymentgateways");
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
        if (Inheritance.call((jclinit_N66635: { Inheritance.clinit(LogConfigTypes); break :jclinit_N66635 Inheritance.Declaring(LogConfigTypes, "LOGGING").LOGGING; }).?, "contains", .{ Inheritance.fieldPointer(LogConfigTypeFactory.getInstance().?, "SQLLOGGING").* })) {
            _ = Inheritance.call(this.logUtil.?, "putF", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(this, "commonStrings").*.?, "CONSTRUCTOR").*, this, Inheritance.fieldPointer(Inheritance.fieldPointer(this, "commonStrings").*.?, "CONSTRUCTOR").* });
        }
        Inheritance.bindOverrides(this);
    }
    

    pub fn add(self: *Self, paymentGatewayInterface: ?*PaymentGatewayInterface) void {
        { // try
            if (Inheritance.call((jclinit_N66798: { Inheritance.clinit(LogConfigTypes); break :jclinit_N66798 Inheritance.Declaring(LogConfigTypes, "LOGGING").LOGGING; }).?, "contains", .{ Inheritance.fieldPointer(LogConfigTypeFactory.getInstance().?, "SQLLOGGING").* })) {
                _ = Inheritance.call(self.logUtil.?, "putF", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "START").*, self, String.literal("add") });
            }
            const vector: ?*BasicArrayList = Inheritance.upcast(?*BasicArrayList, BasicArrayListD.create());
            _ = Inheritance.call(vector.?, "add", .{ Inheritance.receiver(PaymentGatewayIdGenerator.create(), "getNext").getNext() });
            _ = Inheritance.call(vector.?, "addAllList", .{ Inheritance.callStatic(PaymentGatewayEncryptedMapping, "create1", .{ paymentGatewayInterface }).toVector() });
            const calendar: ?*Calendar = Inheritance.upcast(?*Calendar, Calendar.getInstance());
            const time: ?*String = Inheritance.callStatic(String, "create1", .{ String.valueOf(Inheritance.callStatic(Long, "create1", .{ calendar.?.getTimeInMillis() })) });
            _ = Inheritance.call(vector.?, "add", .{ time });
            _ = Inheritance.call(vector.?, "add", .{ time });
            _ = Inheritance.callSuper(&self.base, "insert", .{ vector });
            if (Inheritance.call((jclinit_N67264: { Inheritance.clinit(LogConfigTypes); break :jclinit_N67264 Inheritance.Declaring(LogConfigTypes, "LOGGING").LOGGING; }).?, "contains", .{ Inheritance.fieldPointer(LogConfigTypeFactory.getInstance().?, "SQLLOGGING").* })) {
                _ = Inheritance.call(self.logUtil.?, "putF", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "END").*, self, String.literal("add") });
            }
        }
        // catch (Exception e):
//             if (Inheritance.call((jclinit_N67390: { Inheritance.clinit(LogConfigTypes); break :jclinit_N67390 Inheritance.Declaring(LogConfigTypes, "LOGGING").LOGGING; }).?, "contains", .{ Inheritance.fieldPointer(LogConfigTypeFactory.getInstance().?, "SQLLOGGING").* })) {
//                 _ = Inheritance.call(self.logUtil.?, "put", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "FAILURE").*, self, String.literal("add"), e });
//             }
    }
    

    pub fn update(self: *Self, paymentGatewayInterface: ?*PaymentGatewayInterface) void {
        { // try
            const calendar: ?*Calendar = Inheritance.upcast(?*Calendar, Calendar.getInstance());
            const time: ?*String = Inheritance.callStatic(String, "create1", .{ String.valueOf(Inheritance.callStatic(Long, "create1", .{ calendar.?.getTimeInMillis() })) });
            _ = Inheritance.call(paymentGatewayInterface.?, "setLastModified", .{ time });
            const whereKeyValuePairs: ?*HashMap = Inheritance.upcast(?*HashMap, Inheritance.receiverOf(StdUtil.getInstance().?, "createHashMap").createHashMap());
            _ = Inheritance.call(whereKeyValuePairs.?, "put", .{ Object.toString(Object.of(Inheritance.fieldPointer(StoreFrontData.getInstance().?, "NAME").*)), Inheritance.receiver(paymentGatewayInterface.?, "getStoreName").getStoreName() });
            _ = Inheritance.call(whereKeyValuePairs.?, "put", .{ Object.toString(Object.of((jclinit_N67881: { Inheritance.clinit(PaymentGatewayData); break :jclinit_N67881 Inheritance.Declaring(PaymentGatewayData, "NAME").NAME; }))), Inheritance.receiver(paymentGatewayInterface.?, "getName").getName() });
            if (!Object.isNull(Inheritance.call(whereKeyValuePairs.?, "get", .{ Inheritance.fieldPointer(EntryData.getInstance().?, "TIMECREATED").* }))) {
                std.debug.panic("{any}", .{exception: { _ = .{ String.literal("Don't update TimeCreated for update") }; break :exception error.Exception; }});
            }
            const updateHashMap: ?*HashMap = Inheritance.upcast(?*HashMap, Inheritance.callStatic(PaymentGatewayEncryptedMapping, "create1", .{ paymentGatewayInterface }).toHashMap());
            _ = Inheritance.callSuper(&self.base, "updateWhere", .{ whereKeyValuePairs, updateHashMap });
            if (Inheritance.call((jclinit_N68104: { Inheritance.clinit(LogConfigTypes); break :jclinit_N68104 Inheritance.Declaring(LogConfigTypes, "LOGGING").LOGGING; }).?, "contains", .{ Inheritance.fieldPointer(LogConfigTypeFactory.getInstance().?, "SQLLOGGING").* })) {
                _ = Inheritance.call(self.logUtil.?, "putF", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "SUCCESS").*, self, String.literal("update") });
            }
        }
        // catch (Exception e):
//             if (Inheritance.call((jclinit_N68230: { Inheritance.clinit(LogConfigTypes); break :jclinit_N68230 Inheritance.Declaring(LogConfigTypes, "LOGGING").LOGGING; }).?, "contains", .{ Inheritance.fieldPointer(LogConfigTypeFactory.getInstance().?, "SQLLOGGING").* })) {
//                 _ = Inheritance.call(self.logUtil.?, "put", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "FAILURE").*, self, String.literal("update"), e });
//             }
    }
    

    pub fn getPaymentGatewayInterface(self: *Self, storeName: ?*String, paymentType: ?*BasicPaymentType) ?*PaymentGatewayInterface {
        { // try
            var paymentGatewayHashMap: ?*HashMap = Inheritance.upcast(?*HashMap, Inheritance.receiverOf(StdUtil.getInstance().?, "createHashMap").createHashMap());
            const whereKeyAndValue: ?*HashMap = Inheritance.upcast(?*HashMap, Inheritance.receiverOf(StdUtil.getInstance().?, "createHashMap").createHashMap());
            _ = Inheritance.call(whereKeyAndValue.?, "put", .{ Object.toString(Object.of(Inheritance.fieldPointer(StoreFrontData.getInstance().?, "NAME").*)), storeName });
            _ = Inheritance.call(whereKeyAndValue.?, "put", .{ Object.toString(Object.of((jclinit_N68609: { Inheritance.clinit(PaymentGatewayData); break :jclinit_N68609 Inheritance.Declaring(PaymentGatewayData, "NAME").NAME; }))), paymentType.?.getName() });
            paymentGatewayHashMap = Inheritance.upcast(@TypeOf(paymentGatewayHashMap), Inheritance.callSuper(&self.base, "getRow", .{ whereKeyAndValue }));
            if (!Object.isNull(paymentGatewayHashMap)) {
                const userName: ?*String = Inheritance.upcast(?*String, Inheritance.cast(?*String, Inheritance.call(paymentGatewayHashMap.?, "get", .{ Object.toString(Object.of((jclinit_N68788: { Inheritance.clinit(UserData); break :jclinit_N68788 Inheritance.Declaring(UserData, "USERNAME").USERNAME; }))) })));
                const password: ?*String = Inheritance.upcast(?*String, Inheritance.cast(?*String, Inheritance.call(paymentGatewayHashMap.?, "get", .{ Object.toString(Object.of((jclinit_N68870: { Inheritance.clinit(UserData); break :jclinit_N68870 Inheritance.Declaring(UserData, "PASSWORD").PASSWORD; }))) })));
                const special1: ?*String = Inheritance.upcast(?*String, Inheritance.cast(?*String, Inheritance.call(paymentGatewayHashMap.?, "get", .{ Object.toString(Object.of((jclinit_N68952: { Inheritance.clinit(PaymentGatewayData); break :jclinit_N68952 Inheritance.Declaring(PaymentGatewayData, "SPECIAL1").SPECIAL1; }))) })));
                const special2: ?*String = Inheritance.upcast(?*String, Inheritance.cast(?*String, Inheritance.call(paymentGatewayHashMap.?, "get", .{ Object.toString(Object.of((jclinit_N69034: { Inheritance.clinit(PaymentGatewayData); break :jclinit_N69034 Inheritance.Declaring(PaymentGatewayData, "SPECIAL2").SPECIAL2; }))) })));
                const special3: ?*String = Inheritance.upcast(?*String, Inheritance.cast(?*String, Inheritance.call(paymentGatewayHashMap.?, "get", .{ Object.toString(Object.of((jclinit_N69116: { Inheritance.clinit(PaymentGatewayData); break :jclinit_N69116 Inheritance.Declaring(PaymentGatewayData, "SPECIAL3").SPECIAL3; }))) })));
                const special4: ?*String = Inheritance.upcast(?*String, Inheritance.cast(?*String, Inheritance.call(paymentGatewayHashMap.?, "get", .{ Object.toString(Object.of((jclinit_N69198: { Inheritance.clinit(PaymentGatewayData); break :jclinit_N69198 Inheritance.Declaring(PaymentGatewayData, "SPECIAL4").SPECIAL4; }))) })));
                const special5: ?*String = Inheritance.upcast(?*String, Inheritance.cast(?*String, Inheritance.call(paymentGatewayHashMap.?, "get", .{ Object.toString(Object.of((jclinit_N69280: { Inheritance.clinit(PaymentGatewayData); break :jclinit_N69280 Inheritance.Declaring(PaymentGatewayData, "SPECIAL5").SPECIAL5; }))) })));
                const special6: ?*String = Inheritance.upcast(?*String, Inheritance.cast(?*String, Inheritance.call(paymentGatewayHashMap.?, "get", .{ Object.toString(Object.of((jclinit_N69362: { Inheritance.clinit(PaymentGatewayData); break :jclinit_N69362 Inheritance.Declaring(PaymentGatewayData, "SPECIAL6").SPECIAL6; }))) })));
                const special7: ?*String = Inheritance.upcast(?*String, Inheritance.cast(?*String, Inheritance.call(paymentGatewayHashMap.?, "get", .{ Object.toString(Object.of((jclinit_N69444: { Inheritance.clinit(PaymentGatewayData); break :jclinit_N69444 Inheritance.Declaring(PaymentGatewayData, "SPECIAL7").SPECIAL7; }))) })));
                const special8: ?*String = Inheritance.upcast(?*String, Inheritance.cast(?*String, Inheritance.call(paymentGatewayHashMap.?, "get", .{ Object.toString(Object.of((jclinit_N69526: { Inheritance.clinit(PaymentGatewayData); break :jclinit_N69526 Inheritance.Declaring(PaymentGatewayData, "SPECIAL8").SPECIAL8; }))) })));
                const special9: ?*String = Inheritance.upcast(?*String, Inheritance.cast(?*String, Inheritance.call(paymentGatewayHashMap.?, "get", .{ Object.toString(Object.of((jclinit_N69608: { Inheritance.clinit(PaymentGatewayData); break :jclinit_N69608 Inheritance.Declaring(PaymentGatewayData, "SPECIAL9").SPECIAL9; }))) })));
                const superCrypt: ?*SuperCrypt = Inheritance.callStatic(SuperCrypt, "create1", .{ (jclinit_N69676: { Inheritance.clinit(PaymentGatewayData); break :jclinit_N69676 Inheritance.Declaring(PaymentGatewayData, "CRYPTNUM").CRYPTNUM; }) });
                _ = Inheritance.call(paymentGatewayHashMap.?, "put", .{ Object.toString(Object.of((jclinit_N69737: { Inheritance.clinit(UserData); break :jclinit_N69737 Inheritance.Declaring(UserData, "USERNAME").USERNAME; }))), Inheritance.call(superCrypt.?, "decrypt", .{ userName }) });
                _ = Inheritance.call(paymentGatewayHashMap.?, "put", .{ Object.toString(Object.of((jclinit_N69811: { Inheritance.clinit(UserData); break :jclinit_N69811 Inheritance.Declaring(UserData, "PASSWORD").PASSWORD; }))), Inheritance.call(superCrypt.?, "decrypt", .{ password }) });
                _ = Inheritance.call(paymentGatewayHashMap.?, "put", .{ Object.toString(Object.of((jclinit_N69885: { Inheritance.clinit(PaymentGatewayData); break :jclinit_N69885 Inheritance.Declaring(PaymentGatewayData, "SPECIAL1").SPECIAL1; }))), Inheritance.call(superCrypt.?, "decrypt", .{ special1 }) });
                _ = Inheritance.call(paymentGatewayHashMap.?, "put", .{ Object.toString(Object.of((jclinit_N69959: { Inheritance.clinit(PaymentGatewayData); break :jclinit_N69959 Inheritance.Declaring(PaymentGatewayData, "SPECIAL2").SPECIAL2; }))), Inheritance.call(superCrypt.?, "decrypt", .{ special2 }) });
                _ = Inheritance.call(paymentGatewayHashMap.?, "put", .{ Object.toString(Object.of((jclinit_N70033: { Inheritance.clinit(PaymentGatewayData); break :jclinit_N70033 Inheritance.Declaring(PaymentGatewayData, "SPECIAL3").SPECIAL3; }))), Inheritance.call(superCrypt.?, "decrypt", .{ special3 }) });
                _ = Inheritance.call(paymentGatewayHashMap.?, "put", .{ Object.toString(Object.of((jclinit_N70107: { Inheritance.clinit(PaymentGatewayData); break :jclinit_N70107 Inheritance.Declaring(PaymentGatewayData, "SPECIAL4").SPECIAL4; }))), Inheritance.call(superCrypt.?, "decrypt", .{ special4 }) });
                _ = Inheritance.call(paymentGatewayHashMap.?, "put", .{ Object.toString(Object.of((jclinit_N70181: { Inheritance.clinit(PaymentGatewayData); break :jclinit_N70181 Inheritance.Declaring(PaymentGatewayData, "SPECIAL5").SPECIAL5; }))), Inheritance.call(superCrypt.?, "decrypt", .{ special5 }) });
                _ = Inheritance.call(paymentGatewayHashMap.?, "put", .{ Object.toString(Object.of((jclinit_N70255: { Inheritance.clinit(PaymentGatewayData); break :jclinit_N70255 Inheritance.Declaring(PaymentGatewayData, "SPECIAL6").SPECIAL6; }))), Inheritance.call(superCrypt.?, "decrypt", .{ special6 }) });
                _ = Inheritance.call(paymentGatewayHashMap.?, "put", .{ Object.toString(Object.of((jclinit_N70329: { Inheritance.clinit(PaymentGatewayData); break :jclinit_N70329 Inheritance.Declaring(PaymentGatewayData, "SPECIAL7").SPECIAL7; }))), Inheritance.call(superCrypt.?, "decrypt", .{ special7 }) });
                _ = Inheritance.call(paymentGatewayHashMap.?, "put", .{ Object.toString(Object.of((jclinit_N70403: { Inheritance.clinit(PaymentGatewayData); break :jclinit_N70403 Inheritance.Declaring(PaymentGatewayData, "SPECIAL8").SPECIAL8; }))), Inheritance.call(superCrypt.?, "decrypt", .{ special8 }) });
                _ = Inheritance.call(paymentGatewayHashMap.?, "put", .{ Object.toString(Object.of((jclinit_N70477: { Inheritance.clinit(PaymentGatewayData); break :jclinit_N70477 Inheritance.Declaring(PaymentGatewayData, "SPECIAL9").SPECIAL9; }))), Inheritance.call(superCrypt.?, "decrypt", .{ special9 }) });
                const paymentGatewayInterface: ?*PaymentGatewayInterface = Inheritance.upcast(?*PaymentGatewayInterface, Inheritance.call(PaymentGatewayInterfaceFactory.create(), "getInstance", .{ paymentGatewayHashMap }));
                if (Inheritance.call((jclinit_N70592: { Inheritance.clinit(LogConfigTypes); break :jclinit_N70592 Inheritance.Declaring(LogConfigTypes, "LOGGING").LOGGING; }).?, "contains", .{ Inheritance.fieldPointer(LogConfigTypeFactory.getInstance().?, "SQLLOGGING").* })) {
                    _ = Inheritance.call(self.logUtil.?, "putF", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "SUCCESS").*, self, String.literal("getPaymentGatewayInterface()") });
                }
                return Inheritance.upcast(?*PaymentGatewayInterface, paymentGatewayInterface);
            } else {
                return Inheritance.upcast(?*PaymentGatewayInterface, Inheritance.call(PaymentGatewayInterfaceFactory.create(), "getInstance", .{ paymentType }));
            }
        }
        // catch (Exception e):
//             if (Inheritance.call((jclinit_N70733: { Inheritance.clinit(LogConfigTypes); break :jclinit_N70733 Inheritance.Declaring(LogConfigTypes, "LOGGING").LOGGING; }).?, "contains", .{ Inheritance.fieldPointer(LogConfigTypeFactory.getInstance().?, "SQLLOGGING").* })) {
//                 _ = Inheritance.call(self.logUtil.?, "put", .{ String.plus(String.literal("Command Failed for paymentType: "), paymentType.?.getName()), self, String.literal("getPaymentGatewayInterface"), e });
//             }
//             return null;
    }
    

    pub fn findPaymentTypeVectorByStore(self: *Self, storeName: ?*String) ?*BasicArrayList {
        { // try
            var paymentGatewayNameVector: ?*BasicArrayList = Inheritance.upcast(?*BasicArrayList, BasicArrayListD.create());
            paymentGatewayNameVector = Inheritance.upcast(@TypeOf(paymentGatewayNameVector), Inheritance.callSuper(&self.base, "getColumnWhere", .{ Object.toString(Object.of((jclinit_N71028: { Inheritance.clinit(PaymentGatewayData); break :jclinit_N71028 Inheritance.Declaring(PaymentGatewayData, "NAME").NAME; }))), Object.toString(Object.of(Inheritance.fieldPointer(StoreFrontData.getInstance().?, "NAME").*)), storeName }));
            if (!Object.isNull(paymentGatewayNameVector)) {
                const paymentGatewayVector: ?*BasicArrayList = Inheritance.upcast(?*BasicArrayList, BasicArrayListD.create());
                const size: i32 = paymentGatewayNameVector.?.size();
                {
                    var i: i32 = 0;
                    while (i < size) : (i += 1) {
                    const paymentTypeString: ?*String = Inheritance.upcast(?*String, Inheritance.cast(?*String, Inheritance.call(paymentGatewayNameVector.?, "get", .{ i })));
                    const paymentType: ?*BasicPaymentType = Inheritance.upcast(?*BasicPaymentType, Inheritance.call(BasicPaymentTypeUtil.getInstance().?, "get", .{ paymentTypeString }));
                    _ = Inheritance.call(paymentGatewayVector.?, "add", .{ paymentType });
                    }
                }
                if (Inheritance.call((jclinit_N71461: { Inheritance.clinit(LogConfigTypes); break :jclinit_N71461 Inheritance.Declaring(LogConfigTypes, "LOGGING").LOGGING; }).?, "contains", .{ Inheritance.fieldPointer(LogConfigTypeFactory.getInstance().?, "SQLLOGGING").* })) {
                    _ = Inheritance.call(self.logUtil.?, "putF", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "SUCCESS").*, self, String.literal("findPaymentTypeVectorByStore()") });
                }
                return Inheritance.upcast(?*BasicArrayList, paymentGatewayVector);
            } else {
                return Inheritance.upcast(?*BasicArrayList, BasicArrayListD.create());
            }
        }
        // catch (Exception e):
//             if (Inheritance.call((jclinit_N71602: { Inheritance.clinit(LogConfigTypes); break :jclinit_N71602 Inheritance.Declaring(LogConfigTypes, "LOGGING").LOGGING; }).?, "contains", .{ Inheritance.fieldPointer(LogConfigTypeFactory.getInstance().?, "SQLLOGGING").* })) {
//                 _ = Inheritance.call(self.logUtil.?, "put", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "FAILURE").*, self, String.literal("findPaymentTypeVectorByStore"), e });
//             }
//             return null;
    }
    

    pub fn remove(self: *Self, storeName: ?*String, paymentType: ?*BasicPaymentType) void {
        { // try
            const whereHashMap: ?*HashMap = Inheritance.upcast(?*HashMap, Inheritance.receiverOf(StdUtil.getInstance().?, "createHashMap").createHashMap());
            _ = Inheritance.call(whereHashMap.?, "put", .{ Object.toString(Object.of(Inheritance.fieldPointer(StoreFrontData.getInstance().?, "NAME").*)), storeName });
            _ = Inheritance.call(whereHashMap.?, "put", .{ Object.toString(Object.of((jclinit_N71942: { Inheritance.clinit(PaymentGatewayData); break :jclinit_N71942 Inheritance.Declaring(PaymentGatewayData, "NAME").NAME; }))), paymentType.?.getName() });
            _ = Inheritance.callSuper(&self.base, "deleteWhere", .{ whereHashMap });
            if (Inheritance.call((jclinit_N72014: { Inheritance.clinit(LogConfigTypes); break :jclinit_N72014 Inheritance.Declaring(LogConfigTypes, "LOGGING").LOGGING; }).?, "contains", .{ Inheritance.fieldPointer(LogConfigTypeFactory.getInstance().?, "SQLLOGGING").* })) {
                _ = Inheritance.call(self.logUtil.?, "putF", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "SUCCESS").*, self, String.literal("remove") });
            }
        }
        // catch (Exception e):
//             if (Inheritance.call((jclinit_N72140: { Inheritance.clinit(LogConfigTypes); break :jclinit_N72140 Inheritance.Declaring(LogConfigTypes, "LOGGING").LOGGING; }).?, "contains", .{ Inheritance.fieldPointer(LogConfigTypeFactory.getInstance().?, "SQLLOGGING").* })) {
//                 _ = Inheritance.call(self.logUtil.?, "put", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "FAILURE").*, self, String.literal("remove"), e });
//             }
    }
    

    pub fn createTableStatement(self: *Self) ?*String {
        const stringBuffer: ?*StringMaker = StringMaker.create();
        _ = Inheritance.call(stringBuffer.?, "append", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(self, "sqlStrings").*.?, "CREATE_TABLE").* });
        _ = Inheritance.call(stringBuffer.?, "append", .{ self.tableName });
        _ = Inheritance.call(stringBuffer.?, "append", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(self, "sqlStrings").*.?, "START").* });
        _ = Inheritance.call(stringBuffer.?, "append", .{ Object.toString(Object.of((jclinit_N72520: { Inheritance.clinit(PaymentGatewayData); break :jclinit_N72520 Inheritance.Declaring(PaymentGatewayData, "ID").ID; }))) });
        _ = Inheritance.call(stringBuffer.?, "append", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(self, "sqlTypeStrings").*.?, "MAX_BIG_INT_UNSIGNED_AUTO_INCREMENT_NOT_NULL").* });
        _ = Inheritance.call(stringBuffer.?, "append", .{ Inheritance.fieldPointer(EntryData.getInstance().?, "ENABLE").* });
        _ = Inheritance.call(stringBuffer.?, "append", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(self, "sqlTypeStrings").*.?, "MAX_CHAR_COLUMN_NOT_NULL").* });
        _ = Inheritance.call(stringBuffer.?, "append", .{ Inheritance.fieldPointer(StoreFrontData.getInstance().?, "NAME").* });
        _ = Inheritance.call(stringBuffer.?, "append", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(self, "sqlTypeStrings").*.?, "MAX_CHAR_COLUMN_NOT_NULL").* });
        _ = Inheritance.call(stringBuffer.?, "append", .{ Object.toString(Object.of((jclinit_N72787: { Inheritance.clinit(PaymentGatewayData); break :jclinit_N72787 Inheritance.Declaring(PaymentGatewayData, "NAME").NAME; }))) });
        _ = Inheritance.call(stringBuffer.?, "append", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(self, "sqlTypeStrings").*.?, "MAX_CHAR_COLUMN_NOT_NULL").* });
        _ = Inheritance.call(stringBuffer.?, "append", .{ (jclinit_N72869: { Inheritance.clinit(PaymentData); break :jclinit_N72869 Inheritance.Declaring(PaymentData, "METHOD").METHOD; }) });
        _ = Inheritance.call(stringBuffer.?, "append", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(self, "sqlTypeStrings").*.?, "MAX_CHAR_COLUMN_NOT_NULL").* });
        _ = Inheritance.call(stringBuffer.?, "append", .{ Object.toString(Object.of((jclinit_N72957: { Inheritance.clinit(PaymentGatewayData); break :jclinit_N72957 Inheritance.Declaring(PaymentGatewayData, "MODE").MODE; }))) });
        _ = Inheritance.call(stringBuffer.?, "append", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(self, "sqlTypeStrings").*.?, "MAX_CHAR_COLUMN_NOT_NULL").* });
        _ = Inheritance.call(stringBuffer.?, "append", .{ Object.toString(Object.of((jclinit_N73046: { Inheritance.clinit(PaymentGatewayData); break :jclinit_N73046 Inheritance.Declaring(PaymentGatewayData, "TESTPROTOCOL").TESTPROTOCOL; }))) });
        _ = Inheritance.call(stringBuffer.?, "append", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(self, "sqlTypeStrings").*.?, "MAX_CHAR_COLUMN_NOT_NULL").* });
        _ = Inheritance.call(stringBuffer.?, "append", .{ Object.toString(Object.of((jclinit_N73139: { Inheritance.clinit(PaymentGatewayData); break :jclinit_N73139 Inheritance.Declaring(PaymentGatewayData, "TESTSERVER").TESTSERVER; }))) });
        _ = Inheritance.call(stringBuffer.?, "append", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(self, "sqlTypeStrings").*.?, "MAX_CHAR_COLUMN_NOT_NULL").* });
        _ = Inheritance.call(stringBuffer.?, "append", .{ Object.toString(Object.of((jclinit_N73228: { Inheritance.clinit(PaymentGatewayData); break :jclinit_N73228 Inheritance.Declaring(PaymentGatewayData, "TESTPORT").TESTPORT; }))) });
        _ = Inheritance.call(stringBuffer.?, "append", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(self, "sqlTypeStrings").*.?, "MAX_CHAR_COLUMN_NOT_NULL").* });
        _ = Inheritance.call(stringBuffer.?, "append", .{ Object.toString(Object.of((jclinit_N73317: { Inheritance.clinit(PaymentGatewayData); break :jclinit_N73317 Inheritance.Declaring(PaymentGatewayData, "TESTPATH").TESTPATH; }))) });
        _ = Inheritance.call(stringBuffer.?, "append", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(self, "sqlTypeStrings").*.?, "MAX_CHAR_COLUMN_NOT_NULL").* });
        _ = Inheritance.call(stringBuffer.?, "append", .{ Object.toString(Object.of((jclinit_N73406: { Inheritance.clinit(PaymentGatewayData); break :jclinit_N73406 Inheritance.Declaring(PaymentGatewayData, "SERVERPROTOCOL").SERVERPROTOCOL; }))) });
        _ = Inheritance.call(stringBuffer.?, "append", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(self, "sqlTypeStrings").*.?, "MAX_CHAR_COLUMN_NOT_NULL").* });
        _ = Inheritance.call(stringBuffer.?, "append", .{ Object.toString(Object.of((jclinit_N73495: { Inheritance.clinit(PaymentGatewayData); break :jclinit_N73495 Inheritance.Declaring(PaymentGatewayData, "SERVER").SERVER; }))) });
        _ = Inheritance.call(stringBuffer.?, "append", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(self, "sqlTypeStrings").*.?, "MAX_CHAR_COLUMN_NOT_NULL").* });
        _ = Inheritance.call(stringBuffer.?, "append", .{ Object.toString(Object.of((jclinit_N73584: { Inheritance.clinit(PaymentGatewayData); break :jclinit_N73584 Inheritance.Declaring(PaymentGatewayData, "SERVERPORT").SERVERPORT; }))) });
        _ = Inheritance.call(stringBuffer.?, "append", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(self, "sqlTypeStrings").*.?, "MAX_CHAR_COLUMN_NOT_NULL").* });
        _ = Inheritance.call(stringBuffer.?, "append", .{ Object.toString(Object.of((jclinit_N73673: { Inheritance.clinit(PaymentGatewayData); break :jclinit_N73673 Inheritance.Declaring(PaymentGatewayData, "SERVERPATH").SERVERPATH; }))) });
        _ = Inheritance.call(stringBuffer.?, "append", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(self, "sqlTypeStrings").*.?, "MAX_CHAR_COLUMN_NOT_NULL").* });
        _ = Inheritance.call(stringBuffer.?, "append", .{ (jclinit_N73755: { Inheritance.clinit(UserData); break :jclinit_N73755 Inheritance.Declaring(UserData, "USERNAME").USERNAME; }) });
        _ = Inheritance.call(stringBuffer.?, "append", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(self, "sqlTypeStrings").*.?, "MAX_CHAR_COLUMN_NOT_NULL").* });
        _ = Inheritance.call(stringBuffer.?, "append", .{ (jclinit_N73836: { Inheritance.clinit(UserData); break :jclinit_N73836 Inheritance.Declaring(UserData, "PASSWORD").PASSWORD; }) });
        _ = Inheritance.call(stringBuffer.?, "append", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(self, "sqlTypeStrings").*.?, "MAX_CHAR_COLUMN_NOT_NULL").* });
        _ = Inheritance.call(stringBuffer.?, "append", .{ Object.toString(Object.of((jclinit_N73924: { Inheritance.clinit(PaymentGatewayData); break :jclinit_N73924 Inheritance.Declaring(PaymentGatewayData, "TIMEOUT").TIMEOUT; }))) });
        _ = Inheritance.call(stringBuffer.?, "append", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(self, "sqlTypeStrings").*.?, "MAX_CHAR_COLUMN_NOT_NULL").* });
        _ = Inheritance.call(stringBuffer.?, "append", .{ Object.toString(Object.of((jclinit_N74013: { Inheritance.clinit(PaymentGatewayData); break :jclinit_N74013 Inheritance.Declaring(PaymentGatewayData, "PROXYPROTOCOL").PROXYPROTOCOL; }))) });
        _ = Inheritance.call(stringBuffer.?, "append", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(self, "sqlTypeStrings").*.?, "MAX_CHAR_COLUMN_NOT_NULL").* });
        _ = Inheritance.call(stringBuffer.?, "append", .{ Object.toString(Object.of((jclinit_N74102: { Inheritance.clinit(PaymentGatewayData); break :jclinit_N74102 Inheritance.Declaring(PaymentGatewayData, "PROXYSERVER").PROXYSERVER; }))) });
        _ = Inheritance.call(stringBuffer.?, "append", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(self, "sqlTypeStrings").*.?, "MAX_CHAR_COLUMN_NOT_NULL").* });
        _ = Inheritance.call(stringBuffer.?, "append", .{ Object.toString(Object.of((jclinit_N74191: { Inheritance.clinit(PaymentGatewayData); break :jclinit_N74191 Inheritance.Declaring(PaymentGatewayData, "PROXYPORT").PROXYPORT; }))) });
        _ = Inheritance.call(stringBuffer.?, "append", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(self, "sqlTypeStrings").*.?, "MAX_CHAR_COLUMN_NOT_NULL").* });
        _ = Inheritance.call(stringBuffer.?, "append", .{ Object.toString(Object.of((jclinit_N74280: { Inheritance.clinit(PaymentGatewayData); break :jclinit_N74280 Inheritance.Declaring(PaymentGatewayData, "PROXYPATH").PROXYPATH; }))) });
        _ = Inheritance.call(stringBuffer.?, "append", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(self, "sqlTypeStrings").*.?, "MAX_CHAR_COLUMN_NOT_NULL").* });
        _ = Inheritance.call(stringBuffer.?, "append", .{ Object.toString(Object.of((jclinit_N74369: { Inheritance.clinit(PaymentGatewayData); break :jclinit_N74369 Inheritance.Declaring(PaymentGatewayData, "PROXYUSERNAME").PROXYUSERNAME; }))) });
        _ = Inheritance.call(stringBuffer.?, "append", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(self, "sqlTypeStrings").*.?, "MAX_CHAR_COLUMN_NOT_NULL").* });
        _ = Inheritance.call(stringBuffer.?, "append", .{ Object.toString(Object.of((jclinit_N74458: { Inheritance.clinit(PaymentGatewayData); break :jclinit_N74458 Inheritance.Declaring(PaymentGatewayData, "PROXYPASSWORD").PROXYPASSWORD; }))) });
        _ = Inheritance.call(stringBuffer.?, "append", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(self, "sqlTypeStrings").*.?, "MAX_CHAR_COLUMN_NOT_NULL").* });
        _ = Inheritance.call(stringBuffer.?, "append", .{ Object.toString(Object.of((jclinit_N74547: { Inheritance.clinit(PaymentGatewayData); break :jclinit_N74547 Inheritance.Declaring(PaymentGatewayData, "PROXYTIMEOUT").PROXYTIMEOUT; }))) });
        _ = Inheritance.call(stringBuffer.?, "append", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(self, "sqlTypeStrings").*.?, "MAX_CHAR_COLUMN_NOT_NULL").* });
        _ = Inheritance.call(stringBuffer.?, "append", .{ Object.toString(Object.of((jclinit_N74636: { Inheritance.clinit(PaymentGatewayData); break :jclinit_N74636 Inheritance.Declaring(PaymentGatewayData, "SPECIAL1").SPECIAL1; }))) });
        _ = Inheritance.call(stringBuffer.?, "append", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(self, "sqlTypeStrings").*.?, "MAX_CHAR_COLUMN_NOT_NULL").* });
        _ = Inheritance.call(stringBuffer.?, "append", .{ Object.toString(Object.of((jclinit_N74725: { Inheritance.clinit(PaymentGatewayData); break :jclinit_N74725 Inheritance.Declaring(PaymentGatewayData, "SPECIAL2").SPECIAL2; }))) });
        _ = Inheritance.call(stringBuffer.?, "append", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(self, "sqlTypeStrings").*.?, "MAX_CHAR_COLUMN_NOT_NULL").* });
        _ = Inheritance.call(stringBuffer.?, "append", .{ Object.toString(Object.of((jclinit_N74814: { Inheritance.clinit(PaymentGatewayData); break :jclinit_N74814 Inheritance.Declaring(PaymentGatewayData, "SPECIAL3").SPECIAL3; }))) });
        _ = Inheritance.call(stringBuffer.?, "append", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(self, "sqlTypeStrings").*.?, "MAX_CHAR_COLUMN_NOT_NULL").* });
        _ = Inheritance.call(stringBuffer.?, "append", .{ Object.toString(Object.of((jclinit_N74903: { Inheritance.clinit(PaymentGatewayData); break :jclinit_N74903 Inheritance.Declaring(PaymentGatewayData, "SPECIAL4").SPECIAL4; }))) });
        _ = Inheritance.call(stringBuffer.?, "append", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(self, "sqlTypeStrings").*.?, "MAX_CHAR_COLUMN_NOT_NULL").* });
        _ = Inheritance.call(stringBuffer.?, "append", .{ Object.toString(Object.of((jclinit_N74992: { Inheritance.clinit(PaymentGatewayData); break :jclinit_N74992 Inheritance.Declaring(PaymentGatewayData, "SPECIAL5").SPECIAL5; }))) });
        _ = Inheritance.call(stringBuffer.?, "append", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(self, "sqlTypeStrings").*.?, "MAX_CHAR_COLUMN_NOT_NULL").* });
        _ = Inheritance.call(stringBuffer.?, "append", .{ Object.toString(Object.of((jclinit_N75081: { Inheritance.clinit(PaymentGatewayData); break :jclinit_N75081 Inheritance.Declaring(PaymentGatewayData, "SPECIAL6").SPECIAL6; }))) });
        _ = Inheritance.call(stringBuffer.?, "append", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(self, "sqlTypeStrings").*.?, "MAX_CHAR_COLUMN_NOT_NULL").* });
        _ = Inheritance.call(stringBuffer.?, "append", .{ Object.toString(Object.of((jclinit_N75170: { Inheritance.clinit(PaymentGatewayData); break :jclinit_N75170 Inheritance.Declaring(PaymentGatewayData, "SPECIAL7").SPECIAL7; }))) });
        _ = Inheritance.call(stringBuffer.?, "append", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(self, "sqlTypeStrings").*.?, "MAX_CHAR_COLUMN_NOT_NULL").* });
        _ = Inheritance.call(stringBuffer.?, "append", .{ Object.toString(Object.of((jclinit_N75259: { Inheritance.clinit(PaymentGatewayData); break :jclinit_N75259 Inheritance.Declaring(PaymentGatewayData, "SPECIAL8").SPECIAL8; }))) });
        _ = Inheritance.call(stringBuffer.?, "append", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(self, "sqlTypeStrings").*.?, "MAX_CHAR_COLUMN_NOT_NULL").* });
        _ = Inheritance.call(stringBuffer.?, "append", .{ Object.toString(Object.of((jclinit_N75348: { Inheritance.clinit(PaymentGatewayData); break :jclinit_N75348 Inheritance.Declaring(PaymentGatewayData, "SPECIAL9").SPECIAL9; }))) });
        _ = Inheritance.call(stringBuffer.?, "append", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(self, "sqlTypeStrings").*.?, "MAX_CHAR_COLUMN_NOT_NULL").* });
        _ = Inheritance.call(stringBuffer.?, "append", .{ Inheritance.fieldPointer(EntryData.getInstance().?, "LASTMODIFIED").* });
        _ = Inheritance.call(stringBuffer.?, "append", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(self, "sqlTypeStrings").*.?, "MAX_BIG_INT_UNSIGNED_NOT_NULL").* });
        _ = Inheritance.call(stringBuffer.?, "append", .{ Inheritance.fieldPointer(EntryData.getInstance().?, "TIMECREATED").* });
        _ = Inheritance.call(stringBuffer.?, "append", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(self, "sqlTypeStrings").*.?, "MAX_BIG_INT_UNSIGNED_NOT_NULL").* });
        _ = Inheritance.call(stringBuffer.?, "append", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(self, "sqlStrings").*.?, "PRIMARY_KEY").* });
        _ = Inheritance.call(stringBuffer.?, "append", .{ Object.toString(Object.of((jclinit_N75657: { Inheritance.clinit(PaymentGatewayData); break :jclinit_N75657 Inheritance.Declaring(PaymentGatewayData, "ID").ID; }))) });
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

