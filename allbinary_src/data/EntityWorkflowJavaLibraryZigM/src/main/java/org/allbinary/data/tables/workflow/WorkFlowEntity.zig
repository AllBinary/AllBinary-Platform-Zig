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
// package org.allbinary.data.tables.workflow

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const HashMap = @import("java/util/HashMap.zig").HashMap;
const BasicArrayList = @import("org/allbinary/util/BasicArrayList.zig").BasicArrayList;
const BasicArrayListD = @import("org/allbinary/util/BasicArrayListD.zig").BasicArrayListD;
const DynamicObjectData = @import("org/allbinary/business/DynamicObjectData.zig").DynamicObjectData;
const StoreFrontData = @import("org/allbinary/business/context/modules/storefront/StoreFrontData.zig").StoreFrontData;
const EntryData = @import("org/allbinary/business/entry/EntryData.zig").EntryData;
const UserDbInitInfo = @import("org/allbinary/business/init/db/UserDbInitInfo.zig").UserDbInitInfo;
const StdUtil = @import("org/allbinary/logic/StdUtil.zig").StdUtil;
const LogUtil = @import("org/allbinary/logic/communication/log/LogUtil.zig").LogUtil;
const AbSqlBean = @import("org/allbinary/logic/communication/sql/AbSqlBean.zig").AbSqlBean;
const DbWorkFlowFactory = @import("org/allbinary/logic/control/workflow/DbWorkFlowFactory.zig").DbWorkFlowFactory;
const WorkFlowData = @import("org/allbinary/logic/control/workflow/WorkFlowData.zig").WorkFlowData;
const WorkFlowInterface = @import("org/allbinary/logic/control/workflow/WorkFlowInterface.zig").WorkFlowInterface;
const StringMaker = @import("org/allbinary/logic/string/StringMaker.zig").StringMaker;
const AbeClientInformationInterface = @import("org/allbinary/logic/system/security/licensing/AbeClientInformationInterface.zig").AbeClientInformationInterface;
const LicensingException = @import("org/allbinary/logic/system/security/licensing/LicensingException.zig").LicensingException;
const ServiceClientInformationInterfaceFactory = @import("org/allbinary/logic/system/security/licensing/ServiceClientInformationInterfaceFactory.zig").ServiceClientInformationInterfaceFactory;
const LogConfigTypeFactory = @import("org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory.zig").LogConfigTypeFactory;
const LogConfigTypes = @import("org/allbinary/logic/communication/log/config/type/LogConfigTypes.zig").LogConfigTypes;
const WorkFlowEntityInterface = @import("org/allbinary/data/tables/workflow/WorkFlowEntityInterface.zig").WorkFlowEntityInterface;
const Exception = @import("java/lang/Exception.zig").Exception;

pub const WorkFlowEntity = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.data.tables.workflow.WorkFlowEntity";
    pub const java_interfaces = .{ WorkFlowEntityInterface };
    base: AbSqlBean = undefined,
    logUtil: ?*LogUtil = null,
    abeClientInformation: ?*AbeClientInformationInterface = null,
    tableName: ?*String = null,
    METHOD_GET: ?*String = null,
    METHOD_UPDATE: ?*String = null,
    // Implements WorkFlowEntityInterface

    fn initFields(this: *Self) void {
        this.logUtil = Inheritance.upcast(?*LogUtil, LogUtil.getInstance());
        this.abeClientInformation = Inheritance.upcast(?*AbeClientInformationInterface, ServiceClientInformationInterfaceFactory.getInstance());
        this.tableName = String.literal("workflows");
        this.METHOD_GET = String.literal("get()");
        this.METHOD_UPDATE = String.literal("update");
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
            if (Inheritance.call((jclinit_N66587: { Inheritance.clinit(LogConfigTypes); break :jclinit_N66587 Inheritance.Declaring(LogConfigTypes, "LOGGING").LOGGING; }).?, "contains", .{ Inheritance.fieldPointer(LogConfigTypeFactory.getInstance().?, "SQLLOGGING").* })) {
                _ = Inheritance.call(self.logUtil.?, "putF", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "SUCCESS").*, self, Inheritance.Declaring(Self, "INSERT").INSERT });
            }
        }
        // catch (Exception e):
//             if (Inheritance.call((jclinit_N66717: { Inheritance.clinit(LogConfigTypes); break :jclinit_N66717 Inheritance.Declaring(LogConfigTypes, "LOGGING").LOGGING; }).?, "contains", .{ Inheritance.fieldPointer(LogConfigTypeFactory.getInstance().?, "SQLLOGGING").* })) {
//                 _ = Inheritance.call(self.logUtil.?, "put", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "FAILURE").*, self, Inheritance.Declaring(Self, "INSERT").INSERT, e });
//             }
    }
    

    pub fn delete(self: *Self, name: ?*String, storeName: ?*String) void {
        { // try
            const keysAndValues: ?*HashMap = Inheritance.upcast(?*HashMap, Inheritance.receiverOf(StdUtil.getInstance().?, "createHashMap").createHashMap());
            _ = Inheritance.call(keysAndValues.?, "put", .{ Inheritance.fieldPointer(WorkFlowData.getInstance().?, "NAME").*, name });
            _ = Inheritance.call(keysAndValues.?, "put", .{ Inheritance.fieldPointer(StoreFrontData.getInstance().?, "NAME").*, storeName });
            _ = Inheritance.callSuper(&self.base, "deleteWhere", .{ keysAndValues });
            if (Inheritance.call((jclinit_N67119: { Inheritance.clinit(LogConfigTypes); break :jclinit_N67119 Inheritance.Declaring(LogConfigTypes, "LOGGING").LOGGING; }).?, "contains", .{ Inheritance.fieldPointer(LogConfigTypeFactory.getInstance().?, "SQLLOGGING").* })) {
                _ = Inheritance.call(self.logUtil.?, "putF", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "SUCCESS").*, self, Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "delete").* });
            }
        }
        // catch (Exception e):
//             if (Inheritance.call((jclinit_N67260: { Inheritance.clinit(LogConfigTypes); break :jclinit_N67260 Inheritance.Declaring(LogConfigTypes, "LOGGING").LOGGING; }).?, "contains", .{ Inheritance.fieldPointer(LogConfigTypeFactory.getInstance().?, "SQLLOGGING").* })) {
//                 _ = Inheritance.call(self.logUtil.?, "put", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "FAILURE").*, self, Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "delete").*, e });
//             }
    }
    

    // throws Exception, LicensingException
    pub fn get2(self: *Self, name: ?*String, storeName: ?*String) ?*WorkFlowInterface {
        { // try
            const keysAndValues: ?*HashMap = Inheritance.upcast(?*HashMap, Inheritance.receiverOf(StdUtil.getInstance().?, "createHashMap").createHashMap());
            _ = Inheritance.call(keysAndValues.?, "put", .{ Inheritance.fieldPointer(WorkFlowData.getInstance().?, "NAME").*, name });
            _ = Inheritance.call(keysAndValues.?, "put", .{ Inheritance.fieldPointer(StoreFrontData.getInstance().?, "NAME").*, storeName });
            const hashMap: ?*HashMap = Inheritance.upcast(?*HashMap, Inheritance.callSuper(&self.base, "getRow", .{ keysAndValues }));
            return Inheritance.upcast(?*WorkFlowInterface, Inheritance.upcast(?*WorkFlowInterface, Inheritance.cast(?*WorkFlowInterface, Inheritance.call(DbWorkFlowFactory.getInstance().?, "getInstance", .{ self.abeClientInformation, hashMap }))));
        }
        // catch (LicensingException e):
//             if (Inheritance.call((jclinit_N67801: { Inheritance.clinit(LogConfigTypes); break :jclinit_N67801 Inheritance.Declaring(LogConfigTypes, "LOGGING").LOGGING; }).?, "contains", .{ Inheritance.fieldPointer(LogConfigTypeFactory.getInstance().?, "SQLLOGGING").* })) {
//                 _ = Inheritance.call(self.logUtil.?, "put", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "FAILURE").*, self, self.METHOD_GET, e });
//             }
//             std.debug.panic("{any}", .{e});
        // catch (Exception e):
//             if (Inheritance.call((jclinit_N67967: { Inheritance.clinit(LogConfigTypes); break :jclinit_N67967 Inheritance.Declaring(LogConfigTypes, "LOGGING").LOGGING; }).?, "contains", .{ Inheritance.fieldPointer(LogConfigTypeFactory.getInstance().?, "SQLLOGGING").* })) {
//                 _ = Inheritance.call(self.logUtil.?, "put", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "FAILURE").*, self, self.METHOD_GET, e });
//             }
//             std.debug.panic("{any}", .{e});
    }
    

    pub fn get(self: *Self, storeName: ?*String) ?*BasicArrayList {
        { // try
            const workFlowsVector: ?*BasicArrayList = Inheritance.upcast(?*BasicArrayList, BasicArrayListD.create());
            const keysAndValues: ?*HashMap = Inheritance.upcast(?*HashMap, Inheritance.receiverOf(StdUtil.getInstance().?, "createHashMap").createHashMap());
            _ = Inheritance.call(keysAndValues.?, "put", .{ Inheritance.fieldPointer(StoreFrontData.getInstance().?, "NAME").*, storeName });
            const hashMapVector: ?*BasicArrayList = Inheritance.upcast(?*BasicArrayList, Inheritance.callSuper(&self.base, "getRows", .{ keysAndValues }));
            const size: i32 = hashMapVector.?.size();
            {
                var i: i32 = 0;
                while (i < size) : (i += 1) {
                const workFlowHashMap: ?*HashMap = Inheritance.upcast(?*HashMap, Inheritance.cast(?*HashMap, Inheritance.call(hashMapVector.?, "get", .{ i })));
                if (!Object.isNull(workFlowHashMap)) {
                    _ = Inheritance.call(workFlowsVector.?, "add", .{ Inheritance.call(DbWorkFlowFactory.getInstance().?, "getInstance", .{ self.abeClientInformation, workFlowHashMap }) });
                }
                }
            }
            return Inheritance.upcast(?*BasicArrayList, workFlowsVector);
        }
        // catch (Exception e):
//             if (Inheritance.call((jclinit_N68725: { Inheritance.clinit(LogConfigTypes); break :jclinit_N68725 Inheritance.Declaring(LogConfigTypes, "LOGGING").LOGGING; }).?, "contains", .{ Inheritance.fieldPointer(LogConfigTypeFactory.getInstance().?, "SQLLOGGING").* })) {
//                 _ = Inheritance.call(self.logUtil.?, "put", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "FAILURE").*, self, self.METHOD_GET, e });
//             }
//             return null;
    }
    

    pub fn update(self: *Self, updatedValues: ?*HashMap) void {
        { // try
            const wherekeysAndValues: ?*HashMap = Inheritance.upcast(?*HashMap, Inheritance.receiverOf(StdUtil.getInstance().?, "createHashMap").createHashMap());
            _ = Inheritance.call(wherekeysAndValues.?, "put", .{ Inheritance.fieldPointer(WorkFlowData.getInstance().?, "NAME").*, Inheritance.cast(?*String, Inheritance.call(updatedValues.?, "get", .{ Inheritance.fieldPointer(WorkFlowData.getInstance().?, "NAME").* })) });
            _ = Inheritance.call(wherekeysAndValues.?, "put", .{ Inheritance.fieldPointer(StoreFrontData.getInstance().?, "NAME").*, Inheritance.cast(?*String, Inheritance.call(updatedValues.?, "get", .{ Inheritance.fieldPointer(StoreFrontData.getInstance().?, "NAME").* })) });
            _ = Inheritance.callSuper(&self.base, "updateWhere", .{ wherekeysAndValues, updatedValues });
        }
        // catch (Exception e):
//             if (Inheritance.call((jclinit_N69242: { Inheritance.clinit(LogConfigTypes); break :jclinit_N69242 Inheritance.Declaring(LogConfigTypes, "LOGGING").LOGGING; }).?, "contains", .{ Inheritance.fieldPointer(LogConfigTypeFactory.getInstance().?, "SQLLOGGING").* })) {
//                 _ = Inheritance.call(self.logUtil.?, "put", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "FAILURE").*, self, self.METHOD_UPDATE, e });
//             }
    }
    

    pub fn createTableStatement(self: *Self) ?*String {
        const workFlowData: ?*WorkFlowData = Inheritance.upcast(?*WorkFlowData, WorkFlowData.getInstance());
        const stringBuffer: ?*StringMaker = StringMaker.create();
        _ = Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(stringBuffer.?, "append", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(self, "sqlStrings").*.?, "CREATE_TABLE").* }).?, "append", .{ self.tableName }).?, "append", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(self, "sqlStrings").*.?, "START").* }).?, "append", .{ Inheritance.fieldPointer(workFlowData.?, "NAME").* }).?, "append", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(self, "sqlTypeStrings").*.?, "MAX_CHAR_COLUMN_NOT_NULL").* }).?, "append", .{ Inheritance.fieldPointer(StoreFrontData.getInstance().?, "NAME").* }).?, "append", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(self, "sqlTypeStrings").*.?, "MAX_CHAR_COLUMN_NOT_NULL").* }).?, "append", .{ (jclinit_N69812: { Inheritance.clinit(DynamicObjectData); break :jclinit_N69812 Inheritance.Declaring(DynamicObjectData, "NAME").NAME; }) }).?, "append", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(self, "sqlTypeStrings").*.?, "MAX_CHAR_COLUMN_NOT_NULL").* }).?, "append", .{ Inheritance.fieldPointer(workFlowData.?, "DATA").* }).?, "append", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(self, "sqlTypeStrings").*.?, "BLOB_NOT_NULL").* }).?, "append", .{ Inheritance.fieldPointer(EntryData.getInstance().?, "TIMECREATED").* }).?, "append", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(self, "sqlTypeStrings").*.?, "MAX_BIG_INT_UNSIGNED_NOT_NULL").* }).?, "append", .{ Inheritance.fieldPointer(EntryData.getInstance().?, "LASTMODIFIED").* }).?, "append", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(self, "sqlTypeStrings").*.?, "MAX_BIG_INT_UNSIGNED_NOT_NULL").* }).?, "append", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(self, "sqlStrings").*.?, "PRIMARY_KEY").* }).?, "append", .{ Inheritance.fieldPointer(workFlowData.?, "NAME").* }).?, "append", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(self, "sqlStrings").*.?, "END").* });
        return Inheritance.upcast(?*String, Object.toString(Object.of(stringBuffer)));
    }
    

    pub fn createTable(self: *Self) ?*String {
        return Inheritance.upcast(?*String, Inheritance.callSuper(&self.base, "createTable", .{ self.createTableStatement() }));
    }
    

    pub fn dropTable(self: *Self) ?*String {
        return Inheritance.upcast(?*String, Inheritance.receiver(&self.base, "dropTable").dropTable());
    }
};

