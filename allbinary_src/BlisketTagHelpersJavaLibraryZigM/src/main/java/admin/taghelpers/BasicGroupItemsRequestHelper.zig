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
const BasicGroupItemData = @import("org/allbinary/business/user/commerce/inventory/item/group/BasicGroupItemData.zig").BasicGroupItemData;
const BasicGroupItemsEntityFactory = @import("org/allbinary/data/tables/user/commerce/inventory/item/groups/BasicGroupItemsEntityFactory.zig").BasicGroupItemsEntityFactory;
const StdUtil = @import("org/allbinary/logic/StdUtil.zig").StdUtil;
const LogUtil = @import("org/allbinary/logic/communication/log/LogUtil.zig").LogUtil;
const StringMaker = @import("org/allbinary/logic/string/StringMaker.zig").StringMaker;
const CommonSeps = @import("org/allbinary/string/CommonSeps.zig").CommonSeps;
const LogConfigTypeFactory = @import("org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory.zig").LogConfigTypeFactory;
const LogConfigTypes = @import("org/allbinary/logic/communication/log/config/type/LogConfigTypes.zig").LogConfigTypes;
const ModifyTable = @import("admin/taghelpers/ModifyTable.zig").ModifyTable;
const Long = @import("java/lang/Long.zig").Long;
const Exception = @import("java/lang/Exception.zig").Exception;

pub const BasicGroupItemsRequestHelper = struct {
    const Self = @This();
    pub const java_name = "admin.taghelpers.BasicGroupItemsRequestHelper";
    base: ModifyTable = undefined,
    logUtil: ?*LogUtil = null,
    basicItemData: ?*BasicItemData = null,
    request: ?*HttpServletRequest = null,
    id: ?*String = null,
    itemOne: ?*String = null,
    itemTwo: ?*String = null,
    itemThree: ?*String = null,
    itemFour: ?*String = null,
    itemFive: ?*String = null,
    itemSix: ?*String = null,
    itemSeven: ?*String = null,
    itemEight: ?*String = null,
    itemNine: ?*String = null,
    itemTen: ?*String = null,
    timeEntered: ?*String = null,
    lastModified: ?*String = null,

    fn initFields(this: *Self) void {
        this.logUtil = Inheritance.upcast(?*LogUtil, LogUtil.getInstance());
        this.basicItemData = Inheritance.upcast(?*BasicItemData, BasicItemData.getInstance());
        
        this.id = null;
        this.itemOne = null;
        this.itemTwo = null;
        this.itemThree = null;
        this.itemFour = null;
        this.itemFive = null;
        this.itemSix = null;
        this.itemSeven = null;
        this.itemEight = null;
        this.itemNine = null;
        this.itemTen = null;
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
        self.itemOne = Inheritance.upcast(@TypeOf(self.itemOne), Inheritance.call(self.request.?, "getParameter", .{ (jclinit_N66855: { Inheritance.clinit(BasicGroupItemData); break :jclinit_N66855 Inheritance.Declaring(BasicGroupItemData, "ITEM_ONE").ITEM_ONE; }) }));
        self.itemTwo = Inheritance.upcast(@TypeOf(self.itemTwo), Inheritance.call(self.request.?, "getParameter", .{ (jclinit_N66913: { Inheritance.clinit(BasicGroupItemData); break :jclinit_N66913 Inheritance.Declaring(BasicGroupItemData, "ITEM_TWO").ITEM_TWO; }) }));
        self.itemThree = Inheritance.upcast(@TypeOf(self.itemThree), Inheritance.call(self.request.?, "getParameter", .{ (jclinit_N66971: { Inheritance.clinit(BasicGroupItemData); break :jclinit_N66971 Inheritance.Declaring(BasicGroupItemData, "ITEM_THREE").ITEM_THREE; }) }));
        self.itemFour = Inheritance.upcast(@TypeOf(self.itemFour), Inheritance.call(self.request.?, "getParameter", .{ (jclinit_N67029: { Inheritance.clinit(BasicGroupItemData); break :jclinit_N67029 Inheritance.Declaring(BasicGroupItemData, "ITEM_FOUR").ITEM_FOUR; }) }));
        self.itemFive = Inheritance.upcast(@TypeOf(self.itemFive), Inheritance.call(self.request.?, "getParameter", .{ (jclinit_N67087: { Inheritance.clinit(BasicGroupItemData); break :jclinit_N67087 Inheritance.Declaring(BasicGroupItemData, "ITEM_FIVE").ITEM_FIVE; }) }));
        self.itemSix = Inheritance.upcast(@TypeOf(self.itemSix), Inheritance.call(self.request.?, "getParameter", .{ (jclinit_N67145: { Inheritance.clinit(BasicGroupItemData); break :jclinit_N67145 Inheritance.Declaring(BasicGroupItemData, "ITEM_SIX").ITEM_SIX; }) }));
        self.itemSeven = Inheritance.upcast(@TypeOf(self.itemSeven), Inheritance.call(self.request.?, "getParameter", .{ (jclinit_N67203: { Inheritance.clinit(BasicGroupItemData); break :jclinit_N67203 Inheritance.Declaring(BasicGroupItemData, "ITEM_SEVEN").ITEM_SEVEN; }) }));
        self.itemEight = Inheritance.upcast(@TypeOf(self.itemEight), Inheritance.call(self.request.?, "getParameter", .{ (jclinit_N67261: { Inheritance.clinit(BasicGroupItemData); break :jclinit_N67261 Inheritance.Declaring(BasicGroupItemData, "ITEM_EIGHT").ITEM_EIGHT; }) }));
        self.itemNine = Inheritance.upcast(@TypeOf(self.itemNine), Inheritance.call(self.request.?, "getParameter", .{ (jclinit_N67319: { Inheritance.clinit(BasicGroupItemData); break :jclinit_N67319 Inheritance.Declaring(BasicGroupItemData, "ITEM_NINE").ITEM_NINE; }) }));
        self.itemTen = Inheritance.upcast(@TypeOf(self.itemTen), Inheritance.call(self.request.?, "getParameter", .{ (jclinit_N67377: { Inheritance.clinit(BasicGroupItemData); break :jclinit_N67377 Inheritance.Declaring(BasicGroupItemData, "ITEM_TEN").ITEM_TEN; }) }));
        self.timeEntered = Inheritance.upcast(@TypeOf(self.timeEntered), Inheritance.call(self.request.?, "getParameter", .{ Inheritance.fieldPointer(EntryData.getInstance().?, "TIMECREATED").* }));
        self.lastModified = Inheritance.upcast(@TypeOf(self.lastModified), Inheritance.call(self.request.?, "getParameter", .{ Inheritance.fieldPointer(EntryData.getInstance().?, "LASTMODIFIED").* }));
    }
    

    pub fn getHashMap(self: *Self) ?*HashMap {
        const values: ?*HashMap = Inheritance.upcast(?*HashMap, Inheritance.receiverOf(StdUtil.getInstance().?, "createHashMap").createHashMap());
        _ = Inheritance.call(values.?, "put", .{ Inheritance.fieldPointer(self.basicItemData.?, "ID").*, self.id });
        _ = Inheritance.call(values.?, "put", .{ (jclinit_N67672: { Inheritance.clinit(BasicGroupItemData); break :jclinit_N67672 Inheritance.Declaring(BasicGroupItemData, "ITEM_ONE").ITEM_ONE; }), self.itemOne });
        _ = Inheritance.call(values.?, "put", .{ (jclinit_N67722: { Inheritance.clinit(BasicGroupItemData); break :jclinit_N67722 Inheritance.Declaring(BasicGroupItemData, "ITEM_TWO").ITEM_TWO; }), self.itemTwo });
        _ = Inheritance.call(values.?, "put", .{ (jclinit_N67772: { Inheritance.clinit(BasicGroupItemData); break :jclinit_N67772 Inheritance.Declaring(BasicGroupItemData, "ITEM_THREE").ITEM_THREE; }), self.itemThree });
        _ = Inheritance.call(values.?, "put", .{ (jclinit_N67822: { Inheritance.clinit(BasicGroupItemData); break :jclinit_N67822 Inheritance.Declaring(BasicGroupItemData, "ITEM_FOUR").ITEM_FOUR; }), self.itemFour });
        _ = Inheritance.call(values.?, "put", .{ (jclinit_N67872: { Inheritance.clinit(BasicGroupItemData); break :jclinit_N67872 Inheritance.Declaring(BasicGroupItemData, "ITEM_FIVE").ITEM_FIVE; }), self.itemFive });
        _ = Inheritance.call(values.?, "put", .{ (jclinit_N67922: { Inheritance.clinit(BasicGroupItemData); break :jclinit_N67922 Inheritance.Declaring(BasicGroupItemData, "ITEM_SIX").ITEM_SIX; }), self.itemSix });
        _ = Inheritance.call(values.?, "put", .{ (jclinit_N67972: { Inheritance.clinit(BasicGroupItemData); break :jclinit_N67972 Inheritance.Declaring(BasicGroupItemData, "ITEM_SEVEN").ITEM_SEVEN; }), self.itemSeven });
        _ = Inheritance.call(values.?, "put", .{ (jclinit_N68022: { Inheritance.clinit(BasicGroupItemData); break :jclinit_N68022 Inheritance.Declaring(BasicGroupItemData, "ITEM_EIGHT").ITEM_EIGHT; }), self.itemEight });
        _ = Inheritance.call(values.?, "put", .{ (jclinit_N68072: { Inheritance.clinit(BasicGroupItemData); break :jclinit_N68072 Inheritance.Declaring(BasicGroupItemData, "ITEM_NINE").ITEM_NINE; }), self.itemNine });
        _ = Inheritance.call(values.?, "put", .{ (jclinit_N68122: { Inheritance.clinit(BasicGroupItemData); break :jclinit_N68122 Inheritance.Declaring(BasicGroupItemData, "ITEM_TEN").ITEM_TEN; }), self.itemTen });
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
            _ = Inheritance.call(values.?, "add", .{ self.itemOne });
            _ = Inheritance.call(values.?, "add", .{ self.itemTwo });
            _ = Inheritance.call(values.?, "add", .{ self.itemThree });
            _ = Inheritance.call(values.?, "add", .{ self.itemFour });
            _ = Inheritance.call(values.?, "add", .{ self.itemFive });
            _ = Inheritance.call(values.?, "add", .{ self.itemSix });
            _ = Inheritance.call(values.?, "add", .{ self.itemSeven });
            _ = Inheritance.call(values.?, "add", .{ self.itemEight });
            _ = Inheritance.call(values.?, "add", .{ self.itemNine });
            _ = Inheritance.call(values.?, "add", .{ self.itemTen });
            _ = Inheritance.call(values.?, "add", .{ time });
            _ = Inheritance.call(values.?, "add", .{ time });
            _ = Inheritance.call(Inheritance.receiverOf(BasicGroupItemsEntityFactory.getInstance().?, "getBasicGroupItemsEntityInstance").getBasicGroupItemsEntityInstance().?, "insert", .{ values });
            const success: ?*String = Inheritance.upcast(?*String, String.plus(String.plus(String.literal("Successfully inserted "), self.id), String.literal(" into items table")));
            if (Inheritance.call((jclinit_N69093: { Inheritance.clinit(LogConfigTypes); break :jclinit_N69093 Inheritance.Declaring(LogConfigTypes, "LOGGING").LOGGING; }).?, "contains", .{ Inheritance.fieldPointer(LogConfigTypeFactory.getInstance().?, "SQLTAGS").* })) {
                _ = Inheritance.call(self.logUtil.?, "putF", .{ success, self, String.literal("insert()") });
            }
            return Inheritance.upcast(?*String, success);
        }
        // catch (Exception e):
//             const @"error": ?*String = Inheritance.upcast(?*String, String.plus(String.plus(String.literal("Failed to insert "), self.id), String.literal(" into items table"))); _ = @"error";
//             if (Inheritance.call((jclinit_N69276: { Inheritance.clinit(LogConfigTypes); break :jclinit_N69276 Inheritance.Declaring(LogConfigTypes, "LOGGING").LOGGING; }).?, "contains", .{ Inheritance.fieldPointer(LogConfigTypeFactory.getInstance().?, "SQLTAGSERROR").* })) {
//                 _ = Inheritance.call(self.logUtil.?, "put", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "EXCEPTION").*, self, String.literal("inserts()"), e });
//             }
//             return Inheritance.upcast(?*String, @"error");
    }
    

    pub fn delete(self: *Self) ?*String {
        { // try
            _ = Inheritance.call(Inheritance.receiverOf(BasicGroupItemsEntityFactory.getInstance().?, "getBasicGroupItemsEntityInstance").getBasicGroupItemsEntityInstance().?, "delete", .{ self.id });
            const success: ?*String = String.literal("Successfully deleted");
            if (Inheritance.call((jclinit_N69551: { Inheritance.clinit(LogConfigTypes); break :jclinit_N69551 Inheritance.Declaring(LogConfigTypes, "LOGGING").LOGGING; }).?, "contains", .{ Inheritance.fieldPointer(LogConfigTypeFactory.getInstance().?, "SQLTAGS").* })) {
                _ = Inheritance.call(self.logUtil.?, "putF", .{ success, self, String.literal("delete()") });
            }
            return Inheritance.upcast(?*String, success);
        }
        // catch (Exception e):
//             const @"error": ?*String = String.literal("Failed to delete"); _ = @"error";
//             if (Inheritance.call((jclinit_N69709: { Inheritance.clinit(LogConfigTypes); break :jclinit_N69709 Inheritance.Declaring(LogConfigTypes, "LOGGING").LOGGING; }).?, "contains", .{ Inheritance.fieldPointer(LogConfigTypeFactory.getInstance().?, "SQLTAGSERROR").* })) {
//                 _ = Inheritance.call(self.logUtil.?, "put", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "EXCEPTION").*, self, String.literal("delete()"), e });
//             }
//             return Inheritance.upcast(?*String, @"error");
    }
    

    pub fn update(self: *Self) ?*String {
        { // try
            const success: ?*String = String.literal("Update Pricing Successful");
            const values: ?*HashMap = Inheritance.upcast(?*HashMap, self.getHashMap());
            _ = Inheritance.call(Inheritance.receiverOf(BasicGroupItemsEntityFactory.getInstance().?, "getBasicGroupItemsEntityInstance").getBasicGroupItemsEntityInstance().?, "update", .{ values });
            if (Inheritance.call((jclinit_N70019: { Inheritance.clinit(LogConfigTypes); break :jclinit_N70019 Inheritance.Declaring(LogConfigTypes, "LOGGING").LOGGING; }).?, "contains", .{ Inheritance.fieldPointer(LogConfigTypeFactory.getInstance().?, "SQLTAGS").* })) {
                _ = Inheritance.call(self.logUtil.?, "putF", .{ Object.toString(Object.of(Inheritance.call(Inheritance.call(Inheritance.call(StringMaker.create(), "append", .{ self.id }).?, "append", .{ Inheritance.fieldPointer(CommonSeps.getInstance().?, "SPACE").* }).?, "append", .{ success }))), self, String.literal("update()") });
            }
            return Inheritance.upcast(?*String, success);
        }
        // catch (Exception e):
//             const @"error": ?*String = Inheritance.upcast(?*String, String.plus(String.literal("Failed to update: "), self.id)); _ = @"error";
//             if (Inheritance.call((jclinit_N70281: { Inheritance.clinit(LogConfigTypes); break :jclinit_N70281 Inheritance.Declaring(LogConfigTypes, "LOGGING").LOGGING; }).?, "contains", .{ Inheritance.fieldPointer(LogConfigTypeFactory.getInstance().?, "SQLTAGSERROR").* })) {
//                 _ = Inheritance.call(self.logUtil.?, "put", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "EXCEPTION").*, self, String.literal("update()"), e });
//             }
//             return Inheritance.upcast(?*String, @"error");
    }
};

