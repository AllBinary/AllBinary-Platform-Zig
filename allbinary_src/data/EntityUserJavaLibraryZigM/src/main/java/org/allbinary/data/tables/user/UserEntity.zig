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
// package org.allbinary.data.tables.user

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const HashMap = @import("java/util/HashMap.zig").HashMap;
const BasicArrayList = @import("org/allbinary/util/BasicArrayList.zig").BasicArrayList;
const BasicArrayListD = @import("org/allbinary/util/BasicArrayListD.zig").BasicArrayListD;
const StoreFrontData = @import("org/allbinary/business/context/modules/storefront/StoreFrontData.zig").StoreFrontData;
const StoreFrontInterface = @import("org/allbinary/business/context/modules/storefront/StoreFrontInterface.zig").StoreFrontInterface;
const EntryData = @import("org/allbinary/business/entry/EntryData.zig").EntryData;
const UserDbInitInfo = @import("org/allbinary/business/init/db/UserDbInitInfo.zig").UserDbInitInfo;
const CreateUserFactory = @import("org/allbinary/business/user/CreateUserFactory.zig").CreateUserFactory;
const UserData = @import("org/allbinary/business/user/UserData.zig").UserData;
const UserInterface = @import("org/allbinary/business/user/UserInterface.zig").UserInterface;
const User = @import("org/allbinary/business/user/modules/User.zig").User;
const UserRole = @import("org/allbinary/business/user/role/UserRole.zig").UserRole;
const UserRoleData = @import("org/allbinary/business/user/role/UserRoleData.zig").UserRoleData;
const UserRoleFactory = @import("org/allbinary/business/user/role/UserRoleFactory.zig").UserRoleFactory;
const GLOBALS2 = @import("org/allbinary/globals/GLOBALS2.zig").GLOBALS2;
const StdUtil = @import("org/allbinary/logic/StdUtil.zig").StdUtil;
const LogUtil = @import("org/allbinary/logic/communication/log/LogUtil.zig").LogUtil;
const AbSqlBean = @import("org/allbinary/logic/communication/sql/AbSqlBean.zig").AbSqlBean;
const SuperCrypt = @import("org/allbinary/logic/control/crypt/SuperCrypt.zig").SuperCrypt;
const StringMaker = @import("org/allbinary/logic/string/StringMaker.zig").StringMaker;
const CommonSeps = @import("org/allbinary/string/CommonSeps.zig").CommonSeps;
const LogConfigTypeFactory = @import("org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory.zig").LogConfigTypeFactory;
const LogConfigTypes = @import("org/allbinary/logic/communication/log/config/type/LogConfigTypes.zig").LogConfigTypes;
const UserEntityInterface = @import("org/allbinary/data/tables/user/UserEntityInterface.zig").UserEntityInterface;
const Integer = @import("java/lang/Integer.zig").Integer;
const Exception = @import("java/lang/Exception.zig").Exception;

pub const UserEntity = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.data.tables.user.UserEntity";
    pub const java_interfaces = .{ UserEntityInterface };
    base: AbSqlBean = undefined,
    logUtil: ?*LogUtil = null,
    tableName: ?*String = null,
    COMMAND_SUCCESS_FOR_USER: ?*String = null,
    PASSWORD_LABEL: ?*String = null,
    EQUALS: ?*String = null,
    COMMAND_SUCCESS_BUT_LOGIN_FAILED: ?*String = null,
    INVALID_PASSWORD_LABEL: ?*String = null,
    NOT_EQUAL: ?*String = null,
    END_QUOTES: ?*String = null,
    // Implements UserEntityInterface

    fn initFields(this: *Self) void {
        this.logUtil = Inheritance.upcast(?*LogUtil, LogUtil.getInstance());
        this.tableName = String.literal("user");
        this.COMMAND_SUCCESS_FOR_USER = String.literal("Command Success for user: ");
        this.PASSWORD_LABEL = String.literal(" Password: ");
        this.EQUALS = String.literal("==");
        this.COMMAND_SUCCESS_BUT_LOGIN_FAILED = String.literal("Command Success but login failed for user: ");
        this.INVALID_PASSWORD_LABEL = String.literal(" Password: \n\"");
        this.NOT_EQUAL = String.literal("\"!=\"");
        this.END_QUOTES = Inheritance.upcast(?*String, Inheritance.fieldPointer(CommonSeps.getInstance().?, "QUOTE").*);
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
            if (Inheritance.call((jclinit_N66852: { Inheritance.clinit(LogConfigTypes); break :jclinit_N66852 Inheritance.Declaring(LogConfigTypes, "LOGGING").LOGGING; }).?, "contains", .{ Inheritance.fieldPointer(LogConfigTypeFactory.getInstance().?, "SQLLOGGING").* })) {
                _ = Inheritance.call(self.logUtil.?, "putF", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "SUCCESS").*, self, Inheritance.Declaring(Self, "INSERT").INSERT });
            }
        }
        // catch (Exception e):
//             if (Inheritance.call((jclinit_N66982: { Inheritance.clinit(LogConfigTypes); break :jclinit_N66982 Inheritance.Declaring(LogConfigTypes, "LOGGING").LOGGING; }).?, "contains", .{ Inheritance.fieldPointer(LogConfigTypeFactory.getInstance().?, "SQLLOGGING").* })) {
//                 _ = Inheritance.call(self.logUtil.?, "put", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "FAILURE").*, self, Inheritance.Declaring(Self, "INSERT").INSERT, e });
//             }
    }
    

    // throws Exception
    pub fn getAdministrators(self: *Self) ?*BasicArrayList {
        return Inheritance.upcast(?*BasicArrayList, Inheritance.call(self, "getUsersWithRole", .{ Inheritance.fieldPointer(UserRoleFactory.getInstance().?, "ADMINISTRATOR").* }));
    }
    

    // throws Exception
    pub fn getStoreManagers(self: *Self, storeFrontInterface: ?*StoreFrontInterface) ?*BasicArrayList {
        const keysAndValues: ?*HashMap = Inheritance.upcast(?*HashMap, Inheritance.receiverOf(StdUtil.getInstance().?, "createHashMap").createHashMap());
        const usersVector: ?*BasicArrayList = Inheritance.upcast(?*BasicArrayList, BasicArrayListD.create());
        _ = Inheritance.call(keysAndValues.?, "put", .{ Object.toString(Object.of((jclinit_N67365: { Inheritance.clinit(UserRoleData); break :jclinit_N67365 Inheritance.Declaring(UserRoleData, "NAME").NAME; }))), Object.toString(Object.of(Inheritance.fieldPointer(UserRoleFactory.getInstance().?, "STOREMANAGER").*)) });
        _ = Inheritance.call(keysAndValues.?, "put", .{ (jclinit_N67437: { Inheritance.clinit(UserData); break :jclinit_N67437 Inheritance.Declaring(UserData, "PERMISSIONS").PERMISSIONS; }), Inheritance.receiver(storeFrontInterface.?, "getName").getName() });
        const usersHashMapVector: ?*BasicArrayList = Inheritance.upcast(?*BasicArrayList, Inheritance.callSuper(&self.base, "getRows", .{ keysAndValues }));
        const size: i32 = usersHashMapVector.?.size();
        {
            var i: i32 = 0;
            while (i < size) : (i += 1) {
            const userHashMap: ?*HashMap = Inheritance.upcast(?*HashMap, Inheritance.cast(?*HashMap, Inheritance.call(usersHashMapVector.?, "get", .{ i })));
            if (!Object.isNull(userHashMap)) {
                _ = Inheritance.call(usersVector.?, "add", .{ Inheritance.callStatic(User, "create1", .{ userHashMap }) });
            }
            }
        }
        return Inheritance.upcast(?*BasicArrayList, usersVector);
    }
    

    // throws Exception
    pub fn getCustomers(self: *Self) ?*BasicArrayList {
        return Inheritance.upcast(?*BasicArrayList, Inheritance.call(self, "getUsersWithRole", .{ Inheritance.fieldPointer(UserRoleFactory.getInstance().?, "CUSTOMER").* }));
    }
    

    // throws Exception
    pub fn getUsersWithRole(self: *Self, userRole: ?*UserRole) ?*BasicArrayList {
        const keysAndValues: ?*HashMap = Inheritance.upcast(?*HashMap, Inheritance.receiverOf(StdUtil.getInstance().?, "createHashMap").createHashMap());
        const usersVector: ?*BasicArrayList = Inheritance.upcast(?*BasicArrayList, BasicArrayListD.create());
        _ = Inheritance.call(keysAndValues.?, "put", .{ Object.toString(Object.of((jclinit_N68039: { Inheritance.clinit(UserRoleData); break :jclinit_N68039 Inheritance.Declaring(UserRoleData, "NAME").NAME; }))), Object.toString(Object.of(userRole)) });
        const usersHashMapVector: ?*BasicArrayList = Inheritance.upcast(?*BasicArrayList, Inheritance.callSuper(&self.base, "getRows", .{ keysAndValues }));
        const size: i32 = usersHashMapVector.?.size();
        {
            var index: i32 = 0;
            while (index < size) : (index += 1) {
            const userHashMap: ?*HashMap = Inheritance.upcast(?*HashMap, Inheritance.cast(?*HashMap, Inheritance.call(usersHashMapVector.?, "get", .{ index })));
            if (!Object.isNull(userHashMap)) {
                _ = Inheritance.call(usersVector.?, "add", .{ Inheritance.callStatic(User, "create1", .{ userHashMap }) });
            }
            }
        }
        return Inheritance.upcast(?*BasicArrayList, usersVector);
    }
    

    // throws Exception
    pub fn getUsers(self: *Self, storeFrontInterface: ?*StoreFrontInterface) ?*BasicArrayList {
        const keysAndValues: ?*HashMap = Inheritance.upcast(?*HashMap, Inheritance.receiverOf(StdUtil.getInstance().?, "createHashMap").createHashMap());
        const usersVector: ?*BasicArrayList = Inheritance.upcast(?*BasicArrayList, BasicArrayListD.create());
        _ = Inheritance.call(keysAndValues.?, "put", .{ Inheritance.fieldPointer(StoreFrontData.getInstance().?, "NAME").*, Inheritance.receiver(storeFrontInterface.?, "getName").getName() });
        const usersHashMapVector: ?*BasicArrayList = Inheritance.upcast(?*BasicArrayList, Inheritance.callSuper(&self.base, "getRows", .{ keysAndValues }));
        const size: i32 = usersHashMapVector.?.size();
        {
            var index: i32 = 0;
            while (index < size) : (index += 1) {
            const userHashMap: ?*HashMap = Inheritance.upcast(?*HashMap, Inheritance.cast(?*HashMap, Inheritance.call(usersHashMapVector.?, "get", .{ index })));
            if (!Object.isNull(userHashMap)) {
                _ = Inheritance.call(usersVector.?, "add", .{ Inheritance.callStatic(User, "create1", .{ userHashMap }) });
            }
            }
        }
        return Inheritance.upcast(?*BasicArrayList, usersVector);
    }
    

    // throws Exception
    pub fn getUser(self: *Self, userName: ?*String) ?*UserInterface {
        const row: ?*HashMap = Inheritance.upcast(?*HashMap, Inheritance.receiverOf(StdUtil.getInstance().?, "createHashMap").createHashMap());
        _ = Inheritance.call(row.?, "put", .{ (jclinit_N69047: { Inheritance.clinit(UserData); break :jclinit_N69047 Inheritance.Declaring(UserData, "USERNAME").USERNAME; }), userName });
        const userHashMap: ?*HashMap = Inheritance.upcast(?*HashMap, Inheritance.callSuper(&self.base, "getRow", .{ row }));
        if (!Object.isNull(userHashMap)) {
            return Inheritance.upcast(?*UserInterface, Inheritance.callStatic(CreateUserFactory, "getInstance", .{ userHashMap }));
        } else {
            return null;
        }
    }
    

    pub fn deleteWhere(self: *Self, key: ?*String, value: ?*String) void {
        { // try
            _ = Inheritance.callSuper(&self.base, "deleteWhere", .{ key, value });
            if (Inheritance.call((jclinit_N69308: { Inheritance.clinit(LogConfigTypes); break :jclinit_N69308 Inheritance.Declaring(LogConfigTypes, "LOGGING").LOGGING; }).?, "contains", .{ Inheritance.fieldPointer(LogConfigTypeFactory.getInstance().?, "SQLLOGGING").* })) {
                _ = Inheritance.call(self.logUtil.?, "putF", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "SUCCESS").*, self, String.literal("deleteWhere") });
            }
        }
        // catch (Exception e):
//             if (Inheritance.call((jclinit_N69434: { Inheritance.clinit(LogConfigTypes); break :jclinit_N69434 Inheritance.Declaring(LogConfigTypes, "LOGGING").LOGGING; }).?, "contains", .{ Inheritance.fieldPointer(LogConfigTypeFactory.getInstance().?, "SQLLOGGING").* })) {
//                 _ = Inheritance.call(self.logUtil.?, "put", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "FAILURE").*, self, String.literal("deleteWhere"), e });
//             }
    }
    

    pub fn login(self: *Self, userName: ?*String, password: ?*String) ?*String {
        { // try
            var isUserNameAndPasswordCorrect: i32 = 0;
            const result: ?*String = Inheritance.upcast(?*String, Inheritance.callSuper(&self.base, "getField", .{ (jclinit_N69688: { Inheritance.clinit(UserData); break :jclinit_N69688 Inheritance.Declaring(UserData, "USERNAME").USERNAME; }), userName, (jclinit_N69712: { Inheritance.clinit(UserData); break :jclinit_N69712 Inheritance.Declaring(UserData, "PASSWORD").PASSWORD; }) }));
            const encryption: ?*String = Inheritance.upcast(?*String, Inheritance.callSuper(&self.base, "getField", .{ (jclinit_N69769: { Inheritance.clinit(UserData); break :jclinit_N69769 Inheritance.Declaring(UserData, "USERNAME").USERNAME; }), userName, Inheritance.fieldPointer(EntryData.getInstance().?, "ENCRYPTION").* }));
            if (!Object.isNull(encryption) and Inheritance.call(encryption.?, "compareTo", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(self, "stringUtil").*.?, "EMPTY_STRING").* }) != 0) {
                isUserNameAndPasswordCorrect = Inheritance.call(result.?, "compareTo", .{ Inheritance.call(Inheritance.callStatic(SuperCrypt, "create1", .{ Inheritance.callStatic(Integer, "create1", .{ encryption }).intValue() }), "encrypt", .{ password }) });
            } else {
                if (Inheritance.call((jclinit_N69921: { Inheritance.clinit(LogConfigTypes); break :jclinit_N69921 Inheritance.Declaring(LogConfigTypes, "LOGGING").LOGGING; }).?, "contains", .{ Inheritance.fieldPointer(LogConfigTypeFactory.getInstance().?, "SQLLOGGING").* })) {
                    _ = Inheritance.call(self.logUtil.?, "putF", .{ String.plus(String.plus(String.literal("Command Success but login failed for user: "), userName), String.literal(" because user did not exist")), self, String.literal("login") });
                }
                return Inheritance.upcast(?*String, Inheritance.upcast(?*String, (jclinit_N70035: { Inheritance.clinit(GLOBALS2); break :jclinit_N70035 Inheritance.Declaring(GLOBALS2, "LOGINFAILED").LOGINFAILED; })));
            }
            if (isUserNameAndPasswordCorrect == 0) {
                if (Inheritance.call((jclinit_N70654: { Inheritance.clinit(LogConfigTypes); break :jclinit_N70654 Inheritance.Declaring(LogConfigTypes, "LOGGING").LOGGING; }).?, "contains", .{ Inheritance.fieldPointer(LogConfigTypeFactory.getInstance().?, "SQLLOGGING").* })) {
                    const stringBuffer: ?*StringMaker = StringMaker.create();
                    _ = Inheritance.call(stringBuffer.?, "append", .{ self.COMMAND_SUCCESS_FOR_USER });
                    _ = Inheritance.call(stringBuffer.?, "append", .{ userName });
                    _ = Inheritance.call(stringBuffer.?, "append", .{ self.PASSWORD_LABEL });
                    _ = Inheritance.call(stringBuffer.?, "append", .{ password });
                    _ = Inheritance.call(stringBuffer.?, "append", .{ self.EQUALS });
                    _ = Inheritance.call(stringBuffer.?, "append", .{ result });
                    _ = Inheritance.call(self.logUtil.?, "putF", .{ Object.toString(Object.of(stringBuffer)), self, String.literal("login") });
                }
                return Inheritance.upcast(?*String, Inheritance.upcast(?*String, (jclinit_N70992: { Inheritance.clinit(GLOBALS2); break :jclinit_N70992 Inheritance.Declaring(GLOBALS2, "LOGINSUCCESS").LOGINSUCCESS; })));
            } else {
                if (Inheritance.call((jclinit_N70191: { Inheritance.clinit(LogConfigTypes); break :jclinit_N70191 Inheritance.Declaring(LogConfigTypes, "LOGGING").LOGGING; }).?, "contains", .{ Inheritance.fieldPointer(LogConfigTypeFactory.getInstance().?, "SQLLOGGING").* })) {
                    const stringBuffer: ?*StringMaker = StringMaker.create();
                    _ = Inheritance.call(stringBuffer.?, "append", .{ self.COMMAND_SUCCESS_BUT_LOGIN_FAILED });
                    _ = Inheritance.call(stringBuffer.?, "append", .{ userName });
                    _ = Inheritance.call(stringBuffer.?, "append", .{ self.INVALID_PASSWORD_LABEL });
                    _ = Inheritance.call(stringBuffer.?, "append", .{ Inheritance.call(Inheritance.callStatic(SuperCrypt, "create1", .{ Inheritance.callStatic(Integer, "create1", .{ encryption }).intValue() }), "encrypt", .{ password }) });
                    _ = Inheritance.call(stringBuffer.?, "append", .{ self.NOT_EQUAL });
                    _ = Inheritance.call(stringBuffer.?, "append", .{ result });
                    _ = Inheritance.call(stringBuffer.?, "append", .{ self.END_QUOTES });
                    _ = Inheritance.call(self.logUtil.?, "putF", .{ Object.toString(Object.of(stringBuffer)), self, String.literal("login") });
                }
                return Inheritance.upcast(?*String, Inheritance.upcast(?*String, (jclinit_N70620: { Inheritance.clinit(GLOBALS2); break :jclinit_N70620 Inheritance.Declaring(GLOBALS2, "LOGINFAILED").LOGINFAILED; })));
            }
        }
        // catch (Exception e):
//             if (Inheritance.call((jclinit_N71034: { Inheritance.clinit(LogConfigTypes); break :jclinit_N71034 Inheritance.Declaring(LogConfigTypes, "LOGGING").LOGGING; }).?, "contains", .{ Inheritance.fieldPointer(LogConfigTypeFactory.getInstance().?, "SQLLOGGING").* })) {
//                 _ = Inheritance.call(self.logUtil.?, "put", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "FAILURE").*, self, String.literal("login"), e });
//             }
//             return String.literal("Error");
    }
    

    pub fn update(self: *Self, userName: ?*String, updatedValues: ?*HashMap) void {
        _ = Inheritance.callSuper(&self.base, "updateWhere", .{ (jclinit_N71262: { Inheritance.clinit(UserData); break :jclinit_N71262 Inheritance.Declaring(UserData, "USERNAME").USERNAME; }), userName, updatedValues });
    }
    

    pub fn dropTables(self: *Self) ?*String {
        return Inheritance.upcast(?*String, Inheritance.receiver(&self.base, "dropTable").dropTable());
    }
    

    pub fn createTableStatement(self: *Self) ?*String {
        const entryData: ?*EntryData = Inheritance.upcast(?*EntryData, EntryData.getInstance());
        const stringBuffer: ?*StringMaker = StringMaker.create();
        _ = Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(stringBuffer.?, "append", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(self, "sqlStrings").*.?, "CREATE_TABLE").* }).?, "append", .{ self.tableName }).?, "append", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(self, "sqlStrings").*.?, "START").* }).?, "append", .{ (jclinit_N71967: { Inheritance.clinit(UserData); break :jclinit_N71967 Inheritance.Declaring(UserData, "USERNAME").USERNAME; }) }).?, "append", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(self, "sqlTypeStrings").*.?, "MAX_CHAR_COLUMN_NOT_NULL").* }).?, "append", .{ (jclinit_N72010: { Inheritance.clinit(UserData); break :jclinit_N72010 Inheritance.Declaring(UserData, "PREFIXNAME").PREFIXNAME; }) }).?, "append", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(self, "sqlTypeStrings").*.?, "MAX_CHAR_COLUMN").* }).?, "append", .{ (jclinit_N72053: { Inheritance.clinit(UserData); break :jclinit_N72053 Inheritance.Declaring(UserData, "FIRSTNAME").FIRSTNAME; }) }).?, "append", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(self, "sqlTypeStrings").*.?, "MAX_CHAR_COLUMN").* }).?, "append", .{ (jclinit_N72096: { Inheritance.clinit(UserData); break :jclinit_N72096 Inheritance.Declaring(UserData, "LASTNAME").LASTNAME; }) }).?, "append", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(self, "sqlTypeStrings").*.?, "MAX_CHAR_COLUMN").* }).?, "append", .{ (jclinit_N72139: { Inheritance.clinit(UserData); break :jclinit_N72139 Inheritance.Declaring(UserData, "MIDDLENAME").MIDDLENAME; }) }).?, "append", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(self, "sqlTypeStrings").*.?, "MAX_CHAR_COLUMN").* }).?, "append", .{ (jclinit_N72182: { Inheritance.clinit(UserData); break :jclinit_N72182 Inheritance.Declaring(UserData, "SUFFIXNAME").SUFFIXNAME; }) }).?, "append", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(self, "sqlTypeStrings").*.?, "MAX_CHAR_COLUMN").* }).?, "append", .{ (jclinit_N72225: { Inheritance.clinit(UserData); break :jclinit_N72225 Inheritance.Declaring(UserData, "COMPANY").COMPANY; }) }).?, "append", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(self, "sqlTypeStrings").*.?, "MAX_CHAR_COLUMN").* }).?, "append", .{ (jclinit_N72268: { Inheritance.clinit(UserData); break :jclinit_N72268 Inheritance.Declaring(UserData, "POSITIONATCOMPANY").POSITIONATCOMPANY; }) }).?, "append", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(self, "sqlTypeStrings").*.?, "MAX_CHAR_COLUMN").* }).?, "append", .{ (jclinit_N72311: { Inheritance.clinit(UserData); break :jclinit_N72311 Inheritance.Declaring(UserData, "MAINEMAIL").MAINEMAIL; }) }).?, "append", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(self, "sqlTypeStrings").*.?, "MAX_CHAR_COLUMN_NOT_NULL").* }).?, "append", .{ (jclinit_N72354: { Inheritance.clinit(UserData); break :jclinit_N72354 Inheritance.Declaring(UserData, "SECONDARYEMAIL").SECONDARYEMAIL; }) }).?, "append", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(self, "sqlTypeStrings").*.?, "MAX_CHAR_COLUMN").* }).?, "append", .{ (jclinit_N72397: { Inheritance.clinit(UserData); break :jclinit_N72397 Inheritance.Declaring(UserData, "HOMEPHONE").HOMEPHONE; }) }).?, "append", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(self, "sqlTypeStrings").*.?, "MAX_CHAR_COLUMN").* }).?, "append", .{ (jclinit_N72440: { Inheritance.clinit(UserData); break :jclinit_N72440 Inheritance.Declaring(UserData, "CELLPHONE").CELLPHONE; }) }).?, "append", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(self, "sqlTypeStrings").*.?, "MAX_CHAR_COLUMN").* }).?, "append", .{ (jclinit_N72483: { Inheritance.clinit(UserData); break :jclinit_N72483 Inheritance.Declaring(UserData, "WORKPHONE").WORKPHONE; }) }).?, "append", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(self, "sqlTypeStrings").*.?, "MAX_CHAR_COLUMN").* }).?, "append", .{ (jclinit_N72526: { Inheritance.clinit(UserData); break :jclinit_N72526 Inheritance.Declaring(UserData, "OTHERCONTACT").OTHERCONTACT; }) }).?, "append", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(self, "sqlTypeStrings").*.?, "MAX_CHAR_COLUMN").* }).?, "append", .{ (jclinit_N72569: { Inheritance.clinit(UserData); break :jclinit_N72569 Inheritance.Declaring(UserData, "ELECTRONICDEVICE").ELECTRONICDEVICE; }) }).?, "append", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(self, "sqlTypeStrings").*.?, "MAX_CHAR_COLUMN").* }).?, "append", .{ (jclinit_N72612: { Inheritance.clinit(UserData); break :jclinit_N72612 Inheritance.Declaring(UserData, "FAX").FAX; }) }).?, "append", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(self, "sqlTypeStrings").*.?, "MAX_CHAR_COLUMN").* }).?, "append", .{ Object.toString(Object.of((jclinit_N72662: { Inheritance.clinit(UserRoleData); break :jclinit_N72662 Inheritance.Declaring(UserRoleData, "NAME").NAME; }))) }).?, "append", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(self, "sqlTypeStrings").*.?, "MAX_CHAR_COLUMN_NOT_NULL").* }).?, "append", .{ (jclinit_N72706: { Inheritance.clinit(UserData); break :jclinit_N72706 Inheritance.Declaring(UserData, "CONFIGURATION").CONFIGURATION; }) }).?, "append", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(self, "sqlTypeStrings").*.?, "BLOB_NOT_NULL").* }).?, "append", .{ (jclinit_N72749: { Inheritance.clinit(UserData); break :jclinit_N72749 Inheritance.Declaring(UserData, "PERMISSIONS").PERMISSIONS; }) }).?, "append", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(self, "sqlTypeStrings").*.?, "MAX_CHAR_COLUMN").* }).?, "append", .{ Inheritance.fieldPointer(entryData.?, "ENCRYPTION").* }).?, "append", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(self, "sqlTypeStrings").*.?, "MAX_BIG_INT_UNSIGNED_NOT_NULL").* }).?, "append", .{ (jclinit_N72835: { Inheritance.clinit(UserData); break :jclinit_N72835 Inheritance.Declaring(UserData, "SECRET").SECRET; }) }).?, "append", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(self, "sqlTypeStrings").*.?, "MAX_CHAR_COLUMN").* }).?, "append", .{ (jclinit_N72878: { Inheritance.clinit(UserData); break :jclinit_N72878 Inheritance.Declaring(UserData, "PASSWORD").PASSWORD; }) }).?, "append", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(self, "sqlTypeStrings").*.?, "MAX_CHAR_COLUMN_NOT_NULL").* }).?, "append", .{ Inheritance.fieldPointer(entryData.?, "ENABLE").* }).?, "append", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(self, "sqlTypeStrings").*.?, "MAX_CHAR_COLUMN").* }).?, "append", .{ Inheritance.fieldPointer(entryData.?, "TIMECREATED").* }).?, "append", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(self, "sqlTypeStrings").*.?, "MAX_BIG_INT_UNSIGNED_NOT_NULL").* }).?, "append", .{ Inheritance.fieldPointer(entryData.?, "LASTMODIFIED").* }).?, "append", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(self, "sqlTypeStrings").*.?, "MAX_BIG_INT_UNSIGNED_NOT_NULL").* }).?, "append", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(self, "sqlStrings").*.?, "PRIMARY_KEY").* }).?, "append", .{ (jclinit_N73073: { Inheritance.clinit(UserData); break :jclinit_N73073 Inheritance.Declaring(UserData, "USERNAME").USERNAME; }) }).?, "append", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(self, "sqlStrings").*.?, "END").* });
        return Inheritance.upcast(?*String, Object.toString(Object.of(stringBuffer)));
    }
    

    pub fn createTable(self: *Self) ?*String {
        return Inheritance.upcast(?*String, Inheritance.callSuper(&self.base, "createTable", .{ self.createTableStatement() }));
    }
    

    pub fn dropTable(self: *Self) ?*String {
        return Inheritance.upcast(?*String, Inheritance.receiver(&self.base, "dropTable").dropTable());
    }
};

