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
// package org.allbinary.business.user.quoterequest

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
const EntryData = @import("org/allbinary/business/entry/EntryData.zig").EntryData;
const QuoteRequestData = @import("org/allbinary/business/quoterequest/QuoteRequestData.zig").QuoteRequestData;
const UserData = @import("org/allbinary/business/user/UserData.zig").UserData;
const QuoteRequestIdGenerator = @import("org/allbinary/data/generator/QuoteRequestIdGenerator.zig").QuoteRequestIdGenerator;
const StdUtil = @import("org/allbinary/logic/StdUtil.zig").StdUtil;
const LogUtil = @import("org/allbinary/logic/communication/log/LogUtil.zig").LogUtil;
const AbSqlData = @import("org/allbinary/logic/communication/sql/AbSqlData.zig").AbSqlData;
const StringMaker = @import("org/allbinary/logic/string/StringMaker.zig").StringMaker;
const StringUtil = @import("org/allbinary/logic/string/StringUtil.zig").StringUtil;
const CommonStrings = @import("org/allbinary/string/CommonStrings.zig").CommonStrings;
const LogConfigTypeFactory = @import("org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory.zig").LogConfigTypeFactory;
const LogConfigTypes = @import("org/allbinary/logic/communication/log/config/type/LogConfigTypes.zig").LogConfigTypes;
const Long = @import("java/lang/Long.zig").Long;
const Boolean = @import("java/lang/Boolean.zig").Boolean;
const Exception = @import("java/lang/Exception.zig").Exception;

pub const QuoteRequest = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.business.user.quoterequest.QuoteRequest";
    logUtil: ?*LogUtil = null,
    commonStrings: ?*CommonStrings = null,
    id: ?*String = null,
    userName: ?*String = null,
    projectInfo: ?*String = null,
    userComments: ?*String = null,
    budget: ?*String = null,
    timeFrame: ?*String = null,
    comments: ?*String = null,

    fn initFields(this: *Self) void {
        this.logUtil = Inheritance.upcast(?*LogUtil, LogUtil.getInstance());
        this.commonStrings = Inheritance.upcast(?*CommonStrings, CommonStrings.getInstance());
        
        this.userName = null;
        this.projectInfo = null;
        this.userComments = null;
        this.budget = null;
        this.timeFrame = null;
        this.comments = null;
    }
    

    pub fn create2(userName: ?*String, request: ?*HttpServletRequest) *Self {
        const this = allocator.create(Self) catch unreachable;
        this.* = .{};
        Inheritance.setDynamic(this);
        this.jinit2(userName, request);
        return this;
    }

    pub fn jinit2(this: *Self, userName: ?*String, request: ?*HttpServletRequest) void {
        _ = &this;
        this.initFields();
        const quoteRequestData: ?*QuoteRequestData = Inheritance.upcast(?*QuoteRequestData, QuoteRequestData.getInstance());
        this.id = Inheritance.upcast(@TypeOf(this.id), Inheritance.receiver(QuoteRequestIdGenerator.create(), "getNext").getNext());
        _ = Inheritance.call(this, "setUserName", .{ userName });
        _ = Inheritance.call(this, "setProjectInfo", .{ Inheritance.cast(?*String, Inheritance.call(request.?, "getParameter", .{ Inheritance.fieldPointer(quoteRequestData.?, "PROJECT_INFO").* })) });
        _ = Inheritance.call(this, "setUserComments", .{ Inheritance.cast(?*String, Inheritance.call(request.?, "getParameter", .{ Inheritance.fieldPointer(quoteRequestData.?, "CUSTOMER_COMMENTS").* })) });
        _ = Inheritance.call(this, "setBudget", .{ Inheritance.cast(?*String, Inheritance.call(request.?, "getParameter", .{ Inheritance.fieldPointer(quoteRequestData.?, "BUDGET").* })) });
        _ = Inheritance.call(this, "setTimeFrame", .{ Inheritance.cast(?*String, Inheritance.call(request.?, "getParameter", .{ Inheritance.fieldPointer(quoteRequestData.?, "TIMEFRAME").* })) });
        _ = Inheritance.call(this, "setComments", .{ Inheritance.cast(?*String, Inheritance.call(request.?, "getParameter", .{ Inheritance.fieldPointer(quoteRequestData.?, "COMMENTS").* })) });
        if (Inheritance.call((jclinit_N66859: { Inheritance.clinit(LogConfigTypes); break :jclinit_N66859 Inheritance.Declaring(LogConfigTypes, "LOGGING").LOGGING; }).?, "contains", .{ Inheritance.fieldPointer(LogConfigTypeFactory.getInstance().?, "TAGHELPER").* })) {
            _ = Inheritance.call(this.logUtil.?, "putF", .{ String.plus(String.literal("Created with: "), this.toHashMap()), this, Inheritance.fieldPointer(this.commonStrings.?, "CONSTRUCTOR").* });
        }
    }
    

    pub fn create1(hashMap: ?*HashMap) *Self {
        const this = allocator.create(Self) catch unreachable;
        this.* = .{};
        Inheritance.setDynamic(this);
        this.jinit1(hashMap);
        return this;
    }

    pub fn jinit1(this: *Self, hashMap: ?*HashMap) void {
        _ = &this;
        this.initFields();
        const quoteRequestData: ?*QuoteRequestData = Inheritance.upcast(?*QuoteRequestData, QuoteRequestData.getInstance());
        this.id = Inheritance.upcast(@TypeOf(this.id), Inheritance.cast(?*String, Inheritance.call(hashMap.?, "get", .{ Inheritance.fieldPointer(quoteRequestData.?, "ID").* })));
        _ = Inheritance.call(this, "setUserName", .{ Inheritance.cast(?*String, Inheritance.call(hashMap.?, "get", .{ (jclinit_N67194: { Inheritance.clinit(UserData); break :jclinit_N67194 Inheritance.Declaring(UserData, "USERNAME").USERNAME; }) })) });
        _ = Inheritance.call(this, "setProjectInfo", .{ Inheritance.cast(?*String, Inheritance.call(hashMap.?, "get", .{ Inheritance.fieldPointer(quoteRequestData.?, "PROJECT_INFO").* })) });
        _ = Inheritance.call(this, "setUserComments", .{ Inheritance.cast(?*String, Inheritance.call(hashMap.?, "get", .{ Inheritance.fieldPointer(quoteRequestData.?, "CUSTOMER_COMMENTS").* })) });
        _ = Inheritance.call(this, "setBudget", .{ Inheritance.cast(?*String, Inheritance.call(hashMap.?, "get", .{ Inheritance.fieldPointer(quoteRequestData.?, "BUDGET").* })) });
        _ = Inheritance.call(this, "setTimeFrame", .{ Inheritance.cast(?*String, Inheritance.call(hashMap.?, "get", .{ Inheritance.fieldPointer(quoteRequestData.?, "TIMEFRAME").* })) });
        _ = Inheritance.call(this, "setComments", .{ Inheritance.cast(?*String, Inheritance.call(hashMap.?, "get", .{ Inheritance.fieldPointer(quoteRequestData.?, "COMMENTS").* })) });
        if (Inheritance.call((jclinit_N67559: { Inheritance.clinit(LogConfigTypes); break :jclinit_N67559 Inheritance.Declaring(LogConfigTypes, "LOGGING").LOGGING; }).?, "contains", .{ Inheritance.fieldPointer(LogConfigTypeFactory.getInstance().?, "TAGHELPER").* })) {
            _ = Inheritance.call(this.logUtil.?, "putF", .{ String.plus(String.literal("Created with: "), this.toHashMap()), this, Inheritance.fieldPointer(this.commonStrings.?, "CONSTRUCTOR").* });
        }
    }
    

    pub fn isValid(self: *Self) ?*Boolean {
        { // try
            var valid: ?*Boolean = Inheritance.upcast(?*Boolean, (jclinit_N67751: { Inheritance.clinit(Boolean); break :jclinit_N67751 Inheritance.Declaring(Boolean, "TRUE").TRUE; }));
            if (Object.isNull(self.userName) or self.userName.?.length() < 4 or self.userName.?.length() > 250) {
                valid = Inheritance.upcast(@TypeOf(valid), (jclinit_N67891: { Inheritance.clinit(Boolean); break :jclinit_N67891 Inheritance.Declaring(Boolean, "FALSE").FALSE; }));
            }
            if (Object.isNull(self.projectInfo) or self.projectInfo.?.length() < 0 or Inheritance.arithmetic(.greater, self.projectInfo.?.length(), (jclinit_N67994: { Inheritance.clinit(AbSqlData); break :jclinit_N67994 Inheritance.Declaring(AbSqlData, "MAXBLOB").MAXBLOB; }))) {
                valid = Inheritance.upcast(@TypeOf(valid), (jclinit_N68032: { Inheritance.clinit(Boolean); break :jclinit_N68032 Inheritance.Declaring(Boolean, "FALSE").FALSE; }));
            }
            if (Object.isNull(self.userComments) or self.userComments.?.length() < 0 or Inheritance.arithmetic(.greater, self.userComments.?.length(), (jclinit_N68135: { Inheritance.clinit(AbSqlData); break :jclinit_N68135 Inheritance.Declaring(AbSqlData, "MAXBLOB").MAXBLOB; }))) {
                valid = Inheritance.upcast(@TypeOf(valid), (jclinit_N68173: { Inheritance.clinit(Boolean); break :jclinit_N68173 Inheritance.Declaring(Boolean, "FALSE").FALSE; }));
            }
            if (Object.isNull(self.budget) or self.budget.?.length() < 0 or Inheritance.arithmetic(.greater, self.budget.?.length(), (jclinit_N68276: { Inheritance.clinit(AbSqlData); break :jclinit_N68276 Inheritance.Declaring(AbSqlData, "MAXBLOB").MAXBLOB; }))) {
                valid = Inheritance.upcast(@TypeOf(valid), (jclinit_N68314: { Inheritance.clinit(Boolean); break :jclinit_N68314 Inheritance.Declaring(Boolean, "FALSE").FALSE; }));
            }
            if (Object.isNull(self.timeFrame) or self.timeFrame.?.length() < 0 or Inheritance.arithmetic(.greater, self.timeFrame.?.length(), (jclinit_N68417: { Inheritance.clinit(AbSqlData); break :jclinit_N68417 Inheritance.Declaring(AbSqlData, "MAXBLOB").MAXBLOB; }))) {
                valid = Inheritance.upcast(@TypeOf(valid), (jclinit_N68455: { Inheritance.clinit(Boolean); break :jclinit_N68455 Inheritance.Declaring(Boolean, "FALSE").FALSE; }));
            }
            if (Object.isNull(self.comments) or self.comments.?.length() < 0 or Inheritance.arithmetic(.greater, self.comments.?.length(), (jclinit_N68558: { Inheritance.clinit(AbSqlData); break :jclinit_N68558 Inheritance.Declaring(AbSqlData, "MAXBLOB").MAXBLOB; }))) {
                valid = Inheritance.upcast(@TypeOf(valid), (jclinit_N68596: { Inheritance.clinit(Boolean); break :jclinit_N68596 Inheritance.Declaring(Boolean, "FALSE").FALSE; }));
            }
            return Inheritance.upcast(?*Boolean, valid);
        }
        // catch (Exception e):
//             if (Inheritance.call((jclinit_N68651: { Inheritance.clinit(LogConfigTypes); break :jclinit_N68651 Inheritance.Declaring(LogConfigTypes, "LOGGING").LOGGING; }).?, "contains", .{ Inheritance.fieldPointer(LogConfigTypeFactory.getInstance().?, "SQLTAGSERROR").* })) {
//                 _ = Inheritance.call(self.logUtil.?, "put", .{ String.literal("Failed to validate form"), self, Inheritance.fieldPointer(self.commonStrings.?, "IS_VALID").*, e });
//             }
//             return Inheritance.upcast(?*Boolean, Inheritance.upcast(?*Boolean, (jclinit_N68766: { Inheritance.clinit(Boolean); break :jclinit_N68766 Inheritance.Declaring(Boolean, "FALSE").FALSE; })));
    }
    

    pub fn validationInfo(self: *Self) ?*String {
        { // try
            const stringBuffer: ?*StringMaker = StringMaker.create();
            if (Object.isNull(self.userName) or self.userName.?.length() < 4 or self.userName.?.length() > 250) {
                _ = Inheritance.call(stringBuffer.?, "append", .{ String.literal("Please enter a User Name with more than 4 characters.<br>") });
            }
            if (Object.isNull(self.projectInfo) or self.projectInfo.?.length() < 0 or Inheritance.arithmetic(.greater, self.projectInfo.?.length(), (jclinit_N69087: { Inheritance.clinit(AbSqlData); break :jclinit_N69087 Inheritance.Declaring(AbSqlData, "MAXBLOB").MAXBLOB; }))) {
                _ = Inheritance.call(stringBuffer.?, "append", .{ String.plus(String.plus(String.literal("Please enter Project Info with less than "), (jclinit_N69142: { Inheritance.clinit(AbSqlData); break :jclinit_N69142 Inheritance.Declaring(AbSqlData, "MAXBLOB").MAXBLOB; })), String.literal(" characters.<br>")) });
            }
            if (Object.isNull(self.userComments) or self.userComments.?.length() < 0 or Inheritance.arithmetic(.greater, self.userComments.?.length(), (jclinit_N69252: { Inheritance.clinit(AbSqlData); break :jclinit_N69252 Inheritance.Declaring(AbSqlData, "MAXBLOB").MAXBLOB; }))) {
                _ = Inheritance.call(stringBuffer.?, "append", .{ String.plus(String.plus(String.literal("Please enter User Comments with less than "), (jclinit_N69307: { Inheritance.clinit(AbSqlData); break :jclinit_N69307 Inheritance.Declaring(AbSqlData, "MAXBLOB").MAXBLOB; })), String.literal(" characters.<br>")) });
            }
            if (Object.isNull(self.budget) or self.budget.?.length() < 0 or Inheritance.arithmetic(.greater, self.budget.?.length(), (jclinit_N69417: { Inheritance.clinit(AbSqlData); break :jclinit_N69417 Inheritance.Declaring(AbSqlData, "MAXBLOB").MAXBLOB; }))) {
                _ = Inheritance.call(stringBuffer.?, "append", .{ String.plus(String.plus(String.literal("Please enter Budget with less than "), (jclinit_N69472: { Inheritance.clinit(AbSqlData); break :jclinit_N69472 Inheritance.Declaring(AbSqlData, "MAXBLOB").MAXBLOB; })), String.literal(" characters.<br>")) });
            }
            if (Object.isNull(self.timeFrame) or self.timeFrame.?.length() < 0 or Inheritance.arithmetic(.greater, self.timeFrame.?.length(), (jclinit_N69582: { Inheritance.clinit(AbSqlData); break :jclinit_N69582 Inheritance.Declaring(AbSqlData, "MAXBLOB").MAXBLOB; }))) {
                _ = Inheritance.call(stringBuffer.?, "append", .{ String.plus(String.plus(String.literal("Please enter time frame with less than "), (jclinit_N69637: { Inheritance.clinit(AbSqlData); break :jclinit_N69637 Inheritance.Declaring(AbSqlData, "MAXBLOB").MAXBLOB; })), String.literal(" characters.<br>")) });
            }
            if (Object.isNull(self.comments) or self.comments.?.length() < 0 or Inheritance.arithmetic(.greater, self.comments.?.length(), (jclinit_N69747: { Inheritance.clinit(AbSqlData); break :jclinit_N69747 Inheritance.Declaring(AbSqlData, "MAXBLOB").MAXBLOB; }))) {
                _ = Inheritance.call(stringBuffer.?, "append", .{ String.plus(String.plus(String.literal("Please enter comments with less than "), (jclinit_N69802: { Inheritance.clinit(AbSqlData); break :jclinit_N69802 Inheritance.Declaring(AbSqlData, "MAXBLOB").MAXBLOB; })), String.literal(" characters.<br>")) });
            }
            return Inheritance.upcast(?*String, Object.toString(Object.of(stringBuffer)));
        }
        // catch (Exception e):
//             if (Inheritance.call((jclinit_N69872: { Inheritance.clinit(LogConfigTypes); break :jclinit_N69872 Inheritance.Declaring(LogConfigTypes, "LOGGING").LOGGING; }).?, "contains", .{ Inheritance.fieldPointer(LogConfigTypeFactory.getInstance().?, "SQLTAGSERROR").* })) {
//                 _ = Inheritance.call(self.logUtil.?, "put", .{ String.literal("Failed to generate validation error info"), self, String.literal("validationInfo()"), e });
//             }
//             return String.literal("Error Validating Form");
    }
    

    pub fn toVector(self: *Self) ?*BasicArrayList {
        const values: ?*BasicArrayList = Inheritance.upcast(?*BasicArrayList, BasicArrayListD.create());
        _ = Inheritance.call(values.?, "add", .{ self.id });
        _ = Inheritance.call(values.?, "add", .{ self.userName });
        _ = Inheritance.call(values.?, "add", .{ self.projectInfo });
        _ = Inheritance.call(values.?, "add", .{ self.userComments });
        _ = Inheritance.call(values.?, "add", .{ self.budget });
        _ = Inheritance.call(values.?, "add", .{ self.timeFrame });
        _ = Inheritance.call(values.?, "add", .{ self.comments });
        const calendar: ?*Calendar = Inheritance.upcast(?*Calendar, Calendar.getInstance());
        const time: ?*String = Inheritance.callStatic(String, "create1", .{ String.valueOf(Inheritance.callStatic(Long, "create1", .{ calendar.?.getTimeInMillis() })) });
        _ = Inheritance.call(values.?, "add", .{ time });
        _ = Inheritance.call(values.?, "add", .{ time });
        return Inheritance.upcast(?*BasicArrayList, values);
    }
    

    pub fn toHashMap(self: *Self) ?*HashMap {
        const quoteRequestData: ?*QuoteRequestData = Inheritance.upcast(?*QuoteRequestData, QuoteRequestData.getInstance());
        const values: ?*HashMap = Inheritance.upcast(?*HashMap, Inheritance.receiverOf(StdUtil.getInstance().?, "createHashMap").createHashMap());
        _ = Inheritance.call(values.?, "put", .{ (jclinit_N70652: { Inheritance.clinit(UserData); break :jclinit_N70652 Inheritance.Declaring(UserData, "USERNAME").USERNAME; }), self.userName });
        _ = Inheritance.call(values.?, "put", .{ Inheritance.fieldPointer(quoteRequestData.?, "PROJECT_INFO").*, self.projectInfo });
        _ = Inheritance.call(values.?, "put", .{ Inheritance.fieldPointer(quoteRequestData.?, "CUSTOMER_COMMENTS").*, self.userComments });
        _ = Inheritance.call(values.?, "put", .{ Inheritance.fieldPointer(quoteRequestData.?, "BUDGET").*, self.budget });
        _ = Inheritance.call(values.?, "put", .{ Inheritance.fieldPointer(quoteRequestData.?, "TIMEFRAME").*, self.timeFrame });
        _ = Inheritance.call(values.?, "put", .{ Inheritance.fieldPointer(quoteRequestData.?, "COMMENTS").*, self.comments });
        const calendar: ?*Calendar = Inheritance.upcast(?*Calendar, Calendar.getInstance());
        const time: ?*String = Inheritance.callStatic(String, "create1", .{ String.valueOf(Inheritance.callStatic(Long, "create1", .{ calendar.?.getTimeInMillis() })) });
        _ = Inheritance.call(values.?, "put", .{ Inheritance.fieldPointer(EntryData.getInstance().?, "LASTMODIFIED").*, time });
        return Inheritance.upcast(?*HashMap, values);
    }
    

    pub fn setUserName(self: *Self, value: ?*String) void {
        self.userName = value;
    }
    

    pub fn setProjectInfo(self: *Self, value: ?*String) void {
        self.projectInfo = value;
    }
    

    pub fn setUserComments(self: *Self, value: ?*String) void {
        self.userComments = value;
    }
    

    pub fn setBudget(self: *Self, value: ?*String) void {
        self.budget = value;
    }
    

    pub fn setTimeFrame(self: *Self, value: ?*String) void {
        self.timeFrame = value;
    }
    

    pub fn setComments(self: *Self, value: ?*String) void {
        self.comments = value;
        const stringUtil: ?*StringUtil = Inheritance.upcast(?*StringUtil, StringUtil.getInstance());
        if (Object.isNull(self.comments)) {
            self.comments = Inheritance.upcast(@TypeOf(self.comments), Inheritance.fieldPointer(stringUtil.?, "EMPTY_STRING").*);
        }
    }
    

    pub fn getUserName(self: *Self) ?*String {
        return Inheritance.upcast(?*String, self.userName);
    }
    

    pub fn getProjectInfo(self: *Self) ?*String {
        return Inheritance.upcast(?*String, self.projectInfo);
    }
    

    pub fn getUserComments(self: *Self) ?*String {
        return Inheritance.upcast(?*String, self.userComments);
    }
    

    pub fn getBudget(self: *Self) ?*String {
        return Inheritance.upcast(?*String, self.budget);
    }
    

    pub fn getTimeFrame(self: *Self) ?*String {
        return Inheritance.upcast(?*String, self.timeFrame);
    }
    

    pub fn getComments(self: *Self) ?*String {
        return Inheritance.upcast(?*String, self.comments);
    }
};

