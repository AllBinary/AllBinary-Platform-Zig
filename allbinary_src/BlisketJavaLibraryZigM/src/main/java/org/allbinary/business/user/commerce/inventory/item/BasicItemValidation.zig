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
const LogUtil = @import("org/allbinary/logic/communication/log/LogUtil.zig").LogUtil;
const AbSqlData = @import("org/allbinary/logic/communication/sql/AbSqlData.zig").AbSqlData;
const Validation = @import("org/allbinary/logic/control/validate/Validation.zig").Validation;
const StringMaker = @import("org/allbinary/logic/string/StringMaker.zig").StringMaker;
const StringValidationUtil = @import("org/allbinary/logic/string/StringValidationUtil.zig").StringValidationUtil;
const Document = @import("org/w3c/dom/Document.zig").Document;
const Node = @import("org/w3c/dom/Node.zig").Node;
const LogConfigTypeFactory = @import("org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory.zig").LogConfigTypeFactory;
const LogConfigTypes = @import("org/allbinary/logic/communication/log/config/type/LogConfigTypes.zig").LogConfigTypes;
const ItemInterface = @import("org/allbinary/business/user/commerce/inventory/item/ItemInterface.zig").ItemInterface;
const Boolean = @import("java/lang/Boolean.zig").Boolean;
const Exception = @import("java/lang/Exception.zig").Exception;

pub const BasicItemValidation = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.business.user.commerce.inventory.item.BasicItemValidation";
    base: Validation = undefined,
    logUtil: ?*LogUtil = null,
    MAXWEIGHT: i32 = 0,
    MAXPRICE: i32 = 0,
    itemInterface: ?*ItemInterface = null,

    fn initFields(this: *Self) void {
        this.logUtil = Inheritance.upcast(?*LogUtil, LogUtil.getInstance());
        this.MAXWEIGHT = 14;
        this.MAXPRICE = 14;
        
    }
    

    pub fn create1(itemInterface: ?*ItemInterface) *Self {
        const this = allocator.create(Self) catch unreachable;
        this.* = .{};
        Inheritance.setDynamic(this);
        this.jinit1(itemInterface);
        return this;
    }

    pub fn jinit1(this: *Self, itemInterface: ?*ItemInterface) void {
        _ = &this;
        Inheritance.construct(&this.base, "create", .{});
        this.initFields();
        this.itemInterface = itemInterface;
        Inheritance.bindOverrides(this);
    }
    

    pub fn isValid(self: *Self) ?*Boolean {
        { // try
            if (Object.isNull(Inheritance.receiver(self.itemInterface.?, "getId").getId()) or Inheritance.receiverOf(Inheritance.receiver(self.itemInterface.?, "getId").getId().?, "length").length() < 1 or Inheritance.arithmetic(.greater, Inheritance.receiverOf(Inheritance.receiver(self.itemInterface.?, "getId").getId().?, "length").length(), (jclinit_N66254: { Inheritance.clinit(AbSqlData); break :jclinit_N66254 Inheritance.Declaring(AbSqlData, "MAXNUM").MAXNUM; }))) {
                return Inheritance.upcast(?*Boolean, Inheritance.upcast(?*Boolean, (jclinit_N66280: { Inheritance.clinit(Boolean); break :jclinit_N66280 Inheritance.Declaring(Boolean, "FALSE").FALSE; })));
            }
            const stringValidationUtil: ?*StringValidationUtil = Inheritance.upcast(?*StringValidationUtil, StringValidationUtil.getInstance());
            if (!Object.isNull(Inheritance.receiver(self.itemInterface.?, "getId").getId()) and !Inheritance.call(stringValidationUtil.?, "isNumber", .{ Inheritance.receiver(self.itemInterface.?, "getId").getId() })) {
                return Inheritance.upcast(?*Boolean, Inheritance.upcast(?*Boolean, (jclinit_N66429: { Inheritance.clinit(Boolean); break :jclinit_N66429 Inheritance.Declaring(Boolean, "FALSE").FALSE; })));
            }
            if (Object.isNull(Inheritance.receiver(self.itemInterface.?, "getNumber").getNumber()) or Inheritance.receiverOf(Inheritance.receiver(self.itemInterface.?, "getNumber").getNumber().?, "length").length() < 1 or Inheritance.arithmetic(.greater, Inheritance.receiverOf(Inheritance.receiver(self.itemInterface.?, "getNumber").getNumber().?, "length").length(), (jclinit_N66555: { Inheritance.clinit(AbSqlData); break :jclinit_N66555 Inheritance.Declaring(AbSqlData, "MAXNUM").MAXNUM; }))) {
                return Inheritance.upcast(?*Boolean, Inheritance.upcast(?*Boolean, (jclinit_N66581: { Inheritance.clinit(Boolean); break :jclinit_N66581 Inheritance.Declaring(Boolean, "FALSE").FALSE; })));
            }
            if (!Object.isNull(Inheritance.receiver(self.itemInterface.?, "getNumber").getNumber()) and !Inheritance.call(stringValidationUtil.?, "isNumber", .{ Inheritance.receiver(self.itemInterface.?, "getNumber").getNumber() })) {
                return Inheritance.upcast(?*Boolean, Inheritance.upcast(?*Boolean, (jclinit_N66687: { Inheritance.clinit(Boolean); break :jclinit_N66687 Inheritance.Declaring(Boolean, "FALSE").FALSE; })));
            }
            if (Object.isNull(Inheritance.receiver(self.itemInterface.?, "getInBaskets").getInBaskets()) or Inheritance.receiverOf(Inheritance.receiver(self.itemInterface.?, "getInBaskets").getInBaskets().?, "length").length() < 1 or Inheritance.arithmetic(.greater, Inheritance.receiverOf(Inheritance.receiver(self.itemInterface.?, "getInBaskets").getInBaskets().?, "length").length(), (jclinit_N66813: { Inheritance.clinit(AbSqlData); break :jclinit_N66813 Inheritance.Declaring(AbSqlData, "MAXNUM").MAXNUM; }))) {
                return Inheritance.upcast(?*Boolean, Inheritance.upcast(?*Boolean, (jclinit_N66839: { Inheritance.clinit(Boolean); break :jclinit_N66839 Inheritance.Declaring(Boolean, "FALSE").FALSE; })));
            }
            if (!Object.isNull(Inheritance.receiver(self.itemInterface.?, "getInBaskets").getInBaskets()) and !Inheritance.call(stringValidationUtil.?, "isNumber", .{ Inheritance.receiver(self.itemInterface.?, "getInBaskets").getInBaskets() })) {
                return Inheritance.upcast(?*Boolean, Inheritance.upcast(?*Boolean, (jclinit_N66945: { Inheritance.clinit(Boolean); break :jclinit_N66945 Inheritance.Declaring(Boolean, "FALSE").FALSE; })));
            }
            if (Object.isNull(Inheritance.receiver(self.itemInterface.?, "getWeight").getWeight()) or Inheritance.receiverOf(Inheritance.receiver(self.itemInterface.?, "getWeight").getWeight().?, "length").length() < 1 or Inheritance.receiverOf(Inheritance.receiver(self.itemInterface.?, "getWeight").getWeight().?, "length").length() > self.MAXWEIGHT) {
                return Inheritance.upcast(?*Boolean, Inheritance.upcast(?*Boolean, (jclinit_N67092: { Inheritance.clinit(Boolean); break :jclinit_N67092 Inheritance.Declaring(Boolean, "FALSE").FALSE; })));
            }
            if (!Object.isNull(Inheritance.receiver(self.itemInterface.?, "getWeight").getWeight()) and !Inheritance.call(stringValidationUtil.?, "isNumber", .{ Inheritance.receiver(self.itemInterface.?, "getWeight").getWeight() })) {
                return Inheritance.upcast(?*Boolean, Inheritance.upcast(?*Boolean, (jclinit_N67198: { Inheritance.clinit(Boolean); break :jclinit_N67198 Inheritance.Declaring(Boolean, "FALSE").FALSE; })));
            }
            if (Object.isNull(Inheritance.receiver(self.itemInterface.?, "getEnabled").getEnabled()) or Inheritance.receiverOf(Inheritance.receiver(self.itemInterface.?, "getEnabled").getEnabled().?, "length").length() < 1 or Inheritance.arithmetic(.greater, Inheritance.receiverOf(Inheritance.receiver(self.itemInterface.?, "getEnabled").getEnabled().?, "length").length(), (jclinit_N67324: { Inheritance.clinit(AbSqlData); break :jclinit_N67324 Inheritance.Declaring(AbSqlData, "MAXSTRING").MAXSTRING; }))) {
                return Inheritance.upcast(?*Boolean, Inheritance.upcast(?*Boolean, (jclinit_N67350: { Inheritance.clinit(Boolean); break :jclinit_N67350 Inheritance.Declaring(Boolean, "FALSE").FALSE; })));
            }
            if (Object.isNull(Inheritance.receiver(self.itemInterface.?, "getNewOrUsed").getNewOrUsed()) or Inheritance.receiverOf(Inheritance.receiver(self.itemInterface.?, "getNewOrUsed").getNewOrUsed().?, "length").length() < 1 or Inheritance.arithmetic(.greater, Inheritance.receiverOf(Inheritance.receiver(self.itemInterface.?, "getNewOrUsed").getNewOrUsed().?, "length").length(), (jclinit_N67476: { Inheritance.clinit(AbSqlData); break :jclinit_N67476 Inheritance.Declaring(AbSqlData, "MAXSTRING").MAXSTRING; }))) {
                return Inheritance.upcast(?*Boolean, Inheritance.upcast(?*Boolean, (jclinit_N67502: { Inheritance.clinit(Boolean); break :jclinit_N67502 Inheritance.Declaring(Boolean, "FALSE").FALSE; })));
            }
            if (Object.isNull(Inheritance.receiver(self.itemInterface.?, "getSummary").getSummary()) or Inheritance.receiverOf(Inheritance.receiver(self.itemInterface.?, "getSummary").getSummary().?, "length").length() < 1 or Inheritance.arithmetic(.greater, Inheritance.receiverOf(Inheritance.receiver(self.itemInterface.?, "getSummary").getSummary().?, "length").length(), (jclinit_N67628: { Inheritance.clinit(AbSqlData); break :jclinit_N67628 Inheritance.Declaring(AbSqlData, "MAXSTRING").MAXSTRING; }))) {
                return Inheritance.upcast(?*Boolean, Inheritance.upcast(?*Boolean, (jclinit_N67654: { Inheritance.clinit(Boolean); break :jclinit_N67654 Inheritance.Declaring(Boolean, "FALSE").FALSE; })));
            }
            if (Object.isNull(Inheritance.receiver(self.itemInterface.?, "getDescription").getDescription()) or Inheritance.receiverOf(Inheritance.receiver(self.itemInterface.?, "getDescription").getDescription().?, "length").length() < 1 or Inheritance.arithmetic(.greater, Inheritance.receiverOf(Inheritance.receiver(self.itemInterface.?, "getDescription").getDescription().?, "length").length(), (jclinit_N67780: { Inheritance.clinit(AbSqlData); break :jclinit_N67780 Inheritance.Declaring(AbSqlData, "MAXBLOB").MAXBLOB; }))) {
                return Inheritance.upcast(?*Boolean, Inheritance.upcast(?*Boolean, (jclinit_N67806: { Inheritance.clinit(Boolean); break :jclinit_N67806 Inheritance.Declaring(Boolean, "FALSE").FALSE; })));
            }
            if (Object.isNull(Inheritance.receiver(self.itemInterface.?, "getKeywords").getKeywords()) or Inheritance.receiverOf(Inheritance.receiver(self.itemInterface.?, "getKeywords").getKeywords().?, "length").length() < 1 or Inheritance.arithmetic(.greater, Inheritance.receiverOf(Inheritance.receiver(self.itemInterface.?, "getKeywords").getKeywords().?, "length").length(), (jclinit_N67936: { Inheritance.clinit(AbSqlData); break :jclinit_N67936 Inheritance.Declaring(AbSqlData, "MAXSTRING").MAXSTRING; }))) {
                return Inheritance.upcast(?*Boolean, Inheritance.upcast(?*Boolean, (jclinit_N67962: { Inheritance.clinit(Boolean); break :jclinit_N67962 Inheritance.Declaring(Boolean, "FALSE").FALSE; })));
            }
            if (Object.isNull(Inheritance.receiver(self.itemInterface.?, "getCategory").getCategory()) or Inheritance.receiverOf(Inheritance.receiver(self.itemInterface.?, "getCategory").getCategory().?, "length").length() < 1 or Inheritance.arithmetic(.greater, Inheritance.receiverOf(Inheritance.receiver(self.itemInterface.?, "getCategory").getCategory().?, "length").length(), (jclinit_N68088: { Inheritance.clinit(AbSqlData); break :jclinit_N68088 Inheritance.Declaring(AbSqlData, "MAXSTRING").MAXSTRING; }))) {
                return Inheritance.upcast(?*Boolean, Inheritance.upcast(?*Boolean, (jclinit_N68114: { Inheritance.clinit(Boolean); break :jclinit_N68114 Inheritance.Declaring(Boolean, "FALSE").FALSE; })));
            }
            if (Object.isNull(Inheritance.receiver(self.itemInterface.?, "getType").getType()) or Inheritance.receiverOf(Inheritance.receiver(self.itemInterface.?, "getType").getType().?, "length").length() < 1 or Inheritance.arithmetic(.greater, Inheritance.receiverOf(Inheritance.receiver(self.itemInterface.?, "getType").getType().?, "length").length(), (jclinit_N68240: { Inheritance.clinit(AbSqlData); break :jclinit_N68240 Inheritance.Declaring(AbSqlData, "MAXSTRING").MAXSTRING; }))) {
                return Inheritance.upcast(?*Boolean, Inheritance.upcast(?*Boolean, (jclinit_N68266: { Inheritance.clinit(Boolean); break :jclinit_N68266 Inheritance.Declaring(Boolean, "FALSE").FALSE; })));
            }
            if (Object.isNull(Inheritance.receiver(self.itemInterface.?, "getPrice").getPrice()) or !Inheritance.receiverOf(Inheritance.receiver(self.itemInterface.?, "getPrice").getPrice().?, "isValid").isValid()) {
                return Inheritance.upcast(?*Boolean, Inheritance.upcast(?*Boolean, (jclinit_N68361: { Inheritance.clinit(Boolean); break :jclinit_N68361 Inheritance.Declaring(Boolean, "FALSE").FALSE; })));
            }
            if (Object.isNull(Inheritance.receiver(self.itemInterface.?, "getCustoms").getCustoms()) or Inheritance.receiverOf(Inheritance.receiver(self.itemInterface.?, "getCustoms").getCustoms().?, "length").length() < 1 or Inheritance.arithmetic(.greater, Inheritance.receiverOf(Inheritance.receiver(self.itemInterface.?, "getCustoms").getCustoms().?, "length").length(), (jclinit_N68491: { Inheritance.clinit(AbSqlData); break :jclinit_N68491 Inheritance.Declaring(AbSqlData, "MAXNUM").MAXNUM; }))) {
                return Inheritance.upcast(?*Boolean, Inheritance.upcast(?*Boolean, (jclinit_N68517: { Inheritance.clinit(Boolean); break :jclinit_N68517 Inheritance.Declaring(Boolean, "FALSE").FALSE; })));
            }
            if (Object.isNull(Inheritance.receiver(self.itemInterface.?, "getDownloads").getDownloads()) or Inheritance.receiverOf(Inheritance.receiver(self.itemInterface.?, "getDownloads").getDownloads().?, "length").length() < 1 or Inheritance.arithmetic(.greater, Inheritance.receiverOf(Inheritance.receiver(self.itemInterface.?, "getDownloads").getDownloads().?, "length").length(), (jclinit_N68647: { Inheritance.clinit(AbSqlData); break :jclinit_N68647 Inheritance.Declaring(AbSqlData, "MAXNUM").MAXNUM; }))) {
                return Inheritance.upcast(?*Boolean, Inheritance.upcast(?*Boolean, (jclinit_N68673: { Inheritance.clinit(Boolean); break :jclinit_N68673 Inheritance.Declaring(Boolean, "FALSE").FALSE; })));
            }
            if (Object.isNull(Inheritance.receiver(self.itemInterface.?, "getGroups").getGroups()) or Inheritance.receiverOf(Inheritance.receiver(self.itemInterface.?, "getGroups").getGroups().?, "length").length() < 1 or Inheritance.arithmetic(.greater, Inheritance.receiverOf(Inheritance.receiver(self.itemInterface.?, "getGroups").getGroups().?, "length").length(), (jclinit_N68799: { Inheritance.clinit(AbSqlData); break :jclinit_N68799 Inheritance.Declaring(AbSqlData, "MAXNUM").MAXNUM; }))) {
                return Inheritance.upcast(?*Boolean, Inheritance.upcast(?*Boolean, (jclinit_N68825: { Inheritance.clinit(Boolean); break :jclinit_N68825 Inheritance.Declaring(Boolean, "FALSE").FALSE; })));
            }
            if (Object.isNull(Inheritance.receiver(self.itemInterface.?, "getOptions").getOptions()) or Inheritance.receiverOf(Inheritance.receiver(self.itemInterface.?, "getOptions").getOptions().?, "length").length() < 1 or Inheritance.arithmetic(.greater, Inheritance.receiverOf(Inheritance.receiver(self.itemInterface.?, "getOptions").getOptions().?, "length").length(), (jclinit_N68951: { Inheritance.clinit(AbSqlData); break :jclinit_N68951 Inheritance.Declaring(AbSqlData, "MAXNUM").MAXNUM; }))) {
                return Inheritance.upcast(?*Boolean, Inheritance.upcast(?*Boolean, (jclinit_N68977: { Inheritance.clinit(Boolean); break :jclinit_N68977 Inheritance.Declaring(Boolean, "FALSE").FALSE; })));
            }
            if (Object.isNull(Inheritance.receiver(self.itemInterface.?, "getPermissions").getPermissions()) or Inheritance.receiverOf(Inheritance.receiver(self.itemInterface.?, "getPermissions").getPermissions().?, "length").length() < 1 or Inheritance.arithmetic(.greater, Inheritance.receiverOf(Inheritance.receiver(self.itemInterface.?, "getPermissions").getPermissions().?, "length").length(), (jclinit_N69103: { Inheritance.clinit(AbSqlData); break :jclinit_N69103 Inheritance.Declaring(AbSqlData, "MAXNUM").MAXNUM; }))) {
                return Inheritance.upcast(?*Boolean, Inheritance.upcast(?*Boolean, (jclinit_N69129: { Inheritance.clinit(Boolean); break :jclinit_N69129 Inheritance.Declaring(Boolean, "FALSE").FALSE; })));
            }
            if (Object.isNull(Inheritance.receiver(self.itemInterface.?, "getSpecials").getSpecials()) or Inheritance.receiverOf(Inheritance.receiver(self.itemInterface.?, "getSpecials").getSpecials().?, "length").length() < 1 or Inheritance.arithmetic(.greater, Inheritance.receiverOf(Inheritance.receiver(self.itemInterface.?, "getSpecials").getSpecials().?, "length").length(), (jclinit_N69255: { Inheritance.clinit(AbSqlData); break :jclinit_N69255 Inheritance.Declaring(AbSqlData, "MAXNUM").MAXNUM; }))) {
                return Inheritance.upcast(?*Boolean, Inheritance.upcast(?*Boolean, (jclinit_N69281: { Inheritance.clinit(Boolean); break :jclinit_N69281 Inheritance.Declaring(Boolean, "FALSE").FALSE; })));
            }
            return Inheritance.upcast(?*Boolean, Inheritance.upcast(?*Boolean, (jclinit_N69304: { Inheritance.clinit(Boolean); break :jclinit_N69304 Inheritance.Declaring(Boolean, "TRUE").TRUE; })));
        }
        // catch (Exception e):
//             if (Inheritance.call((jclinit_N69343: { Inheritance.clinit(LogConfigTypes); break :jclinit_N69343 Inheritance.Declaring(LogConfigTypes, "LOGGING").LOGGING; }).?, "contains", .{ Inheritance.fieldPointer(LogConfigTypeFactory.getInstance().?, "SQLTAGSERROR").* })) {
//                 _ = Inheritance.call(self.logUtil.?, "put", .{ String.literal("Failed to validate form"), self, Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "IS_VALID").*, e });
//             }
//             return Inheritance.upcast(?*Boolean, Inheritance.upcast(?*Boolean, (jclinit_N69458: { Inheritance.clinit(Boolean); break :jclinit_N69458 Inheritance.Declaring(Boolean, "FALSE").FALSE; })));
    }
    

    pub fn validationInfo(self: *Self) ?*String {
        { // try
            const stringBuffer: ?*StringMaker = StringMaker.create();
            if (Object.isNull(Inheritance.receiver(self.itemInterface.?, "getId").getId()) or Inheritance.receiverOf(Inheritance.receiver(self.itemInterface.?, "getId").getId().?, "length").length() < 1 or Inheritance.arithmetic(.greater, Inheritance.receiverOf(Inheritance.receiver(self.itemInterface.?, "getId").getId().?, "length").length(), (jclinit_N69680: { Inheritance.clinit(AbSqlData); break :jclinit_N69680 Inheritance.Declaring(AbSqlData, "MAXNUM").MAXNUM; }))) {
                _ = Inheritance.call(stringBuffer.?, "append", .{ String.plus(String.plus(String.literal("Id is invalid. Must be number < "), (jclinit_N69735: { Inheritance.clinit(AbSqlData); break :jclinit_N69735 Inheritance.Declaring(AbSqlData, "MAXNUM").MAXNUM; })), String.literal(" and > 0 digits.<br />")) });
            }
            const stringValidationUtil: ?*StringValidationUtil = Inheritance.upcast(?*StringValidationUtil, StringValidationUtil.getInstance());
            if (!Object.isNull(Inheritance.receiver(self.itemInterface.?, "getId").getId()) and !Inheritance.call(stringValidationUtil.?, "isNumber", .{ Inheritance.receiver(self.itemInterface.?, "getId").getId() })) {
                _ = Inheritance.call(stringBuffer.?, "append", .{ String.literal("Id is invalid. Must be > 0.<br />") });
            }
            if (Object.isNull(Inheritance.receiver(self.itemInterface.?, "getNumber").getNumber()) or Inheritance.receiverOf(Inheritance.receiver(self.itemInterface.?, "getNumber").getNumber().?, "length").length() < 1 or Inheritance.arithmetic(.greater, Inheritance.receiverOf(Inheritance.receiver(self.itemInterface.?, "getNumber").getNumber().?, "length").length(), (jclinit_N70025: { Inheritance.clinit(AbSqlData); break :jclinit_N70025 Inheritance.Declaring(AbSqlData, "MAXNUM").MAXNUM; }))) {
                _ = Inheritance.call(stringBuffer.?, "append", .{ String.plus(String.plus(String.literal("Number of items is invalid. Must be number < "), (jclinit_N70080: { Inheritance.clinit(AbSqlData); break :jclinit_N70080 Inheritance.Declaring(AbSqlData, "MAXNUM").MAXNUM; })), String.literal(" and > 0 digits.<br />")) });
            }
            if (!Object.isNull(Inheritance.receiver(self.itemInterface.?, "getNumber").getNumber()) and !Inheritance.call(stringValidationUtil.?, "isNumber", .{ Inheritance.receiver(self.itemInterface.?, "getNumber").getNumber() })) {
                _ = Inheritance.call(stringBuffer.?, "append", .{ String.literal("Number of items value is not a valid number.<br />") });
            }
            if (Object.isNull(Inheritance.receiver(self.itemInterface.?, "getInBaskets").getInBaskets()) or Inheritance.receiverOf(Inheritance.receiver(self.itemInterface.?, "getInBaskets").getInBaskets().?, "length").length() < 1 or Inheritance.arithmetic(.greater, Inheritance.receiverOf(Inheritance.receiver(self.itemInterface.?, "getInBaskets").getInBaskets().?, "length").length(), (jclinit_N70327: { Inheritance.clinit(AbSqlData); break :jclinit_N70327 Inheritance.Declaring(AbSqlData, "MAXNUM").MAXNUM; }))) {
                _ = Inheritance.call(stringBuffer.?, "append", .{ String.plus(String.plus(String.literal("Number in baskets is invalid. Must be < "), (jclinit_N70382: { Inheritance.clinit(AbSqlData); break :jclinit_N70382 Inheritance.Declaring(AbSqlData, "MAXNUM").MAXNUM; })), String.literal(" and > 0 digits.<br />")) });
            }
            if (!Object.isNull(Inheritance.receiver(self.itemInterface.?, "getInBaskets").getInBaskets()) and !Inheritance.call(stringValidationUtil.?, "isNumber", .{ Inheritance.receiver(self.itemInterface.?, "getInBaskets").getInBaskets() })) {
                _ = Inheritance.call(stringBuffer.?, "append", .{ String.literal("In Baskets value is not a valid number.<br />") });
            }
            if (Object.isNull(Inheritance.receiver(self.itemInterface.?, "getWeight").getWeight()) or Inheritance.receiverOf(Inheritance.receiver(self.itemInterface.?, "getWeight").getWeight().?, "length").length() < 1 or Inheritance.receiverOf(Inheritance.receiver(self.itemInterface.?, "getWeight").getWeight().?, "length").length() > self.MAXWEIGHT) {
                _ = Inheritance.call(stringBuffer.?, "append", .{ String.plus(String.plus(String.literal("Weight value is invalid. Must be < "), self.MAXWEIGHT), String.literal(" and > 0 digits.<br />")) });
            }
            if (!Object.isNull(Inheritance.receiver(self.itemInterface.?, "getWeight").getWeight()) and !Inheritance.call(stringValidationUtil.?, "isNumber", .{ Inheritance.receiver(self.itemInterface.?, "getWeight").getWeight() })) {
                _ = Inheritance.call(stringBuffer.?, "append", .{ String.literal("Weight value is not a valid number.<br />") });
            }
            if (Object.isNull(Inheritance.receiver(self.itemInterface.?, "getEnabled").getEnabled()) or Inheritance.receiverOf(Inheritance.receiver(self.itemInterface.?, "getEnabled").getEnabled().?, "length").length() < 1 or Inheritance.arithmetic(.greater, Inheritance.receiverOf(Inheritance.receiver(self.itemInterface.?, "getEnabled").getEnabled().?, "length").length(), (jclinit_N70921: { Inheritance.clinit(AbSqlData); break :jclinit_N70921 Inheritance.Declaring(AbSqlData, "MAXSTRING").MAXSTRING; }))) {
                _ = Inheritance.call(stringBuffer.?, "append", .{ String.plus(String.plus(String.literal("For Sale value is invalid. Must be < "), (jclinit_N70976: { Inheritance.clinit(AbSqlData); break :jclinit_N70976 Inheritance.Declaring(AbSqlData, "MAXSTRING").MAXSTRING; })), String.literal(" and > 0 characters long.<br />")) });
            }
            if (Object.isNull(Inheritance.receiver(self.itemInterface.?, "getNewOrUsed").getNewOrUsed()) or Inheritance.receiverOf(Inheritance.receiver(self.itemInterface.?, "getNewOrUsed").getNewOrUsed().?, "length").length() < 1 or Inheritance.arithmetic(.greater, Inheritance.receiverOf(Inheritance.receiver(self.itemInterface.?, "getNewOrUsed").getNewOrUsed().?, "length").length(), (jclinit_N71110: { Inheritance.clinit(AbSqlData); break :jclinit_N71110 Inheritance.Declaring(AbSqlData, "MAXSTRING").MAXSTRING; }))) {
                _ = Inheritance.call(stringBuffer.?, "append", .{ String.plus(String.plus(String.literal("New Or Used value is invalid. Must be < "), (jclinit_N71165: { Inheritance.clinit(AbSqlData); break :jclinit_N71165 Inheritance.Declaring(AbSqlData, "MAXSTRING").MAXSTRING; })), String.literal(" and > 0 characters long.<br />")) });
            }
            if (Object.isNull(Inheritance.receiver(self.itemInterface.?, "getSummary").getSummary()) or Inheritance.receiverOf(Inheritance.receiver(self.itemInterface.?, "getSummary").getSummary().?, "length").length() < 1 or Inheritance.arithmetic(.greater, Inheritance.receiverOf(Inheritance.receiver(self.itemInterface.?, "getSummary").getSummary().?, "length").length(), (jclinit_N71299: { Inheritance.clinit(AbSqlData); break :jclinit_N71299 Inheritance.Declaring(AbSqlData, "MAXSTRING").MAXSTRING; }))) {
                _ = Inheritance.call(stringBuffer.?, "append", .{ String.plus(String.plus(String.literal("Summary value is invalid. Must be < "), (jclinit_N71354: { Inheritance.clinit(AbSqlData); break :jclinit_N71354 Inheritance.Declaring(AbSqlData, "MAXSTRING").MAXSTRING; })), String.literal(" and > 0 characters long.<br />")) });
            }
            if (Object.isNull(Inheritance.receiver(self.itemInterface.?, "getDescription").getDescription()) or Inheritance.receiverOf(Inheritance.receiver(self.itemInterface.?, "getDescription").getDescription().?, "length").length() < 1 or Inheritance.arithmetic(.greater, Inheritance.receiverOf(Inheritance.receiver(self.itemInterface.?, "getDescription").getDescription().?, "length").length(), (jclinit_N71488: { Inheritance.clinit(AbSqlData); break :jclinit_N71488 Inheritance.Declaring(AbSqlData, "MAXBLOB").MAXBLOB; }))) {
                _ = Inheritance.call(stringBuffer.?, "append", .{ String.plus(String.plus(String.literal("Description value is invalid. Must be < "), (jclinit_N71543: { Inheritance.clinit(AbSqlData); break :jclinit_N71543 Inheritance.Declaring(AbSqlData, "MAXBLOB").MAXBLOB; })), String.literal(" and > 0 characters long.<br />")) });
            }
            if (Object.isNull(Inheritance.receiver(self.itemInterface.?, "getKeywords").getKeywords()) or Inheritance.receiverOf(Inheritance.receiver(self.itemInterface.?, "getKeywords").getKeywords().?, "length").length() < 1 or Inheritance.arithmetic(.greater, Inheritance.receiverOf(Inheritance.receiver(self.itemInterface.?, "getKeywords").getKeywords().?, "length").length(), (jclinit_N71681: { Inheritance.clinit(AbSqlData); break :jclinit_N71681 Inheritance.Declaring(AbSqlData, "MAXSTRING").MAXSTRING; }))) {
                _ = Inheritance.call(stringBuffer.?, "append", .{ String.plus(String.plus(String.literal("Keywords value is invalid. Must be < "), (jclinit_N71736: { Inheritance.clinit(AbSqlData); break :jclinit_N71736 Inheritance.Declaring(AbSqlData, "MAXSTRING").MAXSTRING; })), String.literal(" and > 0 characters long.<br />")) });
            }
            if (Object.isNull(Inheritance.receiver(self.itemInterface.?, "getCategory").getCategory()) or Inheritance.receiverOf(Inheritance.receiver(self.itemInterface.?, "getCategory").getCategory().?, "length").length() < 1 or Inheritance.arithmetic(.greater, Inheritance.receiverOf(Inheritance.receiver(self.itemInterface.?, "getCategory").getCategory().?, "length").length(), (jclinit_N71870: { Inheritance.clinit(AbSqlData); break :jclinit_N71870 Inheritance.Declaring(AbSqlData, "MAXSTRING").MAXSTRING; }))) {
                _ = Inheritance.call(stringBuffer.?, "append", .{ String.plus(String.plus(String.literal("Category value is invalid. Must be < "), (jclinit_N71925: { Inheritance.clinit(AbSqlData); break :jclinit_N71925 Inheritance.Declaring(AbSqlData, "MAXSTRING").MAXSTRING; })), String.literal(" and > 0 characters long.<br />")) });
            }
            if (Object.isNull(Inheritance.receiver(self.itemInterface.?, "getType").getType()) or Inheritance.receiverOf(Inheritance.receiver(self.itemInterface.?, "getType").getType().?, "length").length() < 1 or Inheritance.arithmetic(.greater, Inheritance.receiverOf(Inheritance.receiver(self.itemInterface.?, "getType").getType().?, "length").length(), (jclinit_N72063: { Inheritance.clinit(AbSqlData); break :jclinit_N72063 Inheritance.Declaring(AbSqlData, "MAXSTRING").MAXSTRING; }))) {
                _ = Inheritance.call(stringBuffer.?, "append", .{ String.plus(String.plus(String.literal("Type value is invalid. Must be < "), (jclinit_N72118: { Inheritance.clinit(AbSqlData); break :jclinit_N72118 Inheritance.Declaring(AbSqlData, "MAXSTRING").MAXSTRING; })), String.literal(" and > 0 characters long.<br />")) });
            }
            if (Object.isNull(Inheritance.receiver(self.itemInterface.?, "getPrice").getPrice()) or !Inheritance.receiverOf(Inheritance.receiver(self.itemInterface.?, "getPrice").getPrice().?, "isValid").isValid()) {
                _ = Inheritance.call(stringBuffer.?, "append", .{ String.plus(String.plus(String.literal("Price value is invalid. Must be < "), self.MAXPRICE), String.literal(" and > 0 in length.<br />")) });
            }
            if (Object.isNull(Inheritance.receiver(self.itemInterface.?, "getCustoms").getCustoms()) or Inheritance.receiverOf(Inheritance.receiver(self.itemInterface.?, "getCustoms").getCustoms().?, "length").length() < 1 or Inheritance.arithmetic(.greater, Inheritance.receiverOf(Inheritance.receiver(self.itemInterface.?, "getCustoms").getCustoms().?, "length").length(), (jclinit_N72383: { Inheritance.clinit(AbSqlData); break :jclinit_N72383 Inheritance.Declaring(AbSqlData, "MAXNUM").MAXNUM; }))) {
                _ = Inheritance.call(stringBuffer.?, "append", .{ String.plus(String.plus(String.literal("Custom items value is invalid. Must be number < "), (jclinit_N72438: { Inheritance.clinit(AbSqlData); break :jclinit_N72438 Inheritance.Declaring(AbSqlData, "MAXNUM").MAXNUM; })), String.literal(" and > 0 digits.<br />")) });
            }
            if (Object.isNull(Inheritance.receiver(self.itemInterface.?, "getDownloads").getDownloads()) or Inheritance.receiverOf(Inheritance.receiver(self.itemInterface.?, "getDownloads").getDownloads().?, "length").length() < 1 or Inheritance.arithmetic(.greater, Inheritance.receiverOf(Inheritance.receiver(self.itemInterface.?, "getDownloads").getDownloads().?, "length").length(), (jclinit_N72576: { Inheritance.clinit(AbSqlData); break :jclinit_N72576 Inheritance.Declaring(AbSqlData, "MAXNUM").MAXNUM; }))) {
                _ = Inheritance.call(stringBuffer.?, "append", .{ String.plus(String.plus(String.literal("Downloadable item value is invalid. Must be number < "), (jclinit_N72631: { Inheritance.clinit(AbSqlData); break :jclinit_N72631 Inheritance.Declaring(AbSqlData, "MAXNUM").MAXNUM; })), String.literal(" and > 0 digits.<br />")) });
            }
            if (Object.isNull(Inheritance.receiver(self.itemInterface.?, "getGroups").getGroups()) or Inheritance.receiverOf(Inheritance.receiver(self.itemInterface.?, "getGroups").getGroups().?, "length").length() < 1 or Inheritance.arithmetic(.greater, Inheritance.receiverOf(Inheritance.receiver(self.itemInterface.?, "getGroups").getGroups().?, "length").length(), (jclinit_N72765: { Inheritance.clinit(AbSqlData); break :jclinit_N72765 Inheritance.Declaring(AbSqlData, "MAXNUM").MAXNUM; }))) {
                _ = Inheritance.call(stringBuffer.?, "append", .{ String.plus(String.plus(String.literal("Group item value is invalid. Must be number < "), (jclinit_N72820: { Inheritance.clinit(AbSqlData); break :jclinit_N72820 Inheritance.Declaring(AbSqlData, "MAXNUM").MAXNUM; })), String.literal(" and > 0 digits.<br />")) });
            }
            if (Object.isNull(Inheritance.receiver(self.itemInterface.?, "getOptions").getOptions()) or Inheritance.receiverOf(Inheritance.receiver(self.itemInterface.?, "getOptions").getOptions().?, "length").length() < 1 or Inheritance.arithmetic(.greater, Inheritance.receiverOf(Inheritance.receiver(self.itemInterface.?, "getOptions").getOptions().?, "length").length(), (jclinit_N72954: { Inheritance.clinit(AbSqlData); break :jclinit_N72954 Inheritance.Declaring(AbSqlData, "MAXNUM").MAXNUM; }))) {
                _ = Inheritance.call(stringBuffer.?, "append", .{ String.plus(String.plus(String.literal("Option item value is invalid. Must be number < "), (jclinit_N73009: { Inheritance.clinit(AbSqlData); break :jclinit_N73009 Inheritance.Declaring(AbSqlData, "MAXNUM").MAXNUM; })), String.literal(" and > 0 digits.<br />")) });
            }
            if (Object.isNull(Inheritance.receiver(self.itemInterface.?, "getPermissions").getPermissions()) or Inheritance.receiverOf(Inheritance.receiver(self.itemInterface.?, "getPermissions").getPermissions().?, "length").length() < 1 or Inheritance.arithmetic(.greater, Inheritance.receiverOf(Inheritance.receiver(self.itemInterface.?, "getPermissions").getPermissions().?, "length").length(), (jclinit_N73143: { Inheritance.clinit(AbSqlData); break :jclinit_N73143 Inheritance.Declaring(AbSqlData, "MAXNUM").MAXNUM; }))) {
                _ = Inheritance.call(stringBuffer.?, "append", .{ String.plus(String.plus(String.literal("Permission item value is invalid. Must be number < "), (jclinit_N73198: { Inheritance.clinit(AbSqlData); break :jclinit_N73198 Inheritance.Declaring(AbSqlData, "MAXNUM").MAXNUM; })), String.literal(" and > 0 digits.<br />")) });
            }
            if (Object.isNull(Inheritance.receiver(self.itemInterface.?, "getSpecials").getSpecials()) or Inheritance.receiverOf(Inheritance.receiver(self.itemInterface.?, "getSpecials").getSpecials().?, "length").length() < 1 or Inheritance.arithmetic(.greater, Inheritance.receiverOf(Inheritance.receiver(self.itemInterface.?, "getSpecials").getSpecials().?, "length").length(), (jclinit_N73332: { Inheritance.clinit(AbSqlData); break :jclinit_N73332 Inheritance.Declaring(AbSqlData, "MAXNUM").MAXNUM; }))) {
                _ = Inheritance.call(stringBuffer.?, "append", .{ String.plus(String.plus(String.literal("Special item value is invalid. Must be number < "), (jclinit_N73387: { Inheritance.clinit(AbSqlData); break :jclinit_N73387 Inheritance.Declaring(AbSqlData, "MAXNUM").MAXNUM; })), String.literal(" and > 0 digits.<br />")) });
            }
            return Inheritance.upcast(?*String, Object.toString(Object.of(stringBuffer)));
        }
        // catch (Exception e):
//             if (Inheritance.call((jclinit_N73457: { Inheritance.clinit(LogConfigTypes); break :jclinit_N73457 Inheritance.Declaring(LogConfigTypes, "LOGGING").LOGGING; }).?, "contains", .{ Inheritance.fieldPointer(LogConfigTypeFactory.getInstance().?, "SQLTAGSERROR").* })) {
//                 _ = Inheritance.call(self.logUtil.?, "put", .{ String.literal("Failed to generate validation error info"), self, String.literal("validationInfo()"), e });
//             }
//             return String.literal("Error Validating Form");
    }
    

    pub fn toValidationInfoDoc(self: *Self) ?*Document {
        _ = &self;
        return null;
    }
    

    pub fn toValidationInfoNode(self: *Self, document: ?*Document) ?*Node {
        _ = document;
        _ = &self;
        return null;
    }
};

