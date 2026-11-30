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
// package org.allbinary.logic.string

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const HashMap = @import("java/util/HashMap.zig").HashMap;
const StdUtil = @import("org/allbinary/logic/StdUtil.zig").StdUtil;
const AbPathData = @import("org/allbinary/logic/io/path/AbPathData.zig").AbPathData;
const MathData = @import("org/allbinary/logic/math/MathData.zig").MathData;
const CommonPhoneStrings = @import("org/allbinary/string/CommonPhoneStrings.zig").CommonPhoneStrings;
const CommonSeps = @import("org/allbinary/string/CommonSeps.zig").CommonSeps;
const StringUtil = @import("org/allbinary/logic/string/StringUtil.zig").StringUtil;

pub const SpecialCharacterUtil = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.logic.string.SpecialCharacterUtil";

    pub fn create() *Self {
        const this = allocator.create(Self) catch unreachable;
        this.* = .{};
        Inheritance.setDynamic(this);
        this.jinit();
        return this;
    }

    pub fn jinit(this: *Self) void {
        _ = &this;
    }
    

    pub fn getHashMap() ?*HashMap {
        const commonSeps: ?*CommonSeps = Inheritance.upcast(?*CommonSeps, CommonSeps.getInstance());
        const commonPhoneStrings: ?*CommonPhoneStrings = Inheritance.upcast(?*CommonPhoneStrings, CommonPhoneStrings.getInstance());
        const stringUtil: ?*StringUtil = Inheritance.upcast(?*StringUtil, StringUtil.getInstance());
        const hashMap: ?*HashMap = Inheritance.upcast(?*HashMap, Inheritance.receiverOf(StdUtil.getInstance().?, "createHashMap").createHashMap());
        _ = Inheritance.call(hashMap.?, "put", .{ String.literal("!"), Inheritance.fieldPointer(stringUtil.?, "EMPTY_STRING").* });
        _ = Inheritance.call(hashMap.?, "put", .{ String.literal("@"), Inheritance.fieldPointer(stringUtil.?, "EMPTY_STRING").* });
        _ = Inheritance.call(hashMap.?, "put", .{ Inheritance.fieldPointer(commonPhoneStrings.?, "POUND").*, Inheritance.fieldPointer(stringUtil.?, "EMPTY_STRING").* });
        _ = Inheritance.call(hashMap.?, "put", .{ String.literal("$"), Inheritance.fieldPointer(stringUtil.?, "EMPTY_STRING").* });
        _ = Inheritance.call(hashMap.?, "put", .{ String.literal("%"), Inheritance.fieldPointer(stringUtil.?, "EMPTY_STRING").* });
        _ = Inheritance.call(hashMap.?, "put", .{ String.literal("^"), Inheritance.fieldPointer(stringUtil.?, "EMPTY_STRING").* });
        _ = Inheritance.call(hashMap.?, "put", .{ Inheritance.fieldPointer(commonSeps.?, "AMPERSAND").*, Inheritance.fieldPointer(stringUtil.?, "EMPTY_STRING").* });
        _ = Inheritance.call(hashMap.?, "put", .{ Inheritance.fieldPointer(commonPhoneStrings.?, "STAR").*, Inheritance.fieldPointer(stringUtil.?, "EMPTY_STRING").* });
        _ = Inheritance.call(hashMap.?, "put", .{ Inheritance.fieldPointer(commonSeps.?, "PARENTHESIS_OPEN").*, Inheritance.fieldPointer(stringUtil.?, "EMPTY_STRING").* });
        _ = Inheritance.call(hashMap.?, "put", .{ Inheritance.fieldPointer(commonSeps.?, "PARENTHESIS_CLOSE").*, Inheritance.fieldPointer(stringUtil.?, "EMPTY_STRING").* });
        _ = Inheritance.call(hashMap.?, "put", .{ Inheritance.fieldPointer(commonSeps.?, "DASH").*, Inheritance.fieldPointer(stringUtil.?, "EMPTY_STRING").* });
        _ = Inheritance.call(hashMap.?, "put", .{ Inheritance.fieldPointer(commonSeps.?, "UNDERSCORE").*, Inheritance.fieldPointer(stringUtil.?, "EMPTY_STRING").* });
        _ = Inheritance.call(hashMap.?, "put", .{ Inheritance.fieldPointer(MathData.getInstance().?, "PLUS").*, Inheritance.fieldPointer(stringUtil.?, "EMPTY_STRING").* });
        _ = Inheritance.call(hashMap.?, "put", .{ Inheritance.fieldPointer(commonSeps.?, "EQUALS").*, Inheritance.fieldPointer(stringUtil.?, "EMPTY_STRING").* });
        _ = Inheritance.call(hashMap.?, "put", .{ String.literal("\\"), Inheritance.fieldPointer(stringUtil.?, "EMPTY_STRING").* });
        _ = Inheritance.call(hashMap.?, "put", .{ String.literal("|"), Inheritance.fieldPointer(stringUtil.?, "EMPTY_STRING").* });
        _ = Inheritance.call(hashMap.?, "put", .{ Inheritance.fieldPointer(AbPathData.getInstance().?, "EXTENSION_SEP").*, Inheritance.fieldPointer(stringUtil.?, "EMPTY_STRING").* });
        _ = Inheritance.call(hashMap.?, "put", .{ String.literal(","), Inheritance.fieldPointer(stringUtil.?, "EMPTY_STRING").* });
        _ = Inheritance.call(hashMap.?, "put", .{ String.literal("<"), Inheritance.fieldPointer(stringUtil.?, "EMPTY_STRING").* });
        _ = Inheritance.call(hashMap.?, "put", .{ String.literal(">"), Inheritance.fieldPointer(stringUtil.?, "EMPTY_STRING").* });
        _ = Inheritance.call(hashMap.?, "put", .{ String.literal("?"), Inheritance.fieldPointer(stringUtil.?, "EMPTY_STRING").* });
        _ = Inheritance.call(hashMap.?, "put", .{ Inheritance.fieldPointer(AbPathData.getInstance().?, "SEPARATOR").*, Inheritance.fieldPointer(stringUtil.?, "EMPTY_STRING").* });
        _ = Inheritance.call(hashMap.?, "put", .{ String.literal("~"), Inheritance.fieldPointer(stringUtil.?, "EMPTY_STRING").* });
        _ = Inheritance.call(hashMap.?, "put", .{ String.literal("`"), Inheritance.fieldPointer(stringUtil.?, "EMPTY_STRING").* });
        return Inheritance.upcast(?*HashMap, hashMap);
    }
};

