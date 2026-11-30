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
const LogUtil = @import("org/allbinary/logic/communication/log/LogUtil.zig").LogUtil;
const AbSqlData = @import("org/allbinary/logic/communication/sql/AbSqlData.zig").AbSqlData;
const Validation = @import("org/allbinary/logic/control/validate/Validation.zig").Validation;
const StringMaker = @import("org/allbinary/logic/string/StringMaker.zig").StringMaker;
const StringValidationUtil = @import("org/allbinary/logic/string/StringValidationUtil.zig").StringValidationUtil;
const Document = @import("org/w3c/dom/Document.zig").Document;
const Node = @import("org/w3c/dom/Node.zig").Node;
const LogConfigTypeFactory = @import("org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory.zig").LogConfigTypeFactory;
const LogConfigTypes = @import("org/allbinary/logic/communication/log/config/type/LogConfigTypes.zig").LogConfigTypes;
const DownloadableItem = @import("org/allbinary/business/user/commerce/inventory/item/download/DownloadableItem.zig").DownloadableItem;
const Boolean = @import("java/lang/Boolean.zig").Boolean;
const Exception = @import("java/lang/Exception.zig").Exception;

pub const DownloadableItemValidation = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.business.user.commerce.inventory.item.download.DownloadableItemValidation";
    base: Validation = undefined,
    logUtil: ?*LogUtil = null,
    downloadableItem: ?*DownloadableItem = null,

    fn initFields(this: *Self) void {
        this.logUtil = Inheritance.upcast(?*LogUtil, LogUtil.getInstance());
        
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
        Inheritance.construct(&this.base, "create", .{});
        this.initFields();
        this.downloadableItem = downloadableItem;
        Inheritance.bindOverrides(this);
    }
    

    pub fn isValid(self: *Self) ?*Boolean {
        { // try
            if (Object.isNull(self.downloadableItem.?.getId()) or Inheritance.receiverOf(self.downloadableItem.?.getId().?, "length").length() < 1 or Inheritance.arithmetic(.greater, Inheritance.receiverOf(self.downloadableItem.?.getId().?, "length").length(), (jclinit_N66191: { Inheritance.clinit(AbSqlData); break :jclinit_N66191 Inheritance.Declaring(AbSqlData, "MAXNUM").MAXNUM; }))) {
                return Inheritance.upcast(?*Boolean, Inheritance.upcast(?*Boolean, (jclinit_N66217: { Inheritance.clinit(Boolean); break :jclinit_N66217 Inheritance.Declaring(Boolean, "FALSE").FALSE; })));
            }
            if (!Object.isNull(self.downloadableItem.?.getId()) and !Inheritance.call(StringValidationUtil.getInstance().?, "isNumber", .{ self.downloadableItem.?.getId() })) {
                return Inheritance.upcast(?*Boolean, Inheritance.upcast(?*Boolean, (jclinit_N66331: { Inheritance.clinit(Boolean); break :jclinit_N66331 Inheritance.Declaring(Boolean, "FALSE").FALSE; })));
            }
            if (Object.isNull(self.downloadableItem.?.getSystem()) or Inheritance.receiverOf(self.downloadableItem.?.getSystem().?, "length").length() < 1 or Inheritance.arithmetic(.greater, Inheritance.receiverOf(self.downloadableItem.?.getSystem().?, "length").length(), (jclinit_N66457: { Inheritance.clinit(AbSqlData); break :jclinit_N66457 Inheritance.Declaring(AbSqlData, "MAXSTRING").MAXSTRING; }))) {
                return Inheritance.upcast(?*Boolean, Inheritance.upcast(?*Boolean, (jclinit_N66483: { Inheritance.clinit(Boolean); break :jclinit_N66483 Inheritance.Declaring(Boolean, "FALSE").FALSE; })));
            }
            if (Object.isNull(self.downloadableItem.?.getPlatform()) or Inheritance.receiverOf(self.downloadableItem.?.getPlatform().?, "length").length() < 1 or Inheritance.arithmetic(.greater, Inheritance.receiverOf(self.downloadableItem.?.getPlatform().?, "length").length(), (jclinit_N66609: { Inheritance.clinit(AbSqlData); break :jclinit_N66609 Inheritance.Declaring(AbSqlData, "MAXSTRING").MAXSTRING; }))) {
                return Inheritance.upcast(?*Boolean, Inheritance.upcast(?*Boolean, (jclinit_N66635: { Inheritance.clinit(Boolean); break :jclinit_N66635 Inheritance.Declaring(Boolean, "FALSE").FALSE; })));
            }
            if (Object.isNull(self.downloadableItem.?.getSpecialName()) or Inheritance.receiverOf(self.downloadableItem.?.getSpecialName().?, "length").length() < 0 or Inheritance.arithmetic(.greater, Inheritance.receiverOf(self.downloadableItem.?.getSpecialName().?, "length").length(), (jclinit_N66761: { Inheritance.clinit(AbSqlData); break :jclinit_N66761 Inheritance.Declaring(AbSqlData, "MAXSTRING").MAXSTRING; }))) {
                return Inheritance.upcast(?*Boolean, Inheritance.upcast(?*Boolean, (jclinit_N66787: { Inheritance.clinit(Boolean); break :jclinit_N66787 Inheritance.Declaring(Boolean, "FALSE").FALSE; })));
            }
            if (Object.isNull(self.downloadableItem.?.getVersion()) or Inheritance.receiverOf(self.downloadableItem.?.getVersion().?, "length").length() < 1 or Inheritance.arithmetic(.greater, Inheritance.receiverOf(self.downloadableItem.?.getVersion().?, "length").length(), (jclinit_N66913: { Inheritance.clinit(AbSqlData); break :jclinit_N66913 Inheritance.Declaring(AbSqlData, "MAXSTRING").MAXSTRING; }))) {
                return Inheritance.upcast(?*Boolean, Inheritance.upcast(?*Boolean, (jclinit_N66939: { Inheritance.clinit(Boolean); break :jclinit_N66939 Inheritance.Declaring(Boolean, "FALSE").FALSE; })));
            }
            if (Object.isNull(self.downloadableItem.?.getChanges()) or Inheritance.receiverOf(self.downloadableItem.?.getChanges().?, "length").length() < 1 or Inheritance.arithmetic(.greater, Inheritance.receiverOf(self.downloadableItem.?.getChanges().?, "length").length(), (jclinit_N67065: { Inheritance.clinit(AbSqlData); break :jclinit_N67065 Inheritance.Declaring(AbSqlData, "MAXBLOB").MAXBLOB; }))) {
                return Inheritance.upcast(?*Boolean, Inheritance.upcast(?*Boolean, (jclinit_N67091: { Inheritance.clinit(Boolean); break :jclinit_N67091 Inheritance.Declaring(Boolean, "FALSE").FALSE; })));
            }
            if (Object.isNull(self.downloadableItem.?.getSize())) {
                return Inheritance.upcast(?*Boolean, Inheritance.upcast(?*Boolean, (jclinit_N67308: { Inheritance.clinit(Boolean); break :jclinit_N67308 Inheritance.Declaring(Boolean, "FALSE").FALSE; })));
            } else {
                const size: ?*String = Inheritance.upcast(?*String, Object.toString(Object.of(self.downloadableItem.?.getSize())));
                if (size.?.length() < 1 or Inheritance.arithmetic(.greater, size.?.length(), (jclinit_N67252: { Inheritance.clinit(AbSqlData); break :jclinit_N67252 Inheritance.Declaring(AbSqlData, "MAXNUM").MAXNUM; }))) {
                    return Inheritance.upcast(?*Boolean, Inheritance.upcast(?*Boolean, (jclinit_N67278: { Inheritance.clinit(Boolean); break :jclinit_N67278 Inheritance.Declaring(Boolean, "FALSE").FALSE; })));
                }
            }
            if (Object.isNull(self.downloadableItem.?.getValidTime())) {
                return Inheritance.upcast(?*Boolean, Inheritance.upcast(?*Boolean, (jclinit_N67529: { Inheritance.clinit(Boolean); break :jclinit_N67529 Inheritance.Declaring(Boolean, "FALSE").FALSE; })));
            } else {
                const size: ?*String = Inheritance.upcast(?*String, Object.toString(Object.of(self.downloadableItem.?.getValidTime())));
                if (size.?.length() < 1 or Inheritance.arithmetic(.greater, size.?.length(), (jclinit_N67473: { Inheritance.clinit(AbSqlData); break :jclinit_N67473 Inheritance.Declaring(AbSqlData, "MAXNUM").MAXNUM; }))) {
                    return Inheritance.upcast(?*Boolean, Inheritance.upcast(?*Boolean, (jclinit_N67499: { Inheritance.clinit(Boolean); break :jclinit_N67499 Inheritance.Declaring(Boolean, "FALSE").FALSE; })));
                }
            }
            if (Object.isNull(self.downloadableItem.?.getRetries())) {
                return Inheritance.upcast(?*Boolean, Inheritance.upcast(?*Boolean, (jclinit_N67746: { Inheritance.clinit(Boolean); break :jclinit_N67746 Inheritance.Declaring(Boolean, "FALSE").FALSE; })));
            } else {
                const size: ?*String = Inheritance.upcast(?*String, Object.toString(Object.of(self.downloadableItem.?.getRetries())));
                if (size.?.length() < 1 or Inheritance.arithmetic(.greater, size.?.length(), (jclinit_N67690: { Inheritance.clinit(AbSqlData); break :jclinit_N67690 Inheritance.Declaring(AbSqlData, "MAXNUM").MAXNUM; }))) {
                    return Inheritance.upcast(?*Boolean, Inheritance.upcast(?*Boolean, (jclinit_N67716: { Inheritance.clinit(Boolean); break :jclinit_N67716 Inheritance.Declaring(Boolean, "FALSE").FALSE; })));
                }
            }
            return Inheritance.upcast(?*Boolean, Inheritance.upcast(?*Boolean, (jclinit_N67769: { Inheritance.clinit(Boolean); break :jclinit_N67769 Inheritance.Declaring(Boolean, "TRUE").TRUE; })));
        }
        // catch (Exception e):
//             if (Inheritance.call((jclinit_N67808: { Inheritance.clinit(LogConfigTypes); break :jclinit_N67808 Inheritance.Declaring(LogConfigTypes, "LOGGING").LOGGING; }).?, "contains", .{ Inheritance.fieldPointer(LogConfigTypeFactory.getInstance().?, "SQLTAGSERROR").* })) {
//                 _ = Inheritance.call(self.logUtil.?, "put", .{ String.literal("Failed to validate form"), self, Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "IS_VALID").*, e });
//             }
//             return Inheritance.upcast(?*Boolean, Inheritance.upcast(?*Boolean, (jclinit_N67923: { Inheritance.clinit(Boolean); break :jclinit_N67923 Inheritance.Declaring(Boolean, "FALSE").FALSE; })));
    }
    

    pub fn validationInfo(self: *Self) ?*String {
        { // try
            const stringBuffer: ?*StringMaker = StringMaker.create();
            if (Object.isNull(self.downloadableItem.?.getId()) or Inheritance.receiverOf(self.downloadableItem.?.getId().?, "length").length() < 1 or Inheritance.arithmetic(.greater, Inheritance.receiverOf(self.downloadableItem.?.getId().?, "length").length(), (jclinit_N68145: { Inheritance.clinit(AbSqlData); break :jclinit_N68145 Inheritance.Declaring(AbSqlData, "MAXNUM").MAXNUM; }))) {
                _ = Inheritance.call(stringBuffer.?, "append", .{ String.literal("Id is invalid. Must be number < ") });
                _ = Inheritance.call(stringBuffer.?, "appendint", .{ Inheritance.number(i32, (jclinit_N68215: { Inheritance.clinit(AbSqlData); break :jclinit_N68215 Inheritance.Declaring(AbSqlData, "MAXNUM").MAXNUM; })) });
                _ = Inheritance.call(stringBuffer.?, "append", .{ String.literal(" and > 0 digits.<br/>") });
            }
            if (!Object.isNull(self.downloadableItem.?.getId()) and !Inheritance.call(StringValidationUtil.getInstance().?, "isNumber", .{ self.downloadableItem.?.getId() })) {
                _ = Inheritance.call(stringBuffer.?, "append", .{ String.literal("Id is invalid. Must be > 0.<br/>") });
            }
            if (Object.isNull(self.downloadableItem.?.getSystem()) or Inheritance.receiverOf(self.downloadableItem.?.getSystem().?, "length").length() < 1 or Inheritance.arithmetic(.greater, Inheritance.receiverOf(self.downloadableItem.?.getSystem().?, "length").length(), (jclinit_N68491: { Inheritance.clinit(AbSqlData); break :jclinit_N68491 Inheritance.Declaring(AbSqlData, "MAXSTRING").MAXSTRING; }))) {
                _ = Inheritance.call(stringBuffer.?, "append", .{ String.literal("System value is invalid. Must be < ") });
                _ = Inheritance.call(stringBuffer.?, "appendint", .{ Inheritance.number(i32, (jclinit_N68561: { Inheritance.clinit(AbSqlData); break :jclinit_N68561 Inheritance.Declaring(AbSqlData, "MAXSTRING").MAXSTRING; })) });
                _ = Inheritance.call(stringBuffer.?, "append", .{ String.literal(" and > 0 characters long.<br/>") });
            }
            if (Object.isNull(self.downloadableItem.?.getPlatform()) or Inheritance.receiverOf(self.downloadableItem.?.getPlatform().?, "length").length() < 1 or Inheritance.arithmetic(.greater, Inheritance.receiverOf(self.downloadableItem.?.getPlatform().?, "length").length(), (jclinit_N68716: { Inheritance.clinit(AbSqlData); break :jclinit_N68716 Inheritance.Declaring(AbSqlData, "MAXSTRING").MAXSTRING; }))) {
                _ = Inheritance.call(stringBuffer.?, "append", .{ String.literal("Platform value is invalid. Must be < ") });
                _ = Inheritance.call(stringBuffer.?, "appendint", .{ Inheritance.number(i32, (jclinit_N68786: { Inheritance.clinit(AbSqlData); break :jclinit_N68786 Inheritance.Declaring(AbSqlData, "MAXSTRING").MAXSTRING; })) });
                _ = Inheritance.call(stringBuffer.?, "append", .{ String.literal(" and > 0 characters long.<br/>") });
            }
            if (Object.isNull(self.downloadableItem.?.getSpecialName()) or Inheritance.receiverOf(self.downloadableItem.?.getSpecialName().?, "length").length() < 0 or Inheritance.arithmetic(.greater, Inheritance.receiverOf(self.downloadableItem.?.getSpecialName().?, "length").length(), (jclinit_N68941: { Inheritance.clinit(AbSqlData); break :jclinit_N68941 Inheritance.Declaring(AbSqlData, "MAXSTRING").MAXSTRING; }))) {
                _ = Inheritance.call(stringBuffer.?, "append", .{ String.literal("Special Name value is invalid. Must be < ") });
                _ = Inheritance.call(stringBuffer.?, "appendint", .{ Inheritance.number(i32, (jclinit_N69011: { Inheritance.clinit(AbSqlData); break :jclinit_N69011 Inheritance.Declaring(AbSqlData, "MAXSTRING").MAXSTRING; })) });
                _ = Inheritance.call(stringBuffer.?, "append", .{ String.literal(" and > 0 characters long.<br/>") });
            }
            if (Object.isNull(self.downloadableItem.?.getVersion()) or Inheritance.receiverOf(self.downloadableItem.?.getVersion().?, "length").length() < 1 or Inheritance.arithmetic(.greater, Inheritance.receiverOf(self.downloadableItem.?.getVersion().?, "length").length(), (jclinit_N69166: { Inheritance.clinit(AbSqlData); break :jclinit_N69166 Inheritance.Declaring(AbSqlData, "MAXSTRING").MAXSTRING; }))) {
                _ = Inheritance.call(stringBuffer.?, "append", .{ String.literal("Version value is invalid. Must be < ") });
                _ = Inheritance.call(stringBuffer.?, "appendint", .{ Inheritance.number(i32, (jclinit_N69236: { Inheritance.clinit(AbSqlData); break :jclinit_N69236 Inheritance.Declaring(AbSqlData, "MAXSTRING").MAXSTRING; })) });
                _ = Inheritance.call(stringBuffer.?, "append", .{ String.literal(" and > 0 characters long.<br/>") });
            }
            if (Object.isNull(self.downloadableItem.?.getChanges()) or Inheritance.receiverOf(self.downloadableItem.?.getChanges().?, "length").length() < 0 or Inheritance.arithmetic(.greater, Inheritance.receiverOf(self.downloadableItem.?.getChanges().?, "length").length(), (jclinit_N69391: { Inheritance.clinit(AbSqlData); break :jclinit_N69391 Inheritance.Declaring(AbSqlData, "MAXBLOB").MAXBLOB; }))) {
                _ = Inheritance.call(stringBuffer.?, "append", .{ String.literal("Changes value is invalid. Must be < ") });
                _ = Inheritance.call(stringBuffer.?, "appendint", .{ Inheritance.number(i32, (jclinit_N69461: { Inheritance.clinit(AbSqlData); break :jclinit_N69461 Inheritance.Declaring(AbSqlData, "MAXBLOB").MAXBLOB; })) });
                _ = Inheritance.call(stringBuffer.?, "append", .{ String.literal(" and >= 0 characters long.<br/>") });
            }
            if (Object.isNull(self.downloadableItem.?.getSize())) {
                _ = Inheritance.call(stringBuffer.?, "append", .{ String.literal("File Size is null") });
            } else {
                const size: ?*String = Inheritance.upcast(?*String, Object.toString(Object.of(self.downloadableItem.?.getSize())));
                if (size.?.length() < 1 or Inheritance.arithmetic(.greater, size.?.length(), (jclinit_N69651: { Inheritance.clinit(AbSqlData); break :jclinit_N69651 Inheritance.Declaring(AbSqlData, "MAXNUM").MAXNUM; }))) {
                    _ = Inheritance.call(stringBuffer.?, "append", .{ String.literal("File Size is invalid. Must be number < ") });
                    _ = Inheritance.call(stringBuffer.?, "appendint", .{ Inheritance.number(i32, (jclinit_N69721: { Inheritance.clinit(AbSqlData); break :jclinit_N69721 Inheritance.Declaring(AbSqlData, "MAXNUM").MAXNUM; })) });
                    _ = Inheritance.call(stringBuffer.?, "append", .{ String.literal(" and > 0 digits.<br/>") });
                }
            }
            if (Object.isNull(self.downloadableItem.?.getValidTime())) {
                _ = Inheritance.call(stringBuffer.?, "append", .{ String.literal("Valid Time is null") });
            } else {
                const size: ?*String = Inheritance.upcast(?*String, Object.toString(Object.of(self.downloadableItem.?.getValidTime())));
                if (size.?.length() < 1 or Inheritance.arithmetic(.greater, size.?.length(), (jclinit_N69952: { Inheritance.clinit(AbSqlData); break :jclinit_N69952 Inheritance.Declaring(AbSqlData, "MAXNUM").MAXNUM; }))) {
                    _ = Inheritance.call(stringBuffer.?, "append", .{ String.literal("Valid Time is invalid. Must be number < ") });
                    _ = Inheritance.call(stringBuffer.?, "appendint", .{ Inheritance.number(i32, (jclinit_N70022: { Inheritance.clinit(AbSqlData); break :jclinit_N70022 Inheritance.Declaring(AbSqlData, "MAXNUM").MAXNUM; })) });
                    _ = Inheritance.call(stringBuffer.?, "append", .{ String.literal(" and > 0 digits.<br/>") });
                }
            }
            if (Object.isNull(self.downloadableItem.?.getRetries())) {
                _ = Inheritance.call(stringBuffer.?, "append", .{ String.literal("Retries is null") });
            } else {
                const size: ?*String = Inheritance.upcast(?*String, Object.toString(Object.of(self.downloadableItem.?.getRetries())));
                if (size.?.length() < 1 or Inheritance.arithmetic(.greater, size.?.length(), (jclinit_N70249: { Inheritance.clinit(AbSqlData); break :jclinit_N70249 Inheritance.Declaring(AbSqlData, "MAXNUM").MAXNUM; }))) {
                    _ = Inheritance.call(stringBuffer.?, "append", .{ String.literal("Retries is invalid. Must be number < ") });
                    _ = Inheritance.call(stringBuffer.?, "appendint", .{ Inheritance.number(i32, (jclinit_N70319: { Inheritance.clinit(AbSqlData); break :jclinit_N70319 Inheritance.Declaring(AbSqlData, "MAXNUM").MAXNUM; })) });
                    _ = Inheritance.call(stringBuffer.?, "append", .{ String.literal(" and > 0 digits.<br/>") });
                }
            }
            return Inheritance.upcast(?*String, Object.toString(Object.of(stringBuffer)));
        }
        // catch (Exception e):
//             if (Inheritance.call((jclinit_N70447: { Inheritance.clinit(LogConfigTypes); break :jclinit_N70447 Inheritance.Declaring(LogConfigTypes, "LOGGING").LOGGING; }).?, "contains", .{ Inheritance.fieldPointer(LogConfigTypeFactory.getInstance().?, "SQLTAGSERROR").* })) {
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

