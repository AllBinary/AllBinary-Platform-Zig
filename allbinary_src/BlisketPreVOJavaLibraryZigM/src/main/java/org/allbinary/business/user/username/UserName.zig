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
// package org.allbinary.business.user.username

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const HashMap = @import("java/util/HashMap.zig").HashMap;
const UserData = @import("org/allbinary/business/user/UserData.zig").UserData;
const LogUtil = @import("org/allbinary/logic/communication/log/LogUtil.zig").LogUtil;
const BooleanFactory = @import("org/allbinary/logic/java/bool/BooleanFactory.zig").BooleanFactory;
const StringUtil = @import("org/allbinary/logic/string/StringUtil.zig").StringUtil;
const StringValidationUtil = @import("org/allbinary/logic/string/StringValidationUtil.zig").StringValidationUtil;
const CommonStrings = @import("org/allbinary/string/CommonStrings.zig").CommonStrings;
const LogConfigTypeFactory = @import("org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory.zig").LogConfigTypeFactory;
const LogConfigTypes = @import("org/allbinary/logic/communication/log/config/type/LogConfigTypes.zig").LogConfigTypes;
const Boolean = @import("java/lang/Boolean.zig").Boolean;
const Exception = @import("java/lang/Exception.zig").Exception;

pub const UserName = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.business.user.username.UserName";
    logUtil: ?*LogUtil = null,
    userName: ?*String = null,
    var instance: ?*UserName = null;

    // Static fields with runtime initializers: call staticInit once at startup
    pub fn staticInit() void {
        instance = UserName.create();
    }

    var jclinit_done: bool = false;
    pub fn jclinit() void {
        if (jclinit_done) return;
        jclinit_done = true;
        staticInit();
    }

    fn initFields(this: *Self) void {
        this.logUtil = Inheritance.upcast(?*LogUtil, LogUtil.getInstance());
        
    }
    

    pub fn getInstance() ?*UserName {
        Self.jclinit();
        return Inheritance.upcast(?*UserName, Inheritance.upcast(?*UserName, UserName.instance));
    }
    

    pub fn create() *Self {
        Self.jclinit();
        const this = allocator.create(Self) catch unreachable;
        this.* = .{};
        Inheritance.setDynamic(this);
        this.jinit();
        return this;
    }

    pub fn jinit(this: *Self) void {
        _ = &this;
        this.initFields();
    }
    

    pub fn create1(hashMap: ?*HashMap) *Self {
        Self.jclinit();
        const this = allocator.create(Self) catch unreachable;
        this.* = .{};
        Inheritance.setDynamic(this);
        this.jinit1(hashMap);
        return this;
    }

    pub fn jinit1(this: *Self, hashMap: ?*HashMap) void {
        _ = &this;
        this.initFields();
        this.userName = Inheritance.upcast(@TypeOf(this.userName), Inheritance.cast(?*String, Inheritance.call(hashMap.?, "get", .{ (jclinit_N66135: { Inheritance.clinit(UserData); break :jclinit_N66135 Inheritance.Declaring(UserData, "USERNAME").USERNAME; }) })));
    }
    

    pub fn isValid(self: *Self) ?*Boolean {
        { // try
            return Inheritance.upcast(?*Boolean, Inheritance.call(self, "isValid", .{ self.userName }));
        }
        // catch (Exception e):
//             if (Inheritance.call((jclinit_N66265: { Inheritance.clinit(LogConfigTypes); break :jclinit_N66265 Inheritance.Declaring(LogConfigTypes, "LOGGING").LOGGING; }).?, "contains", .{ Inheritance.fieldPointer(LogConfigTypeFactory.getInstance().?, "SQLTAGSERROR").* })) {
//                 _ = Inheritance.call(self.logUtil.?, "put", .{ String.literal("Failed to validate form"), self, String.literal("isUserNameValid()"), e });
//             }
//             return Inheritance.upcast(?*Boolean, Inheritance.upcast(?*Boolean, (jclinit_N66365: { Inheritance.clinit(Boolean); break :jclinit_N66365 Inheritance.Declaring(Boolean, "FALSE").FALSE; })));
    }
    

    pub fn get(self: *Self) ?*String {
        return Inheritance.upcast(?*String, self.userName);
    }
    

    pub fn isValid1(self: *Self, aUserName: ?*String) ?*Boolean {
        const commonStrings: ?*CommonStrings = Inheritance.upcast(?*CommonStrings, CommonStrings.getInstance());
        { // try
            const booleanFactory: ?*BooleanFactory = Inheritance.upcast(?*BooleanFactory, BooleanFactory.getInstance());
            var valid: ?*Boolean = Inheritance.upcast(?*Boolean, Inheritance.fieldPointer(booleanFactory.?, "TRUE").*);
            if (Inheritance.call((jclinit_N66644: { Inheritance.clinit(LogConfigTypes); break :jclinit_N66644 Inheritance.Declaring(LogConfigTypes, "LOGGING").LOGGING; }).?, "contains", .{ Inheritance.fieldPointer(LogConfigTypeFactory.getInstance().?, "VALIDATION").* })) {
                _ = Inheritance.call(self.logUtil.?, "putF", .{ String.plus(String.literal("UserName: "), aUserName), self, Inheritance.fieldPointer(commonStrings.?, "IS_VALID").* });
            }
            if (!Inheritance.call(StringValidationUtil.getInstance().?, "isValidRequired", .{ aUserName, 5, (jclinit_N66802: { Inheritance.clinit(UserData); break :jclinit_N66802 Inheritance.Declaring(UserData, "MAXLEN").MAXLEN; }) })) {
                if (Inheritance.call((jclinit_N66836: { Inheritance.clinit(LogConfigTypes); break :jclinit_N66836 Inheritance.Declaring(LogConfigTypes, "LOGGING").LOGGING; }).?, "contains", .{ Inheritance.fieldPointer(LogConfigTypeFactory.getInstance().?, "VALIDATION").* })) {
                    _ = Inheritance.call(self.logUtil.?, "putF", .{ String.literal("UserName is invalid"), self, Inheritance.fieldPointer(commonStrings.?, "IS_VALID").* });
                }
                valid = Inheritance.upcast(@TypeOf(valid), Inheritance.fieldPointer(booleanFactory.?, "FALSE").*);
            }
            return Inheritance.upcast(?*Boolean, valid);
        }
        // catch (Exception e):
//             if (Inheritance.call((jclinit_N67007: { Inheritance.clinit(LogConfigTypes); break :jclinit_N67007 Inheritance.Declaring(LogConfigTypes, "LOGGING").LOGGING; }).?, "contains", .{ Inheritance.fieldPointer(LogConfigTypeFactory.getInstance().?, "SQLTAGSERROR").* })) {
//                 _ = Inheritance.call(self.logUtil.?, "put", .{ String.literal("Failed to validate form"), self, Inheritance.fieldPointer(commonStrings.?, "IS_VALID").*, e });
//             }
//             return Inheritance.upcast(?*Boolean, Inheritance.upcast(?*Boolean, (jclinit_N67119: { Inheritance.clinit(Boolean); break :jclinit_N67119 Inheritance.Declaring(Boolean, "FALSE").FALSE; })));
    }
    

    pub fn getValidationInfo(aUserName: ?*String) ?*String {
        Self.jclinit();
        if (!Inheritance.call(StringValidationUtil.getInstance().?, "isValidRequired", .{ aUserName, 5, (jclinit_N67252: { Inheritance.clinit(UserData); break :jclinit_N67252 Inheritance.Declaring(UserData, "MAXLEN").MAXLEN; }) })) {
            return String.literal("Please enter a User Name with more than 5 characters.<br/>");
        }
        return Inheritance.upcast(?*String, Inheritance.upcast(?*String, Inheritance.fieldPointer(StringUtil.getInstance().?, "EMPTY_STRING").*));
    }
};

