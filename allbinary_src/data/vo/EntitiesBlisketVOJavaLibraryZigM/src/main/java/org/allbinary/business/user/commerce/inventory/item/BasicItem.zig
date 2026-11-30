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
// package org.allbinary.business.user.commerce.inventory.item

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
const Money = @import("org/allbinary/business/user/commerce/money/Money.zig").Money;
const MoneyException = @import("org/allbinary/business/user/commerce/money/MoneyException.zig").MoneyException;
const ProductIdGenerator = @import("org/allbinary/data/generator/ProductIdGenerator.zig").ProductIdGenerator;
const StdUtil = @import("org/allbinary/logic/StdUtil.zig").StdUtil;
const LogUtil = @import("org/allbinary/logic/communication/log/LogUtil.zig").LogUtil;
const StringUtil = @import("org/allbinary/logic/string/StringUtil.zig").StringUtil;
const StringValidationUtil = @import("org/allbinary/logic/string/StringValidationUtil.zig").StringValidationUtil;
const CommonPhoneStrings = @import("org/allbinary/string/CommonPhoneStrings.zig").CommonPhoneStrings;
const CommonStrings = @import("org/allbinary/string/CommonStrings.zig").CommonStrings;
const LogConfigTypeFactory = @import("org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory.zig").LogConfigTypeFactory;
const LogConfigTypes = @import("org/allbinary/logic/communication/log/config/type/LogConfigTypes.zig").LogConfigTypes;
const BasicItemData = @import("org/allbinary/business/user/commerce/inventory/item/BasicItemData.zig").BasicItemData;
const ItemInterface = @import("org/allbinary/business/user/commerce/inventory/item/ItemInterface.zig").ItemInterface;
const Integer = @import("java/lang/Integer.zig").Integer;
const Long = @import("java/lang/Long.zig").Long;
const Exception = @import("java/lang/Exception.zig").Exception;

pub const BasicItem = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.business.user.commerce.inventory.item.BasicItem";
    pub const java_interfaces = .{ ItemInterface };
    logUtil: ?*LogUtil = null,
    commonStrings: ?*CommonStrings = null,
    basicItemData: ?*BasicItemData = null,
    itemId: ?*String = null,
    number: ?*String = null,
    inBaskets: ?*String = null,
    weight: ?*String = null,
    enabled: ?*String = null,
    newOrUsed: ?*String = null,
    summary: ?*String = null,
    distributor: ?*String = null,
    idUsedByDistributor: ?*String = null,
    producedBy: ?*String = null,
    productionDate: ?*String = null,
    startProductionDate: ?*String = null,
    description: ?*String = null,
    keywords: ?*String = null,
    category: ?*String = null,
    @"type": ?*String = null,
    smallImage: ?*String = null,
    mediumImage: ?*String = null,
    largeImage: ?*String = null,
    price: ?*Money = null,
    comment: ?*String = null,
    customs: ?*String = null,
    downloads: ?*String = null,
    groups: ?*String = null,
    options: ?*String = null,
    permissions: ?*String = null,
    specials: ?*String = null,
    downloadable: bool = false,
    timeEntered: ?*String = null,
    lastModified: ?*String = null,
    // Implements ItemInterface

    fn initFields(this: *Self) void {
        this.logUtil = Inheritance.upcast(?*LogUtil, LogUtil.getInstance());
        this.commonStrings = Inheritance.upcast(?*CommonStrings, CommonStrings.getInstance());
        this.basicItemData = Inheritance.upcast(?*BasicItemData, BasicItemData.getInstance());
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        this.downloads = null;
        
        
        
        
        this.downloadable = false;
        
        
    }
    

    pub fn create1(itemHashMap: ?*HashMap) *Self {
        const this = allocator.create(Self) catch unreachable;
        this.* = .{};
        Inheritance.setDynamic(this);
        this.jinit1(itemHashMap);
        return this;
    }

    pub fn jinit1(this: *Self, itemHashMap: ?*HashMap) void {
        _ = &this;
        this.initFields();
        if (Inheritance.call((jclinit_N67163: { Inheritance.clinit(LogConfigTypes); break :jclinit_N67163 Inheritance.Declaring(LogConfigTypes, "LOGGING").LOGGING; }).?, "contains", .{ Inheritance.fieldPointer(LogConfigTypeFactory.getInstance().?, "PRODUCTSEARCHLOGGING").* })) {
            _ = Inheritance.call(this.logUtil.?, "putF", .{ Inheritance.fieldPointer(this.commonStrings.?, "START").*, this, String.literal("Constructor(HashMap)") });
        }
        this.itemId = Inheritance.upcast(@TypeOf(this.itemId), Inheritance.cast(?*String, Inheritance.call(itemHashMap.?, "get", .{ Inheritance.fieldPointer(this.basicItemData.?, "ID").* })));
        this.number = Inheritance.upcast(@TypeOf(this.number), Inheritance.cast(?*String, Inheritance.call(itemHashMap.?, "get", .{ Inheritance.fieldPointer(this.basicItemData.?, "NUMBER").* })));
        this.inBaskets = Inheritance.upcast(@TypeOf(this.inBaskets), Inheritance.cast(?*String, Inheritance.call(itemHashMap.?, "get", .{ Inheritance.fieldPointer(this.basicItemData.?, "INBASKETS").* })));
        this.weight = Inheritance.upcast(@TypeOf(this.weight), Inheritance.cast(?*String, Inheritance.call(itemHashMap.?, "get", .{ Inheritance.fieldPointer(this.basicItemData.?, "WEIGHT").* })));
        this.enabled = Inheritance.upcast(@TypeOf(this.enabled), Inheritance.cast(?*String, Inheritance.call(itemHashMap.?, "get", .{ Inheritance.fieldPointer(EntryData.getInstance().?, "ENABLE").* })));
        this.newOrUsed = Inheritance.upcast(@TypeOf(this.newOrUsed), Inheritance.cast(?*String, Inheritance.call(itemHashMap.?, "get", .{ Inheritance.fieldPointer(this.basicItemData.?, "NEWORUSED").* })));
        this.summary = Inheritance.upcast(@TypeOf(this.summary), Inheritance.cast(?*String, Inheritance.call(itemHashMap.?, "get", .{ Inheritance.fieldPointer(this.basicItemData.?, "SUMMARY").* })));
        this.distributor = Inheritance.upcast(@TypeOf(this.distributor), Inheritance.cast(?*String, Inheritance.call(itemHashMap.?, "get", .{ Inheritance.fieldPointer(this.basicItemData.?, "DISTRIBUTOR").* })));
        this.idUsedByDistributor = Inheritance.upcast(@TypeOf(this.idUsedByDistributor), Inheritance.cast(?*String, Inheritance.call(itemHashMap.?, "get", .{ Inheritance.fieldPointer(this.basicItemData.?, "IDUSEDBYDISTRIBUTOR").* })));
        this.producedBy = Inheritance.upcast(@TypeOf(this.producedBy), Inheritance.cast(?*String, Inheritance.call(itemHashMap.?, "get", .{ Inheritance.fieldPointer(this.basicItemData.?, "PRODUCEDBY").* })));
        this.productionDate = Inheritance.upcast(@TypeOf(this.productionDate), Inheritance.cast(?*String, Inheritance.call(itemHashMap.?, "get", .{ Inheritance.fieldPointer(this.basicItemData.?, "PRODUCTIONDATE").* })));
        this.startProductionDate = Inheritance.upcast(@TypeOf(this.startProductionDate), Inheritance.cast(?*String, Inheritance.call(itemHashMap.?, "get", .{ Inheritance.fieldPointer(this.basicItemData.?, "STARTPRODUCTIONDATE").* })));
        this.description = Inheritance.upcast(@TypeOf(this.description), Inheritance.cast(?*String, Inheritance.call(itemHashMap.?, "get", .{ Inheritance.fieldPointer(this.basicItemData.?, "DESCRIPTION").* })));
        this.keywords = Inheritance.upcast(@TypeOf(this.keywords), Inheritance.cast(?*String, Inheritance.call(itemHashMap.?, "get", .{ Inheritance.fieldPointer(this.basicItemData.?, "KEYWORDS").* })));
        this.category = Inheritance.upcast(@TypeOf(this.category), Inheritance.cast(?*String, Inheritance.call(itemHashMap.?, "get", .{ Inheritance.fieldPointer(this.basicItemData.?, "CATEGORY").* })));
        this.@"type" = Inheritance.upcast(@TypeOf(this.@"type"), Inheritance.cast(?*String, Inheritance.call(itemHashMap.?, "get", .{ Inheritance.fieldPointer(this.basicItemData.?, "TYPE").* })));
        this.smallImage = Inheritance.upcast(@TypeOf(this.smallImage), Inheritance.cast(?*String, Inheritance.call(itemHashMap.?, "get", .{ Inheritance.fieldPointer(this.basicItemData.?, "SMALLIMAGE").* })));
        this.mediumImage = Inheritance.upcast(@TypeOf(this.mediumImage), Inheritance.cast(?*String, Inheritance.call(itemHashMap.?, "get", .{ Inheritance.fieldPointer(this.basicItemData.?, "MEDIUMIMAGE").* })));
        this.largeImage = Inheritance.upcast(@TypeOf(this.largeImage), Inheritance.cast(?*String, Inheritance.call(itemHashMap.?, "get", .{ Inheritance.fieldPointer(this.basicItemData.?, "LARGEIMAGE").* })));
        this.timeEntered = Inheritance.upcast(@TypeOf(this.timeEntered), Inheritance.cast(?*String, Inheritance.call(itemHashMap.?, "get", .{ Inheritance.fieldPointer(EntryData.getInstance().?, "TIMECREATED").* })));
        this.lastModified = Inheritance.upcast(@TypeOf(this.lastModified), Inheritance.cast(?*String, Inheritance.call(itemHashMap.?, "get", .{ Inheritance.fieldPointer(EntryData.getInstance().?, "LASTMODIFIED").* })));
        this.price = Inheritance.callStatic(Money, "create1", .{ Inheritance.cast(?*String, Inheritance.call(itemHashMap.?, "get", .{ Inheritance.fieldPointer(this.basicItemData.?, "PRICE").* })) });
        this.comment = Inheritance.upcast(@TypeOf(this.comment), Inheritance.cast(?*String, Inheritance.call(itemHashMap.?, "get", .{ Inheritance.fieldPointer(this.basicItemData.?, "COMMENT").* })));
        this.customs = Inheritance.upcast(@TypeOf(this.customs), Inheritance.cast(?*String, Inheritance.call(itemHashMap.?, "get", .{ Inheritance.fieldPointer(this.basicItemData.?, "CUSTOMS").* })));
        _ = Inheritance.call(this, "setDownloads", .{ Inheritance.cast(?*String, Inheritance.call(itemHashMap.?, "get", .{ Inheritance.fieldPointer(this.basicItemData.?, "DOWNLOADS").* })) });
        this.groups = Inheritance.upcast(@TypeOf(this.groups), Inheritance.cast(?*String, Inheritance.call(itemHashMap.?, "get", .{ Inheritance.fieldPointer(this.basicItemData.?, "GROUPS").* })));
        this.options = Inheritance.upcast(@TypeOf(this.options), Inheritance.cast(?*String, Inheritance.call(itemHashMap.?, "get", .{ Inheritance.fieldPointer(this.basicItemData.?, "OPTIONS").* })));
        this.permissions = Inheritance.upcast(@TypeOf(this.permissions), Inheritance.cast(?*String, Inheritance.call(itemHashMap.?, "get", .{ Inheritance.fieldPointer(this.basicItemData.?, "PERMISSIONS").* })));
        this.specials = Inheritance.upcast(@TypeOf(this.specials), Inheritance.cast(?*String, Inheritance.call(itemHashMap.?, "get", .{ Inheritance.fieldPointer(this.basicItemData.?, "SPECIALS").* })));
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
        this.initFields();
        if (Inheritance.call((jclinit_N69314: { Inheritance.clinit(LogConfigTypes); break :jclinit_N69314 Inheritance.Declaring(LogConfigTypes, "LOGGING").LOGGING; }).?, "contains", .{ Inheritance.fieldPointer(LogConfigTypeFactory.getInstance().?, "PRODUCTSEARCHLOGGING").* })) {
            _ = Inheritance.call(this.logUtil.?, "putF", .{ Inheritance.fieldPointer(this.commonStrings.?, "START").*, this, Inheritance.fieldPointer(this.commonStrings.?, "CONSTRUCTOR").* });
        }
        const EMPTY: ?*String = Inheritance.upcast(?*String, Inheritance.fieldPointer(StringUtil.getInstance().?, "EMPTY_STRING").*);
        this.itemId = Inheritance.upcast(@TypeOf(this.itemId), Inheritance.receiver(ProductIdGenerator.create(), "getNext").getNext());
        this.number = Inheritance.upcast(@TypeOf(this.number), Inheritance.fieldPointer(CommonPhoneStrings.getInstance().?, "ZERO").*);
        this.inBaskets = EMPTY;
        this.weight = EMPTY;
        this.enabled = EMPTY;
        this.newOrUsed = EMPTY;
        this.summary = EMPTY;
        this.distributor = EMPTY;
        this.idUsedByDistributor = EMPTY;
        this.producedBy = EMPTY;
        this.productionDate = EMPTY;
        this.startProductionDate = EMPTY;
        this.description = EMPTY;
        this.keywords = EMPTY;
        this.category = EMPTY;
        this.@"type" = EMPTY;
        this.smallImage = EMPTY;
        this.mediumImage = EMPTY;
        this.largeImage = EMPTY;
        this.timeEntered = EMPTY;
        this.lastModified = EMPTY;
        this.price = Money.create();
        this.comment = EMPTY;
        this.customs = EMPTY;
        _ = Inheritance.call(this, "setDownloads", .{ EMPTY });
        this.groups = EMPTY;
        this.options = EMPTY;
        this.permissions = EMPTY;
        this.specials = EMPTY;
    }
    

    pub fn setId(self: *Self, itemId: ?*String) void {
        self.itemId = itemId;
    }
    

    pub fn setNumber(self: *Self, number: ?*String) void {
        self.number = number;
    }
    

    pub fn setInBaskets(self: *Self, value: ?*String) void {
        self.inBaskets = value;
    }
    

    pub fn setWeight(self: *Self, value: ?*String) void {
        self.weight = value;
    }
    

    pub fn setNewOrUsed(self: *Self, value: ?*String) void {
        self.newOrUsed = value;
    }
    

    pub fn setSummary(self: *Self, value: ?*String) void {
        self.summary = value;
    }
    

    pub fn setDistributor(self: *Self, value: ?*String) void {
        self.distributor = value;
    }
    

    pub fn setIdUsedByDistributor(self: *Self, value: ?*String) void {
        self.idUsedByDistributor = value;
    }
    

    pub fn setProducedBy(self: *Self, value: ?*String) void {
        self.producedBy = value;
    }
    

    pub fn setProductionDate(self: *Self, value: ?*String) void {
        self.productionDate = value;
    }
    

    pub fn setStartProductionDate(self: *Self, value: ?*String) void {
        self.startProductionDate = value;
    }
    

    pub fn setDescription(self: *Self, value: ?*String) void {
        self.description = value;
    }
    

    pub fn setKeywords(self: *Self, value: ?*String) void {
        self.keywords = value;
    }
    

    pub fn setCategory(self: *Self, value: ?*String) void {
        self.category = value;
    }
    

    pub fn setType(self: *Self, value: ?*String) void {
        self.@"type" = value;
    }
    

    pub fn setSmallImage(self: *Self, value: ?*String) void {
        self.smallImage = value;
    }
    

    pub fn setMediumImage(self: *Self, value: ?*String) void {
        self.mediumImage = value;
    }
    

    pub fn setLargeImage(self: *Self, value: ?*String) void {
        self.largeImage = value;
    }
    

    pub fn setTimeEntered(self: *Self, value: ?*String) void {
        self.timeEntered = value;
    }
    

    pub fn setLastModified(self: *Self, value: ?*String) void {
        self.lastModified = value;
    }
    

    pub fn setPrice(self: *Self, value: ?*Money) void {
        self.price = value;
    }
    

    pub fn setComment(self: *Self, value: ?*String) void {
        self.comment = value;
    }
    

    pub fn setCustoms(self: *Self, value: ?*String) void {
        self.customs = value;
    }
    

    pub fn setDownloads(self: *Self, value: ?*String) void {
        self.downloads = value;
        if (!Inheritance.call(StringValidationUtil.getInstance().?, "isEmpty", .{ self.downloads })) {
            const downloadInteger: ?*Integer = Inheritance.upcast(?*Integer, Inheritance.callStatic(Integer, "valueOf", .{ self.downloads }));
            if (downloadInteger.?.intValue() != 0) {
                _ = Inheritance.call(self, "setDownloadable", .{ true });
            }
        }
    }
    

    pub fn setGroups(self: *Self, value: ?*String) void {
        self.groups = value;
    }
    

    pub fn setOptions(self: *Self, value: ?*String) void {
        self.options = value;
    }
    

    pub fn setPermissions(self: *Self, value: ?*String) void {
        self.permissions = value;
    }
    

    pub fn setSpecials(self: *Self, value: ?*String) void {
        self.specials = value;
    }
    

    pub fn setEnabled(self: *Self, value: ?*String) void {
        self.enabled = value;
    }
    

    pub fn getId(self: *Self) ?*String {
        return Inheritance.upcast(?*String, self.itemId);
    }
    

    pub fn getNumber(self: *Self) ?*String {
        return Inheritance.upcast(?*String, self.number);
    }
    

    pub fn getInBaskets(self: *Self) ?*String {
        return Inheritance.upcast(?*String, self.inBaskets);
    }
    

    pub fn getWeight(self: *Self) ?*String {
        return Inheritance.upcast(?*String, self.weight);
    }
    

    pub fn getNewOrUsed(self: *Self) ?*String {
        return Inheritance.upcast(?*String, self.newOrUsed);
    }
    

    pub fn getSummary(self: *Self) ?*String {
        return Inheritance.upcast(?*String, self.summary);
    }
    

    pub fn getDistributor(self: *Self) ?*String {
        return Inheritance.upcast(?*String, self.distributor);
    }
    

    pub fn getIdUsedByDistributor(self: *Self) ?*String {
        return Inheritance.upcast(?*String, self.idUsedByDistributor);
    }
    

    pub fn getProducedBy(self: *Self) ?*String {
        return Inheritance.upcast(?*String, self.producedBy);
    }
    

    pub fn getProductionDate(self: *Self) ?*String {
        return Inheritance.upcast(?*String, self.productionDate);
    }
    

    pub fn getStartProductionDate(self: *Self) ?*String {
        return Inheritance.upcast(?*String, self.startProductionDate);
    }
    

    pub fn getDescription(self: *Self) ?*String {
        return Inheritance.upcast(?*String, self.description);
    }
    

    pub fn getKeywords(self: *Self) ?*String {
        return Inheritance.upcast(?*String, self.keywords);
    }
    

    pub fn getCategory(self: *Self) ?*String {
        return Inheritance.upcast(?*String, self.category);
    }
    

    pub fn getType(self: *Self) ?*String {
        return Inheritance.upcast(?*String, self.@"type");
    }
    

    pub fn getSmallImage(self: *Self) ?*String {
        return Inheritance.upcast(?*String, self.smallImage);
    }
    

    pub fn getMediumImage(self: *Self) ?*String {
        return Inheritance.upcast(?*String, self.mediumImage);
    }
    

    pub fn getLargeImage(self: *Self) ?*String {
        return Inheritance.upcast(?*String, self.largeImage);
    }
    

    pub fn getTimeEntered(self: *Self) ?*String {
        return Inheritance.upcast(?*String, self.timeEntered);
    }
    

    pub fn getLastModified(self: *Self) ?*String {
        return Inheritance.upcast(?*String, self.lastModified);
    }
    

    pub fn getPrice(self: *Self) ?*Money {
        return Inheritance.upcast(?*Money, self.price);
    }
    

    pub fn getComment(self: *Self) ?*String {
        return Inheritance.upcast(?*String, self.comment);
    }
    

    pub fn getCustoms(self: *Self) ?*String {
        return Inheritance.upcast(?*String, self.customs);
    }
    

    pub fn getDownloads(self: *Self) ?*String {
        return Inheritance.upcast(?*String, self.downloads);
    }
    

    pub fn getGroups(self: *Self) ?*String {
        return Inheritance.upcast(?*String, self.groups);
    }
    

    pub fn getOptions(self: *Self) ?*String {
        return Inheritance.upcast(?*String, self.options);
    }
    

    pub fn getPermissions(self: *Self) ?*String {
        return Inheritance.upcast(?*String, self.permissions);
    }
    

    pub fn getSpecials(self: *Self) ?*String {
        return Inheritance.upcast(?*String, self.specials);
    }
    

    pub fn setDownloadable(self: *Self, downloadable: bool) void {
        self.downloadable = downloadable;
    }
    

    pub fn isDownloadable(self: *Self) bool {
        return self.downloadable;
    }
    

    pub fn getEnabled(self: *Self) ?*String {
        return Inheritance.upcast(?*String, self.enabled);
    }
    

    pub fn getTotal(self: *Self) ?*Money {
        const itemTotal: ?*Money = Inheritance.callStatic(Money, "create1", .{ self.price });
        _ = Inheritance.call(itemTotal.?, "multiply", .{ Inheritance.callStatic(Integer, "create1", .{ self.number }).intValue() });
        return Inheritance.upcast(?*Money, itemTotal);
    }
    

    pub fn toHashMap(self: *Self) ?*HashMap {
        if (Inheritance.call((jclinit_N74226: { Inheritance.clinit(LogConfigTypes); break :jclinit_N74226 Inheritance.Declaring(LogConfigTypes, "LOGGING").LOGGING; }).?, "contains", .{ Inheritance.fieldPointer(LogConfigTypeFactory.getInstance().?, "PRODUCTSEARCHLOGGING").* })) {
            _ = Inheritance.call(self.logUtil.?, "putF", .{ Inheritance.fieldPointer(self.commonStrings.?, "START").*, self, String.literal("toHashMap") });
        }
        const hashMap: ?*HashMap = Inheritance.upcast(?*HashMap, Inheritance.receiverOf(StdUtil.getInstance().?, "createHashMap").createHashMap());
        _ = Inheritance.call(hashMap.?, "put", .{ Inheritance.fieldPointer(self.basicItemData.?, "ID").*, self.itemId });
        _ = Inheritance.call(hashMap.?, "put", .{ Inheritance.fieldPointer(self.basicItemData.?, "NUMBER").*, self.number });
        _ = Inheritance.call(hashMap.?, "put", .{ Inheritance.fieldPointer(self.basicItemData.?, "INBASKETS").*, self.inBaskets });
        _ = Inheritance.call(hashMap.?, "put", .{ Inheritance.fieldPointer(self.basicItemData.?, "WEIGHT").*, self.weight });
        _ = Inheritance.call(hashMap.?, "put", .{ Inheritance.fieldPointer(EntryData.getInstance().?, "ENABLE").*, self.enabled });
        _ = Inheritance.call(hashMap.?, "put", .{ Inheritance.fieldPointer(self.basicItemData.?, "NEWORUSED").*, self.newOrUsed });
        _ = Inheritance.call(hashMap.?, "put", .{ Inheritance.fieldPointer(self.basicItemData.?, "SUMMARY").*, self.summary });
        _ = Inheritance.call(hashMap.?, "put", .{ Inheritance.fieldPointer(self.basicItemData.?, "DISTRIBUTOR").*, self.distributor });
        _ = Inheritance.call(hashMap.?, "put", .{ Inheritance.fieldPointer(self.basicItemData.?, "IDUSEDBYDISTRIBUTOR").*, self.idUsedByDistributor });
        _ = Inheritance.call(hashMap.?, "put", .{ Inheritance.fieldPointer(self.basicItemData.?, "PRODUCEDBY").*, self.producedBy });
        _ = Inheritance.call(hashMap.?, "put", .{ Inheritance.fieldPointer(self.basicItemData.?, "PRODUCTIONDATE").*, self.productionDate });
        _ = Inheritance.call(hashMap.?, "put", .{ Inheritance.fieldPointer(self.basicItemData.?, "STARTPRODUCTIONDATE").*, self.startProductionDate });
        _ = Inheritance.call(hashMap.?, "put", .{ Inheritance.fieldPointer(self.basicItemData.?, "DESCRIPTION").*, self.description });
        _ = Inheritance.call(hashMap.?, "put", .{ Inheritance.fieldPointer(self.basicItemData.?, "KEYWORDS").*, self.keywords });
        _ = Inheritance.call(hashMap.?, "put", .{ Inheritance.fieldPointer(self.basicItemData.?, "CATEGORY").*, self.category });
        _ = Inheritance.call(hashMap.?, "put", .{ Inheritance.fieldPointer(self.basicItemData.?, "TYPE").*, self.@"type" });
        _ = Inheritance.call(hashMap.?, "put", .{ Inheritance.fieldPointer(self.basicItemData.?, "SMALLIMAGE").*, self.smallImage });
        _ = Inheritance.call(hashMap.?, "put", .{ Inheritance.fieldPointer(self.basicItemData.?, "MEDIUMIMAGE").*, self.mediumImage });
        _ = Inheritance.call(hashMap.?, "put", .{ Inheritance.fieldPointer(self.basicItemData.?, "LARGEIMAGE").*, self.largeImage });
        const calendar: ?*Calendar = Inheritance.upcast(?*Calendar, Calendar.getInstance());
        const time: ?*String = Inheritance.upcast(?*String, String.valueOf(Inheritance.callStatic(Long, "create1", .{ calendar.?.getTimeInMillis() })));
        _ = Inheritance.call(hashMap.?, "put", .{ Inheritance.fieldPointer(EntryData.getInstance().?, "LASTMODIFIED").*, time });
        _ = Inheritance.call(hashMap.?, "put", .{ Inheritance.fieldPointer(self.basicItemData.?, "PRICE").*, Object.toString(Object.of(self.price)) });
        _ = Inheritance.call(hashMap.?, "put", .{ Inheritance.fieldPointer(self.basicItemData.?, "COMMENT").*, self.comment });
        _ = Inheritance.call(hashMap.?, "put", .{ Inheritance.fieldPointer(self.basicItemData.?, "CUSTOMS").*, self.customs });
        _ = Inheritance.call(hashMap.?, "put", .{ Inheritance.fieldPointer(self.basicItemData.?, "DOWNLOADS").*, self.getDownloads() });
        _ = Inheritance.call(hashMap.?, "put", .{ Inheritance.fieldPointer(self.basicItemData.?, "GROUPS").*, self.groups });
        _ = Inheritance.call(hashMap.?, "put", .{ Inheritance.fieldPointer(self.basicItemData.?, "OPTIONS").*, self.options });
        _ = Inheritance.call(hashMap.?, "put", .{ Inheritance.fieldPointer(self.basicItemData.?, "PERMISSIONS").*, self.permissions });
        _ = Inheritance.call(hashMap.?, "put", .{ Inheritance.fieldPointer(self.basicItemData.?, "SPECIALS").*, self.specials });
        return Inheritance.upcast(?*HashMap, hashMap);
    }
    

    pub fn toVector(self: *Self) ?*BasicArrayList {
        if (Inheritance.call((jclinit_N75975: { Inheritance.clinit(LogConfigTypes); break :jclinit_N75975 Inheritance.Declaring(LogConfigTypes, "LOGGING").LOGGING; }).?, "contains", .{ Inheritance.fieldPointer(LogConfigTypeFactory.getInstance().?, "PRODUCTSEARCHLOGGING").* })) {
            _ = Inheritance.call(self.logUtil.?, "putF", .{ Inheritance.fieldPointer(self.commonStrings.?, "START").*, self, String.literal("toVector") });
        }
        const values: ?*BasicArrayList = Inheritance.upcast(?*BasicArrayList, BasicArrayListD.create());
        _ = Inheritance.call(values.?, "add", .{ self.itemId });
        _ = Inheritance.call(values.?, "add", .{ self.number });
        _ = Inheritance.call(values.?, "add", .{ self.inBaskets });
        _ = Inheritance.call(values.?, "add", .{ self.weight });
        _ = Inheritance.call(values.?, "add", .{ self.enabled });
        _ = Inheritance.call(values.?, "add", .{ self.newOrUsed });
        _ = Inheritance.call(values.?, "add", .{ self.summary });
        _ = Inheritance.call(values.?, "add", .{ self.distributor });
        _ = Inheritance.call(values.?, "add", .{ self.idUsedByDistributor });
        _ = Inheritance.call(values.?, "add", .{ self.producedBy });
        _ = Inheritance.call(values.?, "add", .{ self.productionDate });
        _ = Inheritance.call(values.?, "add", .{ self.startProductionDate });
        _ = Inheritance.call(values.?, "add", .{ self.description });
        _ = Inheritance.call(values.?, "add", .{ self.keywords });
        _ = Inheritance.call(values.?, "add", .{ self.category });
        _ = Inheritance.call(values.?, "add", .{ self.@"type" });
        _ = Inheritance.call(values.?, "add", .{ self.getSmallImage() });
        _ = Inheritance.call(values.?, "add", .{ self.getMediumImage() });
        _ = Inheritance.call(values.?, "add", .{ self.getLargeImage() });
        const calendar: ?*Calendar = Inheritance.upcast(?*Calendar, Calendar.getInstance());
        const time: ?*String = Inheritance.upcast(?*String, String.valueOf(Inheritance.callStatic(Long, "create1", .{ calendar.?.getTimeInMillis() })));
        _ = Inheritance.call(values.?, "add", .{ time });
        _ = Inheritance.call(values.?, "add", .{ time });
        _ = Inheritance.call(values.?, "add", .{ Object.toString(Object.of(self.price)) });
        _ = Inheritance.call(values.?, "add", .{ self.comment });
        _ = Inheritance.call(values.?, "add", .{ self.customs });
        _ = Inheritance.call(values.?, "add", .{ self.getDownloads() });
        _ = Inheritance.call(values.?, "add", .{ self.groups });
        _ = Inheritance.call(values.?, "add", .{ self.options });
        _ = Inheritance.call(values.?, "add", .{ self.permissions });
        _ = Inheritance.call(values.?, "add", .{ self.specials });
        return Inheritance.upcast(?*BasicArrayList, values);
    }
    

    // throws Exception
    pub fn getKey(self: *Self) ?Object {
        return Inheritance.upcast(?Object, Inheritance.upcast(?Object, Inheritance.cast(?Object, self.getId())));
    }
};

