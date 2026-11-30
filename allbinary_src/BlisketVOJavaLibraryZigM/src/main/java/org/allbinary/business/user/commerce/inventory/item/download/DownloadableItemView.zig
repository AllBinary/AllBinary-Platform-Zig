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
// package org.allbinary.business.user.commerce.inventory.item.download

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const Calendar = @import("java/util/Calendar.zig").Calendar;
const HashMap = @import("java/util/HashMap.zig").HashMap;
const Set = @import("java/util/Set.zig").Set;
const DomNodeInterface = @import("org/allbinary/data/tree/dom/DomNodeInterface.zig").DomNodeInterface;
const ModDomHelper = @import("org/allbinary/data/tree/dom/ModDomHelper.zig").ModDomHelper;
const LogUtil = @import("org/allbinary/logic/communication/log/LogUtil.zig").LogUtil;
const StringUtil = @import("org/allbinary/logic/string/StringUtil.zig").StringUtil;
const CommonStrings = @import("org/allbinary/string/CommonStrings.zig").CommonStrings;
const Document = @import("org/w3c/dom/Document.zig").Document;
const Node = @import("org/w3c/dom/Node.zig").Node;
const LogConfigTypeFactory = @import("org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory.zig").LogConfigTypeFactory;
const LogConfigTypes = @import("org/allbinary/logic/communication/log/config/type/LogConfigTypes.zig").LogConfigTypes;
const DownloadItemData = @import("org/allbinary/business/user/commerce/inventory/item/download/DownloadItemData.zig").DownloadItemData;
const DownloadableItem = @import("org/allbinary/business/user/commerce/inventory/item/download/DownloadableItem.zig").DownloadableItem;
const Integer = @import("java/lang/Integer.zig").Integer;
const Exception = @import("java/lang/Exception.zig").Exception;

pub const DownloadableItemView = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.business.user.commerce.inventory.item.download.DownloadableItemView";
    logUtil: ?*LogUtil = null,
    commonStrings: ?*CommonStrings = null,
    downloadableItem: ?*DownloadableItem = null,
    // Implements DomNodeInterface

    fn initFields(this: *Self) void {
        this.logUtil = Inheritance.upcast(?*LogUtil, LogUtil.getInstance());
        this.commonStrings = Inheritance.upcast(?*CommonStrings, CommonStrings.getInstance());
        
    }
    

    pub fn create1(downloadableItem: ?*DownloadableItem) *Self {
        const this = allocator.create(Self) catch unreachable;
        this.* = .{};
        Inheritance.setDynamic(this);
        this.jinit1(downloadableItem);
        return this;
    }

    pub fn jinit1(this: *Self, downloadableItem: ?*DownloadableItem) void {
        _ = &this;
        this.initFields();
        this.downloadableItem = downloadableItem;
    }
    

    // throws Exception
    pub fn toXmlNode(self: *Self, document: ?*Document) ?*Node {
        if (Inheritance.call((jclinit_N66192: { Inheritance.clinit(LogConfigTypes); break :jclinit_N66192 Inheritance.Declaring(LogConfigTypes, "LOGGING").LOGGING; }).?, "contains", .{ Inheritance.fieldPointer(LogConfigTypeFactory.getInstance().?, "PRODUCTSEARCHLOGGING").* })) {
            _ = Inheritance.call(self.logUtil.?, "putF", .{ Inheritance.fieldPointer(self.commonStrings.?, "START").*, self, String.literal("toXmlNode") });
        }
        const hashMap: ?*HashMap = Inheritance.upcast(?*HashMap, self.downloadableItem.?.toHashMap());
        const totalTime: i64 = Inheritance.receiverOf(self.downloadableItem.?.getValidTime().?, "longValue").longValue();
        const calendar: ?*Calendar = Inheritance.upcast(?*Calendar, Calendar.getInstance());
        const year: i32 = Inheritance.call(calendar.?, "get", .{ (jclinit_N66467: { Inheritance.clinit(Calendar); break :jclinit_N66467 Inheritance.Declaring(Calendar, "YEAR").YEAR; }) });
        const month: i32 = Inheritance.call(calendar.?, "get", .{ (jclinit_N66525: { Inheritance.clinit(Calendar); break :jclinit_N66525 Inheritance.Declaring(Calendar, "MONTH").MONTH; }) });
        const day: i32 = Inheritance.call(calendar.?, "get", .{ (jclinit_N66583: { Inheritance.clinit(Calendar); break :jclinit_N66583 Inheritance.Declaring(Calendar, "DAY_OF_MONTH").DAY_OF_MONTH; }) });
        const hour: i32 = Inheritance.call(calendar.?, "get", .{ (jclinit_N66641: { Inheritance.clinit(Calendar); break :jclinit_N66641 Inheritance.Declaring(Calendar, "HOUR").HOUR; }) });
        const minute: i32 = Inheritance.call(calendar.?, "get", .{ (jclinit_N66699: { Inheritance.clinit(Calendar); break :jclinit_N66699 Inheritance.Declaring(Calendar, "MINUTE").MINUTE; }) });
        const second: i32 = Inheritance.call(calendar.?, "get", .{ (jclinit_N66757: { Inheritance.clinit(Calendar); break :jclinit_N66757 Inheritance.Declaring(Calendar, "SECOND").SECOND; }) });
        _ = Inheritance.call(calendar.?, "setTimeInMillis", .{ calendar.?.getTimeInMillis() + totalTime });
        const yearDelta: i32 = Inheritance.call(calendar.?, "get", .{ (jclinit_N66867: { Inheritance.clinit(Calendar); break :jclinit_N66867 Inheritance.Declaring(Calendar, "YEAR").YEAR; }) });
        const monthDelta: i32 = Inheritance.call(calendar.?, "get", .{ (jclinit_N66925: { Inheritance.clinit(Calendar); break :jclinit_N66925 Inheritance.Declaring(Calendar, "MONTH").MONTH; }) });
        const dayDelta: i32 = Inheritance.call(calendar.?, "get", .{ (jclinit_N66983: { Inheritance.clinit(Calendar); break :jclinit_N66983 Inheritance.Declaring(Calendar, "DAY_OF_MONTH").DAY_OF_MONTH; }) });
        const hourDelta: i32 = Inheritance.call(calendar.?, "get", .{ (jclinit_N67041: { Inheritance.clinit(Calendar); break :jclinit_N67041 Inheritance.Declaring(Calendar, "HOUR").HOUR; }) });
        const minuteDelta: i32 = Inheritance.call(calendar.?, "get", .{ (jclinit_N67099: { Inheritance.clinit(Calendar); break :jclinit_N67099 Inheritance.Declaring(Calendar, "MINUTE").MINUTE; }) });
        const secondDelta: i32 = Inheritance.call(calendar.?, "get", .{ (jclinit_N67157: { Inheritance.clinit(Calendar); break :jclinit_N67157 Inheritance.Declaring(Calendar, "SECOND").SECOND; }) });
        _ = Inheritance.call(hashMap.?, "put", .{ (jclinit_N67207: { Inheritance.clinit(DownloadItemData); break :jclinit_N67207 Inheritance.Declaring(DownloadItemData, "VALID_TIME_YEARS").VALID_TIME_YEARS; }), Inheritance.callStatic(Integer, "valueOf", .{ yearDelta - year }) });
        _ = Inheritance.call(hashMap.?, "put", .{ (jclinit_N67286: { Inheritance.clinit(DownloadItemData); break :jclinit_N67286 Inheritance.Declaring(DownloadItemData, "VALID_TIME_MONTHS").VALID_TIME_MONTHS; }), Inheritance.callStatic(Integer, "valueOf", .{ monthDelta - month }) });
        _ = Inheritance.call(hashMap.?, "put", .{ (jclinit_N67365: { Inheritance.clinit(DownloadItemData); break :jclinit_N67365 Inheritance.Declaring(DownloadItemData, "VALID_TIME_DAYS").VALID_TIME_DAYS; }), Inheritance.callStatic(Integer, "valueOf", .{ dayDelta - day }) });
        _ = Inheritance.call(hashMap.?, "put", .{ (jclinit_N67444: { Inheritance.clinit(DownloadItemData); break :jclinit_N67444 Inheritance.Declaring(DownloadItemData, "VALID_TIME_HOURS").VALID_TIME_HOURS; }), Inheritance.callStatic(Integer, "valueOf", .{ hourDelta - hour }) });
        _ = Inheritance.call(hashMap.?, "put", .{ (jclinit_N67523: { Inheritance.clinit(DownloadItemData); break :jclinit_N67523 Inheritance.Declaring(DownloadItemData, "VALID_TIME_MINUTES").VALID_TIME_MINUTES; }), Inheritance.callStatic(Integer, "valueOf", .{ minuteDelta - minute }) });
        _ = Inheritance.call(hashMap.?, "put", .{ (jclinit_N67602: { Inheritance.clinit(DownloadItemData); break :jclinit_N67602 Inheritance.Declaring(DownloadItemData, "VALID_TIME_SECONDS").VALID_TIME_SECONDS; }), Inheritance.callStatic(Integer, "valueOf", .{ secondDelta - second }) });
        const keySet: ?*Set = Inheritance.upcast(?*Set, hashMap.?.keySet());
        const node: ?*Node = Inheritance.upcast(?*Node, Inheritance.call(document.?, "createElement", .{ (jclinit_N67736: { Inheritance.clinit(DownloadItemData); break :jclinit_N67736 Inheritance.Declaring(DownloadItemData, "NAME").NAME; }) }));
        const stringUtil: ?*StringUtil = Inheritance.upcast(?*StringUtil, StringUtil.getInstance());
        const nameArray: []?Object = keySet.?.toArray();
        const size: i32 = @as(i32, @intCast(nameArray.len));
        {
            var index: i32 = 0;
            while (index < size) : (index += 1) {
            const name: ?*String = Inheritance.upcast(?*String, Inheritance.cast(?*String, nameArray[@intCast(index)]));
            var value: ?*String = Inheritance.upcast(?*String, Inheritance.cast(?*String, Inheritance.call(hashMap.?, "get", .{ name })));
            value = Inheritance.upcast(@TypeOf(value), Inheritance.call(stringUtil.?, "getNonNull", .{ value }));
            _ = Inheritance.call(node.?, "appendChild", .{ Inheritance.callStatic(ModDomHelper, "createNameValueNodes", .{ document, name, value }) });
            }
        }
        return Inheritance.upcast(?*Node, node);
    }
    

    pub fn toXmlDoc(self: *Self) ?*Document {
        _ = &self;
        return null;
    }
    

    pub fn view(self: *Self) ?*String {
        _ = &self;
        return null;
    }
};

