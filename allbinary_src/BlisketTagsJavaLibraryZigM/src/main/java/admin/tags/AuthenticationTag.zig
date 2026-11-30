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
// package admin.tags

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const Method = @import("java/lang/reflect/Method.zig").Method;
const HashMap = @import("java/util/HashMap.zig").HashMap;
const BasicArrayList = @import("org/allbinary/util/BasicArrayList.zig").BasicArrayList;
const BasicArrayListD = @import("org/allbinary/util/BasicArrayListD.zig").BasicArrayListD;
// const HttpServletRequest = @import("javax/servlet/http/HttpServletRequest.zig").HttpServletRequest;
// const JspTagException = @import("javax/servlet/jsp/JspTagException.zig").JspTagException;
// const TagSupport = @import("javax/servlet/jsp/tagext/TagSupport.zig").TagSupport;
const AuthenticationHelperFactory = @import("admin/taghelpers/AuthenticationHelperFactory.zig").AuthenticationHelperFactory;
const AuthenticationRequestHelperFactory = @import("admin/taghelpers/AuthenticationRequestHelperFactory.zig").AuthenticationRequestHelperFactory;
const StdUtil = @import("org/allbinary/logic/StdUtil.zig").StdUtil;
const AbResponseHandler = @import("org/allbinary/logic/communication/http/request/AbResponseHandler.zig").AbResponseHandler;
const WeblisketSessionData = @import("org/allbinary/logic/communication/http/request/session/WeblisketSessionData.zig").WeblisketSessionData;
const LogUtil = @import("org/allbinary/logic/communication/log/LogUtil.zig").LogUtil;
const StringMaker = @import("org/allbinary/logic/string/StringMaker.zig").StringMaker;
const StringUtil = @import("org/allbinary/logic/string/StringUtil.zig").StringUtil;
const LicensingException = @import("org/allbinary/logic/system/security/licensing/LicensingException.zig").LicensingException;
const CustomTagSupport = @import("tags/CustomTagSupport.zig").CustomTagSupport;
const GLOBALS2 = @import("org/allbinary/globals/GLOBALS2.zig").GLOBALS2;
const LogConfigTypeFactory = @import("org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory.zig").LogConfigTypeFactory;
const LogConfigTypes = @import("org/allbinary/logic/communication/log/config/type/LogConfigTypes.zig").LogConfigTypes;
const Integer = @import("java/lang/Integer.zig").Integer;
const Boolean = @import("java/lang/Boolean.zig").Boolean;
const Exception = @import("java/lang/Exception.zig").Exception;
const Class = @import("java/lang/Class.zig").Class;

pub const AuthenticationTag = struct {
    const Self = @This();
    pub const java_name = "admin.tags.AuthenticationTag";
    base: CustomTagSupport = undefined,
    logUtil: ?*LogUtil = null,
    command: ?*String = null,
    userName: ?*String = null,
    password: ?*String = null,
    newPassword_Field: ?*String = null,
    roles: ?*BasicArrayList = null,
    propertiesHashMap: ?*HashMap = null,

    fn initFields(this: *Self) void {
        this.logUtil = Inheritance.upcast(?*LogUtil, LogUtil.getInstance());
        this.command = null;
        
        
        this.newPassword_Field = null;
        this.roles = null;
        this.propertiesHashMap = null;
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
        Inheritance.construct(&this.base, "create", .{});
        this.initFields();
        const stringUtil: ?*StringUtil = Inheritance.upcast(?*StringUtil, StringUtil.getInstance());
        this.userName = Inheritance.upcast(@TypeOf(this.userName), Inheritance.fieldPointer(stringUtil.?, "EMPTY_STRING").*);
        this.password = Inheritance.upcast(@TypeOf(this.password), Inheritance.fieldPointer(stringUtil.?, "EMPTY_STRING").*);
        Inheritance.bindOverrides(this);
    }
    

    pub fn setCommand(self: *Self, command: ?*String) void {
        self.command = command;
    }
    

    pub fn setUserName(self: *Self, userName: ?*String) void {
        self.userName = userName;
    }
    

    pub fn setPassword(self: *Self, value: ?*String) void {
        self.password = value;
    }
    

    pub fn setNewPassword(self: *Self, value: ?*String) void {
        self.newPassword_Field = value;
    }
    

    pub fn setRoles(self: *Self, values: ?*BasicArrayList) void {
        self.roles = values;
    }
    

    // throws LicensingException
    pub fn changePassword(self: *Self) bool {
        { // try
            const anyType: ?Object = Inheritance.upcast(?Object, Inheritance.call(AuthenticationRequestHelperFactory.create(), "getInstance", .{ self.propertiesHashMap, Inheritance.fieldPointer(self, "pageContext").* }));
            const addressHelperClass: ?*anyopaque = Inheritance.upcast(?*anyopaque, @as(?*anyopaque, @ptrCast(@constCast(Object.of(anyType).?.class))));
            const method: ?*Method = Inheritance.upcast(?*Method, @import("java/lang/Class.zig").Class.getMethodOf(addressHelperClass, .{ String.literal("changePassword"), null }));
            const result: ?*Boolean = Inheritance.upcast(?*Boolean, Inheritance.cast(?*Boolean, Inheritance.call(method.?, "invoke", .{ anyType, null })));
            return result.?.booleanValue();
        }
        // catch (LicensingException e):
//             std.debug.panic("{any}", .{e});
        // catch (Exception e):
//             if (Inheritance.call((jclinit_N67248: { Inheritance.clinit(LogConfigTypes); break :jclinit_N67248 Inheritance.Declaring(LogConfigTypes, "LOGGING").LOGGING; }).?, "contains", .{ Inheritance.fieldPointer(LogConfigTypeFactory.getInstance().?, "JSPTAGERROR").* })) {
//                 _ = Inheritance.call(self.logUtil.?, "put", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "EXCEPTION").*, self, String.literal("changePassword()"), e });
//             }
//             return false;
    }
    

    // throws LicensingException
    pub fn newPassword(self: *Self) bool {
        { // try
            const anyType: ?Object = Inheritance.upcast(?Object, Inheritance.call(AuthenticationRequestHelperFactory.create(), "getInstance", .{ self.propertiesHashMap, Inheritance.fieldPointer(self, "pageContext").* }));
            const addressHelperClass: ?*anyopaque = Inheritance.upcast(?*anyopaque, @as(?*anyopaque, @ptrCast(@constCast(Object.of(anyType).?.class))));
            const method: ?*Method = Inheritance.upcast(?*Method, @import("java/lang/Class.zig").Class.getMethodOf(addressHelperClass, .{ String.literal("newPassword"), null }));
            const result: ?*Boolean = Inheritance.upcast(?*Boolean, Inheritance.cast(?*Boolean, Inheritance.call(method.?, "invoke", .{ anyType, null })));
            return result.?.booleanValue();
        }
        // catch (LicensingException e):
//             std.debug.panic("{any}", .{e});
        // catch (Exception e):
//             if (Inheritance.call((jclinit_N67754: { Inheritance.clinit(LogConfigTypes); break :jclinit_N67754 Inheritance.Declaring(LogConfigTypes, "LOGGING").LOGGING; }).?, "contains", .{ Inheritance.fieldPointer(LogConfigTypeFactory.getInstance().?, "JSPTAGERROR").* })) {
//                 _ = Inheritance.call(self.logUtil.?, "put", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "EXCEPTION").*, self, String.literal("newPassword()"), e });
//             }
//             return false;
    }
    

    // throws LicensingException
    pub fn invalidateSession(self: *Self) i32 {
        { // try
            const anyType: ?Object = Inheritance.upcast(?Object, Inheritance.call(AuthenticationHelperFactory.create(), "getInstance", .{ self.propertiesHashMap, Inheritance.fieldPointer(self, "pageContext").* }));
            const addressHelperClass: ?*anyopaque = Inheritance.upcast(?*anyopaque, @as(?*anyopaque, @ptrCast(@constCast(Object.of(anyType).?.class))));
            const method: ?*Method = Inheritance.upcast(?*Method, @import("java/lang/Class.zig").Class.getMethodOf(addressHelperClass, .{ String.literal("invalidateSession"), null }));
            const resultInteger: ?*Integer = Inheritance.upcast(?*Integer, Inheritance.cast(?*Integer, Inheritance.call(method.?, "invoke", .{ anyType, null })));
            return resultInteger.?.intValue();
        }
        // catch (LicensingException e):
//             std.debug.panic("{any}", .{e});
        // catch (Exception e):
//             if (Inheritance.call((jclinit_N68260: { Inheritance.clinit(LogConfigTypes); break :jclinit_N68260 Inheritance.Declaring(LogConfigTypes, "LOGGING").LOGGING; }).?, "contains", .{ Inheritance.fieldPointer(LogConfigTypeFactory.getInstance().?, "JSPTAGERROR").* })) {
//                 _ = Inheritance.call(self.logUtil.?, "put", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "EXCEPTION").*, self, String.literal("invalidateSession()"), e });
//             }
//             return (jclinit_N68375: { Inheritance.clinit(TagSupport); break :jclinit_N68375 Inheritance.Declaring(TagSupport, "SKIP_BODY").SKIP_BODY; });
    }
    

    // throws LicensingException
    pub fn isSessionOld(self: *Self) bool {
        { // try
            const anyType: ?Object = Inheritance.upcast(?Object, Inheritance.call(AuthenticationHelperFactory.create(), "getInstance", .{ self.propertiesHashMap, Inheritance.fieldPointer(self, "pageContext").* }));
            const helperClass: ?*anyopaque = Inheritance.upcast(?*anyopaque, @as(?*anyopaque, @ptrCast(@constCast(Object.of(anyType).?.class))));
            const method: ?*Method = Inheritance.upcast(?*Method, @import("java/lang/Class.zig").Class.getMethodOf(helperClass, .{ String.literal("isSessionOld"), null }));
            const resultBoolean: ?*Boolean = Inheritance.upcast(?*Boolean, Inheritance.cast(?*Boolean, Inheritance.call(method.?, "invoke", .{ anyType, null })));
            return resultBoolean.?.booleanValue();
        }
        // catch (LicensingException e):
//             std.debug.panic("{any}", .{e});
        // catch (Exception e):
//             if (Inheritance.call((jclinit_N68778: { Inheritance.clinit(LogConfigTypes); break :jclinit_N68778 Inheritance.Declaring(LogConfigTypes, "LOGGING").LOGGING; }).?, "contains", .{ Inheritance.fieldPointer(LogConfigTypeFactory.getInstance().?, "JSPTAGERROR").* })) {
//                 _ = Inheritance.call(self.logUtil.?, "put", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "EXCEPTION").*, self, String.literal("isSessionOld()"), e });
//             }
//             return false;
    }
    

    // throws LicensingException
    pub fn isRoleValid(self: *Self) bool {
        { // try
            const anyType: ?Object = Inheritance.upcast(?Object, Inheritance.call(AuthenticationRequestHelperFactory.create(), "getInstance", .{ self.propertiesHashMap, Inheritance.fieldPointer(self, "pageContext").* }));
            const addressHelperClass: ?*anyopaque = Inheritance.upcast(?*anyopaque, @as(?*anyopaque, @ptrCast(@constCast(Object.of(anyType).?.class))));
            const methodParams: []?*anyopaque = @constCast(&[_]?*anyopaque{ Inheritance.upcast(?*anyopaque, @as(?*anyopaque, @ptrCast(@constCast(Object.of(self.userName).?.class)))), Inheritance.upcast(?*anyopaque, @as(?*anyopaque, @ptrCast(@constCast(Object.of(self.password).?.class)))), Inheritance.upcast(?*anyopaque, @as(?*anyopaque, @ptrCast(@constCast(Object.of(self.roles).?.class)))) })[0..];
            const method: ?*Method = Inheritance.upcast(?*Method, @import("java/lang/Class.zig").Class.getMethodOf(addressHelperClass, .{ String.literal("isRoleValid"), methodParams }));
            const methodArgs: []?Object = @constCast(&[_]?Object{ Inheritance.upcast(?Object, self.userName), Inheritance.upcast(?Object, self.password), Inheritance.upcast(?Object, self.roles) })[0..];
            const resultBoolean: ?*Boolean = Inheritance.upcast(?*Boolean, Inheritance.cast(?*Boolean, Inheritance.call(method.?, "invoke", .{ anyType, methodArgs })));
            return resultBoolean.?.booleanValue();
        }
        // catch (LicensingException e):
//             std.debug.panic("{any}", .{e});
        // catch (Exception e):
//             if (Inheritance.call((jclinit_N69462: { Inheritance.clinit(LogConfigTypes); break :jclinit_N69462 Inheritance.Declaring(LogConfigTypes, "LOGGING").LOGGING; }).?, "contains", .{ Inheritance.fieldPointer(LogConfigTypeFactory.getInstance().?, "JSPTAGERROR").* })) {
//                 _ = Inheritance.call(self.logUtil.?, "put", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "EXCEPTION").*, self, String.literal("isRoleValid()"), e });
//             }
//             return false;
    }
    

    // throws LicensingException
    pub fn validRole(self: *Self) ?*String {
        { // try
            const anyType: ?Object = Inheritance.upcast(?Object, Inheritance.call(AuthenticationHelperFactory.create(), "getInstance", .{ self.propertiesHashMap, Inheritance.fieldPointer(self, "pageContext").* }));
            const addressHelperClass: ?*anyopaque = Inheritance.upcast(?*anyopaque, @as(?*anyopaque, @ptrCast(@constCast(Object.of(anyType).?.class))));
            const method: ?*Method = Inheritance.upcast(?*Method, @import("java/lang/Class.zig").Class.getMethodOf(addressHelperClass, .{ String.literal("validRole"), null }));
            const result: ?*String = Inheritance.upcast(?*String, Inheritance.cast(?*String, Inheritance.call(method.?, "invoke", .{ anyType, null })));
            return Inheritance.upcast(?*String, result);
        }
        // catch (LicensingException e):
//             std.debug.panic("{any}", .{e});
        // catch (Exception e):
//             const @"error": ?*String = String.literal("Failed to set valid role"); _ = @"error";
//             if (Inheritance.call((jclinit_N69991: { Inheritance.clinit(LogConfigTypes); break :jclinit_N69991 Inheritance.Declaring(LogConfigTypes, "LOGGING").LOGGING; }).?, "contains", .{ Inheritance.fieldPointer(LogConfigTypeFactory.getInstance().?, "JSPTAGERROR").* })) {
//                 _ = Inheritance.call(self.logUtil.?, "put", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "EXCEPTION").*, self, String.literal("validRole()"), e });
//             }
//             return Inheritance.upcast(?*String, @"error");
    }
    

    // throws LicensingException
    pub fn invalidRole(self: *Self) ?*String {
        { // try
            const anyType: ?Object = Inheritance.upcast(?Object, Inheritance.call(AuthenticationHelperFactory.create(), "getInstance", .{ self.propertiesHashMap, Inheritance.fieldPointer(self, "pageContext").* }));
            const addressHelperClass: ?*anyopaque = Inheritance.upcast(?*anyopaque, @as(?*anyopaque, @ptrCast(@constCast(Object.of(anyType).?.class))));
            const method: ?*Method = Inheritance.upcast(?*Method, @import("java/lang/Class.zig").Class.getMethodOf(addressHelperClass, .{ String.literal("invalidRole"), null }));
            const result: ?*String = Inheritance.upcast(?*String, Inheritance.cast(?*String, Inheritance.call(method.?, "invoke", .{ anyType, null })));
            return Inheritance.upcast(?*String, result);
        }
        // catch (LicensingException e):
//             std.debug.panic("{any}", .{e});
        // catch (Exception e):
//             const @"error": ?*String = String.literal("Failed to set role invalid"); _ = @"error";
//             if (Inheritance.call((jclinit_N70528: { Inheritance.clinit(LogConfigTypes); break :jclinit_N70528 Inheritance.Declaring(LogConfigTypes, "LOGGING").LOGGING; }).?, "contains", .{ Inheritance.fieldPointer(LogConfigTypeFactory.getInstance().?, "JSPTAGERROR").* })) {
//                 _ = Inheritance.call(self.logUtil.?, "put", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "EXCEPTION").*, self, String.literal("invalidRole()"), e });
//             }
//             return Inheritance.upcast(?*String, @"error");
    }
    

    // throws LicensingException
    pub fn isAuthenticationSessionValid(self: *Self) bool {
        { // try
            const anyType: ?Object = Inheritance.upcast(?Object, Inheritance.call(AuthenticationHelperFactory.create(), "getInstance", .{ self.propertiesHashMap, Inheritance.fieldPointer(self, "pageContext").* }));
            const addressHelperClass: ?*anyopaque = Inheritance.upcast(?*anyopaque, @as(?*anyopaque, @ptrCast(@constCast(Object.of(anyType).?.class))));
            const methodParams: []?*anyopaque = @constCast(&[_]?*anyopaque{ Inheritance.upcast(?*anyopaque, @as(?*anyopaque, @ptrCast(@constCast(Object.of(self.roles).?.class)))) })[0..];
            const method: ?*Method = Inheritance.upcast(?*Method, @import("java/lang/Class.zig").Class.getMethodOf(addressHelperClass, .{ String.literal("isAuthenticationSessionValid"), methodParams }));
            const methodArgs: []?Object = @constCast(&[_]?Object{ Inheritance.upcast(?Object, self.roles) })[0..];
            const resultBoolean: ?*Boolean = Inheritance.upcast(?*Boolean, Inheritance.cast(?*Boolean, Inheritance.call(method.?, "invoke", .{ anyType, methodArgs })));
            return resultBoolean.?.booleanValue();
        }
        // catch (LicensingException e):
//             std.debug.panic("{any}", .{e});
        // catch (Exception e):
//             if (Inheritance.call((jclinit_N71160: { Inheritance.clinit(LogConfigTypes); break :jclinit_N71160 Inheritance.Declaring(LogConfigTypes, "LOGGING").LOGGING; }).?, "contains", .{ Inheritance.fieldPointer(LogConfigTypeFactory.getInstance().?, "JSPTAGERROR").* })) {
//                 _ = Inheritance.call(self.logUtil.?, "put", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "EXCEPTION").*, self, String.literal("isAuthenticationSessionValid()"), e });
//             }
//             return false;
    }
    

    // throws LicensingException
    pub fn processIfNewLogin(self: *Self) bool {
        { // try
            const anyType: ?Object = Inheritance.upcast(?Object, Inheritance.call(AuthenticationHelperFactory.create(), "getInstance", .{ self.propertiesHashMap, Inheritance.fieldPointer(self, "pageContext").* }));
            const helperClass: ?*anyopaque = Inheritance.upcast(?*anyopaque, @as(?*anyopaque, @ptrCast(@constCast(Object.of(anyType).?.class))));
            const methodParams: []?*anyopaque = @constCast(&[_]?*anyopaque{ Inheritance.upcast(?*anyopaque, @as(?*anyopaque, @ptrCast(@constCast(Object.of(self.userName).?.class)))), Inheritance.upcast(?*anyopaque, @as(?*anyopaque, @ptrCast(@constCast(Object.of(self.password).?.class)))) })[0..];
            const method: ?*Method = Inheritance.upcast(?*Method, @import("java/lang/Class.zig").Class.getMethodOf(helperClass, .{ String.literal("processIfNewLogin"), methodParams }));
            const methodArgs: []?Object = @constCast(&[_]?Object{ Inheritance.upcast(?Object, self.userName), Inheritance.upcast(?Object, self.password) })[0..];
            const resultBoolean: ?*Boolean = Inheritance.upcast(?*Boolean, Inheritance.cast(?*Boolean, Inheritance.call(method.?, "invoke", .{ anyType, methodArgs })));
            return resultBoolean.?.booleanValue();
        }
        // catch (LicensingException e):
//             std.debug.panic("{any}", .{e});
        // catch (Exception e):
//             if (Inheritance.call((jclinit_N71814: { Inheritance.clinit(LogConfigTypes); break :jclinit_N71814 Inheritance.Declaring(LogConfigTypes, "LOGGING").LOGGING; }).?, "contains", .{ Inheritance.fieldPointer(LogConfigTypeFactory.getInstance().?, "JSPTAGERROR").* })) {
//                 _ = Inheritance.call(self.logUtil.?, "put", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "EXCEPTION").*, self, String.literal("processIfNewLogin()"), e });
//             }
//             return false;
    }
    

    // throws LicensingException
    pub fn processInvalidation(self: *Self) bool {
        { // try
            const anyType: ?Object = Inheritance.upcast(?Object, Inheritance.call(AuthenticationHelperFactory.create(), "getInstance", .{ self.propertiesHashMap, Inheritance.fieldPointer(self, "pageContext").* }));
            const addressHelperClass: ?*anyopaque = Inheritance.upcast(?*anyopaque, @as(?*anyopaque, @ptrCast(@constCast(Object.of(anyType).?.class))));
            const method: ?*Method = Inheritance.upcast(?*Method, @import("java/lang/Class.zig").Class.getMethodOf(addressHelperClass, .{ String.literal("processInvalidation"), null }));
            const resultBoolean: ?*Boolean = Inheritance.upcast(?*Boolean, Inheritance.cast(?*Boolean, Inheritance.call(method.?, "invoke", .{ anyType, null })));
            return resultBoolean.?.booleanValue();
        }
        // catch (LicensingException e):
//             std.debug.panic("{any}", .{e});
        // catch (Exception e):
//             if (Inheritance.call((jclinit_N72320: { Inheritance.clinit(LogConfigTypes); break :jclinit_N72320 Inheritance.Declaring(LogConfigTypes, "LOGGING").LOGGING; }).?, "contains", .{ Inheritance.fieldPointer(LogConfigTypeFactory.getInstance().?, "JSPTAGERROR").* })) {
//                 _ = Inheritance.call(self.logUtil.?, "put", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "EXCEPTION").*, self, String.literal("isSetToInvalidate()"), e });
//             }
//             return false;
    }
    

    // throws JspTagException
    pub fn doStartTag(self: *Self) i32 {
        { // try
            const stringUtil: ?*StringUtil = Inheritance.upcast(?*StringUtil, StringUtil.getInstance());
            if (Inheritance.call((jclinit_N72567: { Inheritance.clinit(LogConfigTypes); break :jclinit_N72567 Inheritance.Declaring(LogConfigTypes, "LOGGING").LOGGING; }).?, "contains", .{ Inheritance.fieldPointer(LogConfigTypeFactory.getInstance().?, "JSPTAG").* })) {
                const request: ?*HttpServletRequest = Inheritance.upcast(?*HttpServletRequest, Inheritance.cast(?*HttpServletRequest, Inheritance.receiverOf(Inheritance.fieldPointer(self, "pageContext").*.?, "getRequest").getRequest()));
                const stringBuffer: ?*StringMaker = StringMaker.create();
                _ = Inheritance.call(stringBuffer.?, "append", .{ String.literal(" Request URI: ") });
                _ = Inheritance.call(stringBuffer.?, "append", .{ request.?.getRequestURI() });
                _ = Inheritance.call(self.logUtil.?, "putF", .{ Object.toString(Object.of(stringBuffer)), self, Inheritance.fieldPointer(Inheritance.fieldPointer(self, "tagStrings").*.?, "DO_START_TAG").* });
            }
            if (!Object.isNull(self.command)) {
                self.propertiesHashMap = Inheritance.upcast(@TypeOf(self.propertiesHashMap), Inheritance.receiverOf(StdUtil.getInstance().?, "createHashMap").createHashMap());
                if (Inheritance.call(self.command.?, "compareTo", .{ (jclinit_N72945: { Inheritance.clinit(GLOBALS2); break :jclinit_N72945 Inheritance.Declaring(GLOBALS2, "NEWPASSWORD").NEWPASSWORD; }) }) == 0) {
                    if (Inheritance.call((jclinit_N75777: { Inheritance.clinit(LogConfigTypes); break :jclinit_N75777 Inheritance.Declaring(LogConfigTypes, "LOGGING").LOGGING; }).?, "contains", .{ Inheritance.fieldPointer(LogConfigTypeFactory.getInstance().?, "JSPTAG").* })) {
                        _ = Inheritance.call(self.logUtil.?, "putF", .{ String.literal("New Password"), self, Inheritance.fieldPointer(Inheritance.fieldPointer(self, "tagStrings").*.?, "DO_START_TAG").* });
                    }
                    if (!self.newPassword()) {
                        _ = Inheritance.call(Inheritance.receiverOf(Inheritance.fieldPointer(self, "pageContext").*.?, "getOut").getOut().?, "print", .{ String.literal("New Password Request Failed.<p/>") });
                        return Inheritance.Declaring(Self, "EVAL_BODY_INCLUDE").EVAL_BODY_INCLUDE;
                    } else {
                        _ = Inheritance.call(Inheritance.receiverOf(Inheritance.fieldPointer(self, "pageContext").*.?, "getOut").getOut().?, "print", .{ String.literal("New Password Was Sent.<p/>") });
                        return Inheritance.Declaring(Self, "SKIP_BODY").SKIP_BODY;
                    }
                } else if (Inheritance.call(self.command.?, "compareTo", .{ (jclinit_N72995: { Inheritance.clinit(GLOBALS2); break :jclinit_N72995 Inheritance.Declaring(GLOBALS2, "CHANGEPASSWORD").CHANGEPASSWORD; }) }) == 0) {
                    if (Inheritance.call((jclinit_N75530: { Inheritance.clinit(LogConfigTypes); break :jclinit_N75530 Inheritance.Declaring(LogConfigTypes, "LOGGING").LOGGING; }).?, "contains", .{ Inheritance.fieldPointer(LogConfigTypeFactory.getInstance().?, "JSPTAG").* })) {
                        _ = Inheritance.call(self.logUtil.?, "putF", .{ String.literal("Change Password"), self, Inheritance.fieldPointer(Inheritance.fieldPointer(self, "tagStrings").*.?, "DO_START_TAG").* });
                    }
                    if (!self.changePassword()) {
                        _ = Inheritance.call(Inheritance.receiverOf(Inheritance.fieldPointer(self, "pageContext").*.?, "getOut").getOut().?, "print", .{ String.literal("Password Change Attempt Failed.<p/>") });
                        return Inheritance.Declaring(Self, "EVAL_BODY_INCLUDE").EVAL_BODY_INCLUDE;
                    } else {
                        _ = Inheritance.call(Inheritance.receiverOf(Inheritance.fieldPointer(self, "pageContext").*.?, "getOut").getOut().?, "print", .{ String.literal("Password Changed Successfully.<p/>") });
                        return Inheritance.Declaring(Self, "SKIP_BODY").SKIP_BODY;
                    }
                } else if (Inheritance.call(self.command.?, "compareTo", .{ (jclinit_N73045: { Inheritance.clinit(WeblisketSessionData); break :jclinit_N73045 Inheritance.Declaring(WeblisketSessionData, "INVALIDATESESSION").INVALIDATESESSION; }) }) == 0) {
                    if (Inheritance.call((jclinit_N75396: { Inheritance.clinit(LogConfigTypes); break :jclinit_N75396 Inheritance.Declaring(LogConfigTypes, "LOGGING").LOGGING; }).?, "contains", .{ Inheritance.fieldPointer(LogConfigTypeFactory.getInstance().?, "JSPTAG").* })) {
                        _ = Inheritance.call(self.logUtil.?, "putF", .{ String.literal("INVALIDATESESSION"), self, Inheritance.fieldPointer(Inheritance.fieldPointer(self, "tagStrings").*.?, "DO_START_TAG").* });
                    }
                    return self.invalidateSession();
                } else {
                    if (self.isSessionOld()) {
                        if (self.processInvalidation()) {
                            if (Inheritance.call((jclinit_N73348: { Inheritance.clinit(LogConfigTypes); break :jclinit_N73348 Inheritance.Declaring(LogConfigTypes, "LOGGING").LOGGING; }).?, "contains", .{ Inheritance.fieldPointer(LogConfigTypeFactory.getInstance().?, "JSPTAG").* })) {
                                _ = Inheritance.call(self.logUtil.?, "putF", .{ String.literal("Processing Invalidation"), self, Inheritance.fieldPointer(Inheritance.fieldPointer(self, "tagStrings").*.?, "DO_START_TAG").* });
                            }
                            _ = Inheritance.call(Inheritance.receiverOf(Inheritance.fieldPointer(self, "pageContext").*.?, "getOut").getOut().?, "print", .{ String.literal("Please login again.<p>") });
                            if (Inheritance.call(self.command.?, "compareTo", .{ (jclinit_N73515: { Inheritance.clinit(GLOBALS2); break :jclinit_N73515 Inheritance.Declaring(GLOBALS2, "PROCESSBODYIFAUTHENTICATED").PROCESSBODYIFAUTHENTICATED; }) }) == 0) {
                                return (jclinit_N73573: { Inheritance.clinit(TagSupport); break :jclinit_N73573 Inheritance.Declaring(TagSupport, "SKIP_BODY").SKIP_BODY; });
                            } else {
                                return (jclinit_N73546: { Inheritance.clinit(TagSupport); break :jclinit_N73546 Inheritance.Declaring(TagSupport, "EVAL_BODY_INCLUDE").EVAL_BODY_INCLUDE; });
                            }
                        } else {
                            if (Inheritance.call((jclinit_N73121: { Inheritance.clinit(LogConfigTypes); break :jclinit_N73121 Inheritance.Declaring(LogConfigTypes, "LOGGING").LOGGING; }).?, "contains", .{ Inheritance.fieldPointer(LogConfigTypeFactory.getInstance().?, "JSPTAG").* })) {
                                _ = Inheritance.call(self.logUtil.?, "putF", .{ String.literal("Preparing session for invalidation"), self, Inheritance.fieldPointer(Inheritance.fieldPointer(self, "tagStrings").*.?, "DO_START_TAG").* });
                            }
                            if (Inheritance.call(self.command.?, "compareTo", .{ (jclinit_N73249: { Inheritance.clinit(GLOBALS2); break :jclinit_N73249 Inheritance.Declaring(GLOBALS2, "PROCESSBODYIFAUTHENTICATED").PROCESSBODYIFAUTHENTICATED; }) }) == 0) {
                                return (jclinit_N73307: { Inheritance.clinit(TagSupport); break :jclinit_N73307 Inheritance.Declaring(TagSupport, "SKIP_BODY").SKIP_BODY; });
                            } else {
                                return (jclinit_N73280: { Inheritance.clinit(TagSupport); break :jclinit_N73280 Inheritance.Declaring(TagSupport, "EVAL_BODY_INCLUDE").EVAL_BODY_INCLUDE; });
                            }
                        }
                    }
                    if ((Object.isNull(self.userName) or Inheritance.call(self.userName.?, "compareTo", .{ Inheritance.fieldPointer(stringUtil.?, "EMPTY_STRING").* }) == 0) and (Object.isNull(self.password) or Inheritance.call(self.password.?, "compareTo", .{ Inheritance.fieldPointer(stringUtil.?, "EMPTY_STRING").* }) == 0) and !Object.isNull(self.roles) and self.isAuthenticationSessionValid()) {
                        if (Inheritance.call((jclinit_N73820: { Inheritance.clinit(LogConfigTypes); break :jclinit_N73820 Inheritance.Declaring(LogConfigTypes, "LOGGING").LOGGING; }).?, "contains", .{ Inheritance.fieldPointer(LogConfigTypeFactory.getInstance().?, "JSPTAG").* })) {
                            _ = Inheritance.call(self.logUtil.?, "putF", .{ String.literal("Authenticated session is valid"), self, Inheritance.fieldPointer(Inheritance.fieldPointer(self, "tagStrings").*.?, "DO_START_TAG").* });
                        }
                        if (Inheritance.call(self.command.?, "compareTo", .{ (jclinit_N73948: { Inheritance.clinit(GLOBALS2); break :jclinit_N73948 Inheritance.Declaring(GLOBALS2, "PROCESSBODYIFAUTHENTICATED").PROCESSBODYIFAUTHENTICATED; }) }) == 0) {
                            return (jclinit_N74006: { Inheritance.clinit(TagSupport); break :jclinit_N74006 Inheritance.Declaring(TagSupport, "EVAL_BODY_INCLUDE").EVAL_BODY_INCLUDE; });
                        } else {
                            return (jclinit_N73979: { Inheritance.clinit(TagSupport); break :jclinit_N73979 Inheritance.Declaring(TagSupport, "SKIP_BODY").SKIP_BODY; });
                        }
                    }
                    if (!Object.isNull(self.userName) and !Object.isNull(self.password) and self.processIfNewLogin()) {
                        if (Inheritance.call((jclinit_N74421: { Inheritance.clinit(LogConfigTypes); break :jclinit_N74421 Inheritance.Declaring(LogConfigTypes, "LOGGING").LOGGING; }).?, "contains", .{ Inheritance.fieldPointer(LogConfigTypeFactory.getInstance().?, "JSPTAG").* })) {
                            _ = Inheritance.call(self.logUtil.?, "putF", .{ String.literal("Processing new login."), self, Inheritance.fieldPointer(Inheritance.fieldPointer(self, "tagStrings").*.?, "DO_START_TAG").* });
                        }
                        if (self.isRoleValid()) {
                            if (Inheritance.call((jclinit_N74797: { Inheritance.clinit(LogConfigTypes); break :jclinit_N74797 Inheritance.Declaring(LogConfigTypes, "LOGGING").LOGGING; }).?, "contains", .{ Inheritance.fieldPointer(LogConfigTypeFactory.getInstance().?, "JSPTAG").* })) {
                                _ = Inheritance.call(self.logUtil.?, "putF", .{ String.literal("Role is valid - Processing new login"), self, Inheritance.fieldPointer(Inheritance.fieldPointer(self, "tagStrings").*.?, "DO_START_TAG").* });
                            }
                            _ = Inheritance.call(Inheritance.receiverOf(Inheritance.fieldPointer(self, "pageContext").*.?, "getOut").getOut().?, "print", .{ self.validRole() });
                            if (Inheritance.call(self.command.?, "compareTo", .{ (jclinit_N74964: { Inheritance.clinit(GLOBALS2); break :jclinit_N74964 Inheritance.Declaring(GLOBALS2, "PROCESSBODYIFAUTHENTICATED").PROCESSBODYIFAUTHENTICATED; }) }) == 0) {
                                return Inheritance.Declaring(Self, "EVAL_BODY_INCLUDE").EVAL_BODY_INCLUDE;
                            } else {
                                return Inheritance.Declaring(Self, "SKIP_BODY").SKIP_BODY;
                            }
                        } else {
                            if (Inheritance.call((jclinit_N74551: { Inheritance.clinit(LogConfigTypes); break :jclinit_N74551 Inheritance.Declaring(LogConfigTypes, "LOGGING").LOGGING; }).?, "contains", .{ Inheritance.fieldPointer(LogConfigTypeFactory.getInstance().?, "JSPTAG").* })) {
                                _ = Inheritance.call(self.logUtil.?, "putF", .{ String.literal("Role is not valid - Processing new login"), self, Inheritance.fieldPointer(Inheritance.fieldPointer(self, "tagStrings").*.?, "DO_START_TAG").* });
                            }
                            _ = Inheritance.call(Inheritance.receiverOf(Inheritance.fieldPointer(self, "pageContext").*.?, "getOut").getOut().?, "print", .{ self.invalidRole() });
                            if (Inheritance.call(self.command.?, "compareTo", .{ (jclinit_N74718: { Inheritance.clinit(GLOBALS2); break :jclinit_N74718 Inheritance.Declaring(GLOBALS2, "PROCESSBODYIFAUTHENTICATED").PROCESSBODYIFAUTHENTICATED; }) }) == 0) {
                                return Inheritance.Declaring(Self, "SKIP_BODY").SKIP_BODY;
                            } else {
                                return Inheritance.Declaring(Self, "EVAL_BODY_INCLUDE").EVAL_BODY_INCLUDE;
                            }
                        }
                    } else {
                        if (Inheritance.call((jclinit_N74110: { Inheritance.clinit(LogConfigTypes); break :jclinit_N74110 Inheritance.Declaring(LogConfigTypes, "LOGGING").LOGGING; }).?, "contains", .{ Inheritance.fieldPointer(LogConfigTypeFactory.getInstance().?, "JSPTAG").* })) {
                            _ = Inheritance.call(self.logUtil.?, "putF", .{ String.literal("Invalid Login"), self, Inheritance.fieldPointer(Inheritance.fieldPointer(self, "tagStrings").*.?, "DO_START_TAG").* });
                        }
                        if (!Object.isNull(self.userName) and Inheritance.call(self.userName.?, "compareTo", .{ Inheritance.fieldPointer(stringUtil.?, "EMPTY_STRING").* }) != 0 and !Object.isNull(self.password) and Inheritance.call(self.password.?, "compareTo", .{ Inheritance.fieldPointer(stringUtil.?, "EMPTY_STRING").* }) != 0) {
                            _ = Inheritance.call(Inheritance.receiverOf(Inheritance.fieldPointer(self, "pageContext").*.?, "getOut").getOut().?, "print", .{ String.literal("Sorry your username and/or password is invalid.<p/>") });
                        }
                    }
                    if (Inheritance.call((jclinit_N75042: { Inheritance.clinit(LogConfigTypes); break :jclinit_N75042 Inheritance.Declaring(LogConfigTypes, "LOGGING").LOGGING; }).?, "contains", .{ Inheritance.fieldPointer(LogConfigTypeFactory.getInstance().?, "JSPTAG").* })) {
                        _ = Inheritance.call(self.logUtil.?, "putF", .{ Object.toString(Object.of(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(StringMaker.create(), "append", .{ String.literal("Major authentication error - userName: ") }).?, "append", .{ self.userName }).?, "append", .{ String.literal(" Password: ") }).?, "append", .{ self.password }).?, "append", .{ String.literal(" Command: ") }).?, "append", .{ self.command }))), self, Inheritance.fieldPointer(Inheritance.fieldPointer(self, "tagStrings").*.?, "DO_START_TAG").* });
                    }
                    if (Inheritance.call(self.command.?, "compareTo", .{ (jclinit_N75297: { Inheritance.clinit(GLOBALS2); break :jclinit_N75297 Inheritance.Declaring(GLOBALS2, "PROCESSBODYIFAUTHENTICATED").PROCESSBODYIFAUTHENTICATED; }) }) == 0) {
                        return (jclinit_N75355: { Inheritance.clinit(TagSupport); break :jclinit_N75355 Inheritance.Declaring(TagSupport, "SKIP_BODY").SKIP_BODY; });
                    } else {
                        return (jclinit_N75328: { Inheritance.clinit(TagSupport); break :jclinit_N75328 Inheritance.Declaring(TagSupport, "EVAL_BODY_INCLUDE").EVAL_BODY_INCLUDE; });
                    }
                }
            }
            return Inheritance.Declaring(Self, "SKIP_BODY").SKIP_BODY;
        }
        // catch (LicensingException e):
//             _ = Inheritance.callStatic(AbResponseHandler, "sendJspTagLicensingRedirect", .{ Inheritance.fieldPointer(self, "pageContext").*, e });
//             return Inheritance.Declaring(Self, "SKIP_BODY").SKIP_BODY;
        // catch (Exception e):
//             _ = Inheritance.callStatic(AbResponseHandler, "sendJspTagRedirect", .{ Inheritance.fieldPointer(self, "pageContext").*, e });
//             return Inheritance.Declaring(Self, "SKIP_BODY").SKIP_BODY;
    }
};

