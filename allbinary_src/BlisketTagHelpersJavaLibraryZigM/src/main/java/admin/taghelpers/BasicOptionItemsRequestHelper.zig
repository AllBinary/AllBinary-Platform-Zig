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
const BasicOptionItemData = @import("org/allbinary/business/user/commerce/inventory/item/option/BasicOptionItemData.zig").BasicOptionItemData;
const BasicOptionItemsEntityFactory = @import("org/allbinary/data/tables/user/commerce/inventory/item/options/BasicOptionItemsEntityFactory.zig").BasicOptionItemsEntityFactory;
const StdUtil = @import("org/allbinary/logic/StdUtil.zig").StdUtil;
const LogUtil = @import("org/allbinary/logic/communication/log/LogUtil.zig").LogUtil;
const StringMaker = @import("org/allbinary/logic/string/StringMaker.zig").StringMaker;
const CommonSeps = @import("org/allbinary/string/CommonSeps.zig").CommonSeps;
const LogConfigTypeFactory = @import("org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory.zig").LogConfigTypeFactory;
const LogConfigTypes = @import("org/allbinary/logic/communication/log/config/type/LogConfigTypes.zig").LogConfigTypes;
const ModifyTable = @import("admin/taghelpers/ModifyTable.zig").ModifyTable;
const Long = @import("java/lang/Long.zig").Long;
const Exception = @import("java/lang/Exception.zig").Exception;

pub const BasicOptionItemsRequestHelper = struct {
    const Self = @This();
    pub const java_name = "admin.taghelpers.BasicOptionItemsRequestHelper";
    base: ModifyTable = undefined,
    logUtil: ?*LogUtil = null,
    basicItemData: ?*BasicItemData = null,
    request: ?*HttpServletRequest = null,
    id: ?*String = null,
    optionOneTitle: ?*String = null,
    defaultOptionItem: ?*String = null,
    defaultOptionValue: ?*String = null,
    optionItem: ?*BasicArrayList = null,
    optionValue: ?*BasicArrayList = null,
    timeEntered: ?*String = null,
    lastModified: ?*String = null,

    fn initFields(this: *Self) void {
        this.logUtil = Inheritance.upcast(?*LogUtil, LogUtil.getInstance());
        this.basicItemData = Inheritance.upcast(?*BasicItemData, BasicItemData.getInstance());
        
        this.id = null;
        this.optionOneTitle = null;
        this.defaultOptionItem = null;
        this.defaultOptionValue = null;
        this.optionItem = null;
        this.optionValue = null;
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
        self.optionItem = Inheritance.upcast(@TypeOf(self.optionItem), BasicArrayListD.create());
        self.optionValue = Inheritance.upcast(@TypeOf(self.optionValue), BasicArrayListD.create());
        self.id = Inheritance.upcast(@TypeOf(self.id), Inheritance.call(self.request.?, "getParameter", .{ Inheritance.fieldPointer(self.basicItemData.?, "ID").* }));
        self.optionOneTitle = Inheritance.upcast(@TypeOf(self.optionOneTitle), Inheritance.call(self.request.?, "getParameter", .{ (jclinit_N66769: { Inheritance.clinit(BasicOptionItemData); break :jclinit_N66769 Inheritance.Declaring(BasicOptionItemData, "OPTION_ONE_TITLE").OPTION_ONE_TITLE; }) }));
        self.defaultOptionItem = Inheritance.upcast(@TypeOf(self.defaultOptionItem), Inheritance.call(self.request.?, "getParameter", .{ (jclinit_N66827: { Inheritance.clinit(BasicOptionItemData); break :jclinit_N66827 Inheritance.Declaring(BasicOptionItemData, "DEFAULT_OPTION_ITEM").DEFAULT_OPTION_ITEM; }) }));
        self.defaultOptionValue = Inheritance.upcast(@TypeOf(self.defaultOptionValue), Inheritance.call(self.request.?, "getParameter", .{ (jclinit_N66885: { Inheritance.clinit(BasicOptionItemData); break :jclinit_N66885 Inheritance.Declaring(BasicOptionItemData, "DEFAULT_OPTION_VALUE").DEFAULT_OPTION_VALUE; }) }));
        _ = Inheritance.call(self.optionItem.?, "add", .{ Inheritance.call(self.request.?, "getParameter", .{ (jclinit_N66948: { Inheritance.clinit(BasicOptionItemData); break :jclinit_N66948 Inheritance.Declaring(BasicOptionItemData, "OPTION_ONE_ONE_ITEM").OPTION_ONE_ONE_ITEM; }) }) });
        _ = Inheritance.call(self.optionValue.?, "add", .{ Inheritance.call(self.request.?, "getParameter", .{ (jclinit_N67012: { Inheritance.clinit(BasicOptionItemData); break :jclinit_N67012 Inheritance.Declaring(BasicOptionItemData, "OPTION_ONE_ONE_VALUE").OPTION_ONE_ONE_VALUE; }) }) });
        _ = Inheritance.call(self.optionItem.?, "add", .{ Inheritance.call(self.request.?, "getParameter", .{ (jclinit_N67076: { Inheritance.clinit(BasicOptionItemData); break :jclinit_N67076 Inheritance.Declaring(BasicOptionItemData, "OPTION_ONE_TWO_ITEM").OPTION_ONE_TWO_ITEM; }) }) });
        _ = Inheritance.call(self.optionValue.?, "add", .{ Inheritance.call(self.request.?, "getParameter", .{ (jclinit_N67140: { Inheritance.clinit(BasicOptionItemData); break :jclinit_N67140 Inheritance.Declaring(BasicOptionItemData, "OPTION_ONE_TWO_VALUE").OPTION_ONE_TWO_VALUE; }) }) });
        _ = Inheritance.call(self.optionItem.?, "add", .{ Inheritance.call(self.request.?, "getParameter", .{ (jclinit_N67204: { Inheritance.clinit(BasicOptionItemData); break :jclinit_N67204 Inheritance.Declaring(BasicOptionItemData, "OPTION_ONE_THREE_ITEM").OPTION_ONE_THREE_ITEM; }) }) });
        _ = Inheritance.call(self.optionValue.?, "add", .{ Inheritance.call(self.request.?, "getParameter", .{ (jclinit_N67268: { Inheritance.clinit(BasicOptionItemData); break :jclinit_N67268 Inheritance.Declaring(BasicOptionItemData, "OPTION_ONE_THREE_VALUE").OPTION_ONE_THREE_VALUE; }) }) });
        _ = Inheritance.call(self.optionItem.?, "add", .{ Inheritance.call(self.request.?, "getParameter", .{ (jclinit_N67332: { Inheritance.clinit(BasicOptionItemData); break :jclinit_N67332 Inheritance.Declaring(BasicOptionItemData, "OPTION_ONE_FOUR_ITEM").OPTION_ONE_FOUR_ITEM; }) }) });
        _ = Inheritance.call(self.optionValue.?, "add", .{ Inheritance.call(self.request.?, "getParameter", .{ (jclinit_N67396: { Inheritance.clinit(BasicOptionItemData); break :jclinit_N67396 Inheritance.Declaring(BasicOptionItemData, "OPTION_ONE_FOUR_VALUE").OPTION_ONE_FOUR_VALUE; }) }) });
        _ = Inheritance.call(self.optionItem.?, "add", .{ Inheritance.call(self.request.?, "getParameter", .{ (jclinit_N67460: { Inheritance.clinit(BasicOptionItemData); break :jclinit_N67460 Inheritance.Declaring(BasicOptionItemData, "OPTION_ONE_FIVE_ITEM").OPTION_ONE_FIVE_ITEM; }) }) });
        _ = Inheritance.call(self.optionValue.?, "add", .{ Inheritance.call(self.request.?, "getParameter", .{ (jclinit_N67524: { Inheritance.clinit(BasicOptionItemData); break :jclinit_N67524 Inheritance.Declaring(BasicOptionItemData, "OPTION_ONE_FIVE_VALUE").OPTION_ONE_FIVE_VALUE; }) }) });
        _ = Inheritance.call(self.optionItem.?, "add", .{ Inheritance.call(self.request.?, "getParameter", .{ (jclinit_N67588: { Inheritance.clinit(BasicOptionItemData); break :jclinit_N67588 Inheritance.Declaring(BasicOptionItemData, "OPTION_ONE_SIX_ITEM").OPTION_ONE_SIX_ITEM; }) }) });
        _ = Inheritance.call(self.optionValue.?, "add", .{ Inheritance.call(self.request.?, "getParameter", .{ (jclinit_N67652: { Inheritance.clinit(BasicOptionItemData); break :jclinit_N67652 Inheritance.Declaring(BasicOptionItemData, "OPTION_ONE_SIX_VALUE").OPTION_ONE_SIX_VALUE; }) }) });
        _ = Inheritance.call(self.optionItem.?, "add", .{ Inheritance.call(self.request.?, "getParameter", .{ (jclinit_N67716: { Inheritance.clinit(BasicOptionItemData); break :jclinit_N67716 Inheritance.Declaring(BasicOptionItemData, "OPTION_ONE_SEVEN_ITEM").OPTION_ONE_SEVEN_ITEM; }) }) });
        _ = Inheritance.call(self.optionValue.?, "add", .{ Inheritance.call(self.request.?, "getParameter", .{ (jclinit_N67780: { Inheritance.clinit(BasicOptionItemData); break :jclinit_N67780 Inheritance.Declaring(BasicOptionItemData, "OPTION_ONE_SEVEN_VALUE").OPTION_ONE_SEVEN_VALUE; }) }) });
        _ = Inheritance.call(self.optionItem.?, "add", .{ Inheritance.call(self.request.?, "getParameter", .{ (jclinit_N67844: { Inheritance.clinit(BasicOptionItemData); break :jclinit_N67844 Inheritance.Declaring(BasicOptionItemData, "OPTION_ONE_EIGHT_ITEM").OPTION_ONE_EIGHT_ITEM; }) }) });
        _ = Inheritance.call(self.optionValue.?, "add", .{ Inheritance.call(self.request.?, "getParameter", .{ (jclinit_N67908: { Inheritance.clinit(BasicOptionItemData); break :jclinit_N67908 Inheritance.Declaring(BasicOptionItemData, "OPTION_ONE_EIGHT_VALUE").OPTION_ONE_EIGHT_VALUE; }) }) });
        _ = Inheritance.call(self.optionItem.?, "add", .{ Inheritance.call(self.request.?, "getParameter", .{ (jclinit_N67972: { Inheritance.clinit(BasicOptionItemData); break :jclinit_N67972 Inheritance.Declaring(BasicOptionItemData, "OPTION_ONE_NINE_ITEM").OPTION_ONE_NINE_ITEM; }) }) });
        _ = Inheritance.call(self.optionValue.?, "add", .{ Inheritance.call(self.request.?, "getParameter", .{ (jclinit_N68036: { Inheritance.clinit(BasicOptionItemData); break :jclinit_N68036 Inheritance.Declaring(BasicOptionItemData, "OPTION_ONE_NINE_VALUE").OPTION_ONE_NINE_VALUE; }) }) });
        self.timeEntered = Inheritance.upcast(@TypeOf(self.timeEntered), Inheritance.call(self.request.?, "getParameter", .{ Inheritance.fieldPointer(EntryData.getInstance().?, "TIMECREATED").* }));
        self.lastModified = Inheritance.upcast(@TypeOf(self.lastModified), Inheritance.call(self.request.?, "getParameter", .{ Inheritance.fieldPointer(EntryData.getInstance().?, "LASTMODIFIED").* }));
    }
    

    pub fn getHashMap(self: *Self) ?*HashMap {
        const values: ?*HashMap = Inheritance.upcast(?*HashMap, Inheritance.receiverOf(StdUtil.getInstance().?, "createHashMap").createHashMap());
        _ = Inheritance.call(values.?, "put", .{ Inheritance.fieldPointer(self.basicItemData.?, "ID").*, self.id });
        _ = Inheritance.call(values.?, "put", .{ (jclinit_N68339: { Inheritance.clinit(BasicOptionItemData); break :jclinit_N68339 Inheritance.Declaring(BasicOptionItemData, "OPTION_ONE_ONE_ITEM").OPTION_ONE_ONE_ITEM; }), Inheritance.call(self.optionItem.?, "get", .{ 0 }) });
        _ = Inheritance.call(values.?, "put", .{ (jclinit_N68404: { Inheritance.clinit(BasicOptionItemData); break :jclinit_N68404 Inheritance.Declaring(BasicOptionItemData, "OPTION_ONE_ONE_VALUE").OPTION_ONE_ONE_VALUE; }), Inheritance.call(self.optionValue.?, "get", .{ 0 }) });
        _ = Inheritance.call(values.?, "put", .{ (jclinit_N68469: { Inheritance.clinit(BasicOptionItemData); break :jclinit_N68469 Inheritance.Declaring(BasicOptionItemData, "OPTION_ONE_TWO_ITEM").OPTION_ONE_TWO_ITEM; }), Inheritance.call(self.optionItem.?, "get", .{ 1 }) });
        _ = Inheritance.call(values.?, "put", .{ (jclinit_N68534: { Inheritance.clinit(BasicOptionItemData); break :jclinit_N68534 Inheritance.Declaring(BasicOptionItemData, "OPTION_ONE_TWO_VALUE").OPTION_ONE_TWO_VALUE; }), Inheritance.call(self.optionValue.?, "get", .{ 1 }) });
        _ = Inheritance.call(values.?, "put", .{ (jclinit_N68599: { Inheritance.clinit(BasicOptionItemData); break :jclinit_N68599 Inheritance.Declaring(BasicOptionItemData, "OPTION_ONE_THREE_ITEM").OPTION_ONE_THREE_ITEM; }), Inheritance.call(self.optionItem.?, "get", .{ 2 }) });
        _ = Inheritance.call(values.?, "put", .{ (jclinit_N68664: { Inheritance.clinit(BasicOptionItemData); break :jclinit_N68664 Inheritance.Declaring(BasicOptionItemData, "OPTION_ONE_THREE_VALUE").OPTION_ONE_THREE_VALUE; }), Inheritance.call(self.optionValue.?, "get", .{ 2 }) });
        _ = Inheritance.call(values.?, "put", .{ (jclinit_N68729: { Inheritance.clinit(BasicOptionItemData); break :jclinit_N68729 Inheritance.Declaring(BasicOptionItemData, "OPTION_ONE_FOUR_ITEM").OPTION_ONE_FOUR_ITEM; }), Inheritance.call(self.optionItem.?, "get", .{ 3 }) });
        _ = Inheritance.call(values.?, "put", .{ (jclinit_N68794: { Inheritance.clinit(BasicOptionItemData); break :jclinit_N68794 Inheritance.Declaring(BasicOptionItemData, "OPTION_ONE_FOUR_VALUE").OPTION_ONE_FOUR_VALUE; }), Inheritance.call(self.optionValue.?, "get", .{ 3 }) });
        _ = Inheritance.call(values.?, "put", .{ (jclinit_N68859: { Inheritance.clinit(BasicOptionItemData); break :jclinit_N68859 Inheritance.Declaring(BasicOptionItemData, "OPTION_ONE_FIVE_ITEM").OPTION_ONE_FIVE_ITEM; }), Inheritance.call(self.optionItem.?, "get", .{ 4 }) });
        _ = Inheritance.call(values.?, "put", .{ (jclinit_N68924: { Inheritance.clinit(BasicOptionItemData); break :jclinit_N68924 Inheritance.Declaring(BasicOptionItemData, "OPTION_ONE_FIVE_VALUE").OPTION_ONE_FIVE_VALUE; }), Inheritance.call(self.optionValue.?, "get", .{ 4 }) });
        _ = Inheritance.call(values.?, "put", .{ (jclinit_N68989: { Inheritance.clinit(BasicOptionItemData); break :jclinit_N68989 Inheritance.Declaring(BasicOptionItemData, "OPTION_ONE_SIX_ITEM").OPTION_ONE_SIX_ITEM; }), Inheritance.call(self.optionItem.?, "get", .{ 5 }) });
        _ = Inheritance.call(values.?, "put", .{ (jclinit_N69054: { Inheritance.clinit(BasicOptionItemData); break :jclinit_N69054 Inheritance.Declaring(BasicOptionItemData, "OPTION_ONE_SIX_VALUE").OPTION_ONE_SIX_VALUE; }), Inheritance.call(self.optionValue.?, "get", .{ 5 }) });
        _ = Inheritance.call(values.?, "put", .{ (jclinit_N69119: { Inheritance.clinit(BasicOptionItemData); break :jclinit_N69119 Inheritance.Declaring(BasicOptionItemData, "OPTION_ONE_SEVEN_ITEM").OPTION_ONE_SEVEN_ITEM; }), Inheritance.call(self.optionItem.?, "get", .{ 6 }) });
        _ = Inheritance.call(values.?, "put", .{ (jclinit_N69184: { Inheritance.clinit(BasicOptionItemData); break :jclinit_N69184 Inheritance.Declaring(BasicOptionItemData, "OPTION_ONE_SEVEN_VALUE").OPTION_ONE_SEVEN_VALUE; }), Inheritance.call(self.optionValue.?, "get", .{ 6 }) });
        _ = Inheritance.call(values.?, "put", .{ (jclinit_N69249: { Inheritance.clinit(BasicOptionItemData); break :jclinit_N69249 Inheritance.Declaring(BasicOptionItemData, "OPTION_ONE_EIGHT_ITEM").OPTION_ONE_EIGHT_ITEM; }), Inheritance.call(self.optionItem.?, "get", .{ 7 }) });
        _ = Inheritance.call(values.?, "put", .{ (jclinit_N69314: { Inheritance.clinit(BasicOptionItemData); break :jclinit_N69314 Inheritance.Declaring(BasicOptionItemData, "OPTION_ONE_EIGHT_VALUE").OPTION_ONE_EIGHT_VALUE; }), Inheritance.call(self.optionValue.?, "get", .{ 7 }) });
        _ = Inheritance.call(values.?, "put", .{ (jclinit_N69379: { Inheritance.clinit(BasicOptionItemData); break :jclinit_N69379 Inheritance.Declaring(BasicOptionItemData, "OPTION_ONE_NINE_ITEM").OPTION_ONE_NINE_ITEM; }), Inheritance.call(self.optionItem.?, "get", .{ 8 }) });
        _ = Inheritance.call(values.?, "put", .{ (jclinit_N69444: { Inheritance.clinit(BasicOptionItemData); break :jclinit_N69444 Inheritance.Declaring(BasicOptionItemData, "OPTION_ONE_NINE_VALUE").OPTION_ONE_NINE_VALUE; }), Inheritance.call(self.optionValue.?, "get", .{ 8 }) });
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
            const size: i32 = self.optionValue.?.size();
            {
                var index: i32 = 0;
                while (index < size) : (index += 1) {
                _ = Inheritance.call(values.?, "add", .{ Inheritance.call(self.optionValue.?, "get", .{ index }) });
                _ = Inheritance.call(values.?, "add", .{ Inheritance.call(self.optionItem.?, "get", .{ index }) });
                }
            }
            _ = Inheritance.call(values.?, "add", .{ time });
            _ = Inheritance.call(values.?, "add", .{ time });
            _ = Inheritance.call(Inheritance.receiverOf(BasicOptionItemsEntityFactory.getInstance().?, "getBasicOptionItemsEntityInstance").getBasicOptionItemsEntityInstance().?, "insert", .{ values });
            const success: ?*String = Inheritance.upcast(?*String, String.plus(String.plus(String.literal("Successfully inserted "), self.id), String.literal(" into items table")));
            if (Inheritance.call((jclinit_N70361: { Inheritance.clinit(LogConfigTypes); break :jclinit_N70361 Inheritance.Declaring(LogConfigTypes, "LOGGING").LOGGING; }).?, "contains", .{ Inheritance.fieldPointer(LogConfigTypeFactory.getInstance().?, "SQLTAGS").* })) {
                _ = Inheritance.call(self.logUtil.?, "putF", .{ success, self, String.literal("insert()") });
            }
            return Inheritance.upcast(?*String, success);
        }
        // catch (Exception e):
//             const @"error": ?*String = Inheritance.upcast(?*String, String.plus(String.plus(String.literal("Failed to insert "), self.id), String.literal(" into items table"))); _ = @"error";
//             if (Inheritance.call((jclinit_N70544: { Inheritance.clinit(LogConfigTypes); break :jclinit_N70544 Inheritance.Declaring(LogConfigTypes, "LOGGING").LOGGING; }).?, "contains", .{ Inheritance.fieldPointer(LogConfigTypeFactory.getInstance().?, "SQLTAGSERROR").* })) {
//                 _ = Inheritance.call(self.logUtil.?, "put", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "EXCEPTION").*, self, String.literal("inserts()"), e });
//             }
//             return Inheritance.upcast(?*String, @"error");
    }
    

    pub fn delete(self: *Self) ?*String {
        { // try
            _ = Inheritance.call(Inheritance.receiverOf(BasicOptionItemsEntityFactory.getInstance().?, "getBasicOptionItemsEntityInstance").getBasicOptionItemsEntityInstance().?, "delete", .{ self.id });
            const success: ?*String = String.literal("Successfully deleted");
            if (Inheritance.call((jclinit_N70819: { Inheritance.clinit(LogConfigTypes); break :jclinit_N70819 Inheritance.Declaring(LogConfigTypes, "LOGGING").LOGGING; }).?, "contains", .{ Inheritance.fieldPointer(LogConfigTypeFactory.getInstance().?, "SQLTAGS").* })) {
                _ = Inheritance.call(self.logUtil.?, "putF", .{ success, self, String.literal("delete()") });
            }
            return Inheritance.upcast(?*String, success);
        }
        // catch (Exception e):
//             const @"error": ?*String = String.literal("Failed to delete"); _ = @"error";
//             if (Inheritance.call((jclinit_N70977: { Inheritance.clinit(LogConfigTypes); break :jclinit_N70977 Inheritance.Declaring(LogConfigTypes, "LOGGING").LOGGING; }).?, "contains", .{ Inheritance.fieldPointer(LogConfigTypeFactory.getInstance().?, "SQLTAGSERROR").* })) {
//                 _ = Inheritance.call(self.logUtil.?, "put", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "EXCEPTION").*, self, String.literal("delete()"), e });
//             }
//             return Inheritance.upcast(?*String, @"error");
    }
    

    pub fn update(self: *Self) ?*String {
        { // try
            const success: ?*String = String.literal("Update Pricing Successful");
            const values: ?*HashMap = Inheritance.upcast(?*HashMap, self.getHashMap());
            _ = Inheritance.call(Inheritance.receiverOf(BasicOptionItemsEntityFactory.getInstance().?, "getBasicOptionItemsEntityInstance").getBasicOptionItemsEntityInstance().?, "update", .{ values });
            if (Inheritance.call((jclinit_N71287: { Inheritance.clinit(LogConfigTypes); break :jclinit_N71287 Inheritance.Declaring(LogConfigTypes, "LOGGING").LOGGING; }).?, "contains", .{ Inheritance.fieldPointer(LogConfigTypeFactory.getInstance().?, "SQLTAGS").* })) {
                _ = Inheritance.call(self.logUtil.?, "putF", .{ Object.toString(Object.of(Inheritance.call(Inheritance.call(Inheritance.call(StringMaker.create(), "append", .{ self.id }).?, "append", .{ Inheritance.fieldPointer(CommonSeps.getInstance().?, "SPACE").* }).?, "append", .{ success }))), self, String.literal("update()") });
            }
            return Inheritance.upcast(?*String, success);
        }
        // catch (Exception e):
//             const @"error": ?*String = Inheritance.upcast(?*String, String.plus(String.literal("Failed to update: "), self.id)); _ = @"error";
//             if (Inheritance.call((jclinit_N71549: { Inheritance.clinit(LogConfigTypes); break :jclinit_N71549 Inheritance.Declaring(LogConfigTypes, "LOGGING").LOGGING; }).?, "contains", .{ Inheritance.fieldPointer(LogConfigTypeFactory.getInstance().?, "SQLTAGSERROR").* })) {
//                 _ = Inheritance.call(self.logUtil.?, "put", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "EXCEPTION").*, self, String.literal("update()"), e });
//             }
//             return Inheritance.upcast(?*String, @"error");
    }
};

