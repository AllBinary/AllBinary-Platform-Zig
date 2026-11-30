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
const Calendar = @import("java/util/Calendar.zig").Calendar;
const HashMap = @import("java/util/HashMap.zig").HashMap;
const BasicArrayList = @import("org/allbinary/util/BasicArrayList.zig").BasicArrayList;
const BasicArrayListD = @import("org/allbinary/util/BasicArrayListD.zig").BasicArrayListD;
// const HttpServletRequest = @import("javax/servlet/http/HttpServletRequest.zig").HttpServletRequest;
// const PageContext = @import("javax/servlet/jsp/PageContext.zig").PageContext;
const EntryData = @import("org/allbinary/business/entry/EntryData.zig").EntryData;
const BasicItemData = @import("org/allbinary/business/user/commerce/inventory/item/BasicItemData.zig").BasicItemData;
const SpecialItemData = @import("org/allbinary/business/user/commerce/inventory/item/special/SpecialItemData.zig").SpecialItemData;
const SpecialItemsEntityFactory = @import("org/allbinary/data/tables/user/commerce/inventory/item/special/SpecialItemsEntityFactory.zig").SpecialItemsEntityFactory;
const StdUtil = @import("org/allbinary/logic/StdUtil.zig").StdUtil;
const LogUtil = @import("org/allbinary/logic/communication/log/LogUtil.zig").LogUtil;
const StringMaker = @import("org/allbinary/logic/string/StringMaker.zig").StringMaker;
const CommonSeps = @import("org/allbinary/string/CommonSeps.zig").CommonSeps;
const LogConfigTypeFactory = @import("org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory.zig").LogConfigTypeFactory;
const LogConfigTypes = @import("org/allbinary/logic/communication/log/config/type/LogConfigTypes.zig").LogConfigTypes;
const ModifyTable = @import("admin/taghelpers/ModifyTable.zig").ModifyTable;
const Long = @import("java/lang/Long.zig").Long;
const Exception = @import("java/lang/Exception.zig").Exception;

pub const SpecialItemsRequestHelper = struct {
    const Self = @This();
    pub const java_name = "admin.taghelpers.SpecialItemsRequestHelper";
    base: ModifyTable = undefined,
    logUtil: ?*LogUtil = null,
    basicItemData: ?*BasicItemData = null,
    request: ?*HttpServletRequest = null,
    id: ?*String = null,
    enabled: ?*String = null,
    number: ?*String = null,
    startTime: ?*String = null,
    endTime: ?*String = null,
    price: ?*String = null,
    timeEntered: ?*String = null,
    lastModified: ?*String = null,

    fn initFields(this: *Self) void {
        this.logUtil = Inheritance.upcast(?*LogUtil, LogUtil.getInstance());
        this.basicItemData = Inheritance.upcast(?*BasicItemData, BasicItemData.getInstance());
        
        this.id = null;
        this.enabled = null;
        this.number = null;
        this.startTime = null;
        this.endTime = null;
        this.price = null;
        this.timeEntered = null;
        this.lastModified = null;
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
        Inheritance.construct(&this.base, "create", .{});
        this.initFields();
        this.request = Inheritance.upcast(@TypeOf(this.request), Inheritance.cast(?*HttpServletRequest, pageContext.?.getRequest()));
        _ = this.getFormData();
        Inheritance.bindOverrides(this);
    }
    

    pub fn getFormData(self: *Self) void {
        self.id = Inheritance.upcast(@TypeOf(self.id), Inheritance.call(self.request.?, "getParameter", .{ Inheritance.fieldPointer(self.basicItemData.?, "ID").* }));
        self.number = Inheritance.upcast(@TypeOf(self.number), Inheritance.call(self.request.?, "getParameter", .{ Inheritance.fieldPointer(self.basicItemData.?, "NUMBER").* }));
        self.enabled = Inheritance.upcast(@TypeOf(self.enabled), Inheritance.call(self.request.?, "getParameter", .{ Inheritance.fieldPointer(EntryData.getInstance().?, "ENABLE").* }));
        self.startTime = Inheritance.upcast(@TypeOf(self.startTime), Inheritance.call(self.request.?, "getParameter", .{ (jclinit_N66829: { Inheritance.clinit(SpecialItemData); break :jclinit_N66829 Inheritance.Declaring(SpecialItemData, "START_TIME").START_TIME; }) }));
        self.endTime = Inheritance.upcast(@TypeOf(self.endTime), Inheritance.call(self.request.?, "getParameter", .{ (jclinit_N66887: { Inheritance.clinit(SpecialItemData); break :jclinit_N66887 Inheritance.Declaring(SpecialItemData, "END_TIME").END_TIME; }) }));
        self.price = Inheritance.upcast(@TypeOf(self.price), Inheritance.call(self.request.?, "getParameter", .{ Inheritance.fieldPointer(self.basicItemData.?, "PRICE").* }));
        self.timeEntered = Inheritance.upcast(@TypeOf(self.timeEntered), Inheritance.call(self.request.?, "getParameter", .{ Inheritance.fieldPointer(EntryData.getInstance().?, "TIMECREATED").* }));
        self.lastModified = Inheritance.upcast(@TypeOf(self.lastModified), Inheritance.call(self.request.?, "getParameter", .{ Inheritance.fieldPointer(EntryData.getInstance().?, "LASTMODIFIED").* }));
    }
    

    pub fn getHashMap(self: *Self) ?*HashMap {
        const values: ?*HashMap = Inheritance.upcast(?*HashMap, Inheritance.receiverOf(StdUtil.getInstance().?, "createHashMap").createHashMap());
        _ = Inheritance.call(values.?, "put", .{ Inheritance.fieldPointer(self.basicItemData.?, "ID").*, self.id });
        _ = Inheritance.call(values.?, "put", .{ Inheritance.fieldPointer(self.basicItemData.?, "NUMBER").*, self.number });
        _ = Inheritance.call(values.?, "put", .{ Inheritance.fieldPointer(EntryData.getInstance().?, "ENABLE").*, self.enabled });
        _ = Inheritance.call(values.?, "put", .{ (jclinit_N67351: { Inheritance.clinit(SpecialItemData); break :jclinit_N67351 Inheritance.Declaring(SpecialItemData, "START_TIME").START_TIME; }), self.startTime });
        _ = Inheritance.call(values.?, "put", .{ (jclinit_N67401: { Inheritance.clinit(SpecialItemData); break :jclinit_N67401 Inheritance.Declaring(SpecialItemData, "END_TIME").END_TIME; }), self.endTime });
        _ = Inheritance.call(values.?, "put", .{ Inheritance.fieldPointer(self.basicItemData.?, "PRICE").*, self.price });
        const calendar: ?*Calendar = Inheritance.upcast(?*Calendar, Calendar.getInstance());
        const time: ?*String = Inheritance.callStatic(String, "create1", .{ String.valueOf(Inheritance.callStatic(Long, "create1", .{ calendar.?.getTimeInMillis() })) });
        _ = Inheritance.call(values.?, "put", .{ Inheritance.fieldPointer(EntryData.getInstance().?, "LASTMODIFIED").*, time });
        return Inheritance.upcast(?*HashMap, values);
    }
    

    pub fn insert(self: *Self) ?*String {
        { // try
            const calendar: ?*Calendar = Inheritance.upcast(?*Calendar, Calendar.getInstance());
            const time: ?*String = Inheritance.callStatic(String, "create1", .{ String.valueOf(Inheritance.callStatic(Long, "create1", .{ calendar.?.getTimeInMillis() })) });
            const values: ?*BasicArrayList = Inheritance.upcast(?*BasicArrayList, BasicArrayListD.create());
            _ = Inheritance.call(values.?, "add", .{ self.id });
            _ = Inheritance.call(values.?, "add", .{ self.number });
            _ = Inheritance.call(values.?, "add", .{ self.enabled });
            _ = Inheritance.call(values.?, "add", .{ self.startTime });
            _ = Inheritance.call(values.?, "add", .{ self.endTime });
            _ = Inheritance.call(values.?, "add", .{ self.price });
            _ = Inheritance.call(values.?, "add", .{ time });
            _ = Inheritance.call(values.?, "add", .{ time });
            _ = Inheritance.call(Inheritance.receiverOf(SpecialItemsEntityFactory.getInstance().?, "getSpecialItemsEntityInstance").getSpecialItemsEntityInstance().?, "insert", .{ values });
            const success: ?*String = Inheritance.upcast(?*String, String.plus(String.plus(String.literal("Successfully inserted "), self.id), String.literal(" into items table")));
            if (Inheritance.call((jclinit_N68252: { Inheritance.clinit(LogConfigTypes); break :jclinit_N68252 Inheritance.Declaring(LogConfigTypes, "LOGGING").LOGGING; }).?, "contains", .{ Inheritance.fieldPointer(LogConfigTypeFactory.getInstance().?, "SQLTAGS").* })) {
                _ = Inheritance.call(self.logUtil.?, "putF", .{ success, self, String.literal("insert()") });
            }
            return Inheritance.upcast(?*String, success);
        }
        // catch (Exception e):
//             const @"error": ?*String = Inheritance.upcast(?*String, String.plus(String.plus(String.literal("Failed to insert "), self.id), String.literal(" into items table"))); _ = @"error";
//             if (Inheritance.call((jclinit_N68435: { Inheritance.clinit(LogConfigTypes); break :jclinit_N68435 Inheritance.Declaring(LogConfigTypes, "LOGGING").LOGGING; }).?, "contains", .{ Inheritance.fieldPointer(LogConfigTypeFactory.getInstance().?, "SQLTAGSERROR").* })) {
//                 _ = Inheritance.call(self.logUtil.?, "put", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "EXCEPTION").*, self, String.literal("inserts()"), e });
//             }
//             return Inheritance.upcast(?*String, @"error");
    }
    

    pub fn delete(self: *Self) ?*String {
        { // try
            _ = Inheritance.call(Inheritance.receiverOf(SpecialItemsEntityFactory.getInstance().?, "getSpecialItemsEntityInstance").getSpecialItemsEntityInstance().?, "delete", .{ self.id });
            const success: ?*String = String.literal("Successfully deleted");
            if (Inheritance.call((jclinit_N68710: { Inheritance.clinit(LogConfigTypes); break :jclinit_N68710 Inheritance.Declaring(LogConfigTypes, "LOGGING").LOGGING; }).?, "contains", .{ Inheritance.fieldPointer(LogConfigTypeFactory.getInstance().?, "SQLTAGS").* })) {
                _ = Inheritance.call(self.logUtil.?, "putF", .{ success, self, String.literal("delete()") });
            }
            return Inheritance.upcast(?*String, success);
        }
        // catch (Exception e):
//             const @"error": ?*String = String.literal("Failed to delete"); _ = @"error";
//             if (Inheritance.call((jclinit_N68868: { Inheritance.clinit(LogConfigTypes); break :jclinit_N68868 Inheritance.Declaring(LogConfigTypes, "LOGGING").LOGGING; }).?, "contains", .{ Inheritance.fieldPointer(LogConfigTypeFactory.getInstance().?, "SQLTAGSERROR").* })) {
//                 _ = Inheritance.call(self.logUtil.?, "put", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "EXCEPTION").*, self, String.literal("delete()"), e });
//             }
//             return Inheritance.upcast(?*String, @"error");
    }
    

    pub fn update(self: *Self) ?*String {
        { // try
            const success: ?*String = String.literal("Update Successful");
            const values: ?*HashMap = Inheritance.upcast(?*HashMap, self.getHashMap());
            _ = Inheritance.call(Inheritance.receiverOf(SpecialItemsEntityFactory.getInstance().?, "getSpecialItemsEntityInstance").getSpecialItemsEntityInstance().?, "update", .{ values });
            if (Inheritance.call((jclinit_N69178: { Inheritance.clinit(LogConfigTypes); break :jclinit_N69178 Inheritance.Declaring(LogConfigTypes, "LOGGING").LOGGING; }).?, "contains", .{ Inheritance.fieldPointer(LogConfigTypeFactory.getInstance().?, "SQLTAGS").* })) {
                _ = Inheritance.call(self.logUtil.?, "putF", .{ Object.toString(Object.of(Inheritance.call(Inheritance.call(Inheritance.call(StringMaker.create(), "append", .{ self.id }).?, "append", .{ Inheritance.fieldPointer(CommonSeps.getInstance().?, "SPACE").* }).?, "append", .{ success }))), self, String.literal("update()") });
            }
            return Inheritance.upcast(?*String, success);
        }
        // catch (Exception e):
//             const @"error": ?*String = Inheritance.upcast(?*String, String.plus(String.literal("Failed to update: "), self.id)); _ = @"error";
//             if (Inheritance.call((jclinit_N69440: { Inheritance.clinit(LogConfigTypes); break :jclinit_N69440 Inheritance.Declaring(LogConfigTypes, "LOGGING").LOGGING; }).?, "contains", .{ Inheritance.fieldPointer(LogConfigTypeFactory.getInstance().?, "SQLTAGSERROR").* })) {
//                 _ = Inheritance.call(self.logUtil.?, "put", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "EXCEPTION").*, self, String.literal("update()"), e });
//             }
//             return Inheritance.upcast(?*String, @"error");
    }
};

