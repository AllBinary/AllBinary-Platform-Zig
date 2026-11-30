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
// const TagSupport = @import("javax/servlet/jsp/tagext/TagSupport.zig").TagSupport;
const UserInterface = @import("org/allbinary/business/user/UserInterface.zig").UserInterface;
const BasicUserRole = @import("org/allbinary/business/user/role/BasicUserRole.zig").BasicUserRole;
const UserRole = @import("org/allbinary/business/user/role/UserRole.zig").UserRole;
const UserRoleFactory = @import("org/allbinary/business/user/role/UserRoleFactory.zig").UserRoleFactory;
const UserEntityFactory = @import("org/allbinary/data/tables/user/UserEntityFactory.zig").UserEntityFactory;
const UserEntityInterface = @import("org/allbinary/data/tables/user/UserEntityInterface.zig").UserEntityInterface;
const GLOBALS2 = @import("org/allbinary/globals/GLOBALS2.zig").GLOBALS2;
const WeblisketSession = @import("org/allbinary/logic/communication/http/request/session/WeblisketSession.zig").WeblisketSession;
const LogUtil = @import("org/allbinary/logic/communication/log/LogUtil.zig").LogUtil;
const BooleanFactory = @import("org/allbinary/logic/java/bool/BooleanFactory.zig").BooleanFactory;
const BooleanUtil = @import("org/allbinary/logic/java/bool/BooleanUtil.zig").BooleanUtil;
const StringMaker = @import("org/allbinary/logic/string/StringMaker.zig").StringMaker;
const StringUtil = @import("org/allbinary/logic/string/StringUtil.zig").StringUtil;
const LogConfigTypeFactory = @import("org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory.zig").LogConfigTypeFactory;
const LogConfigTypes = @import("org/allbinary/logic/communication/log/config/type/LogConfigTypes.zig").LogConfigTypes;
const TagHelper = @import("admin/taghelpers/TagHelper.zig").TagHelper;
const Integer = @import("java/lang/Integer.zig").Integer;
const Boolean = @import("java/lang/Boolean.zig").Boolean;
const Exception = @import("java/lang/Exception.zig").Exception;

pub const AuthenticationHelper = struct {
    const Self = @This();
    pub const java_name = "admin.taghelpers.AuthenticationHelper";
    base: TagHelper = undefined,
    logUtil: ?*LogUtil = null,
    weblisketSession: ?*WeblisketSession = null,
    authenticated: ?*String = null,
    sessionUserName: ?*String = null,
    role: ?*UserRole = null,
    timeout: ?*String = null,
    attemptsInteger: ?*Integer = null,

    fn initFields(this: *Self) void {
        this.logUtil = Inheritance.upcast(?*LogUtil, LogUtil.getInstance());
        
        this.authenticated = null;
        this.sessionUserName = null;
        this.role = null;
        this.timeout = null;
        this.attemptsInteger = null;
    }
    

    pub fn create2__HashMap_PageContext(hashMap: ?*HashMap, pageContext: ?*PageContext) *Self {
        const this = allocator.create(Self) catch unreachable;
        this.* = .{};
        Inheritance.setDynamic(this);
        this.jinit2__HashMap_PageContext(hashMap, pageContext);
        return this;
    }

    pub fn jinit2__HashMap_PageContext(this: *Self, hashMap: ?*HashMap, pageContext: ?*PageContext) void {
        _ = &this;
        Inheritance.construct(this, "create2", .{ hashMap, Inheritance.cast(?*HttpServletRequest, pageContext.?.getRequest()) });
        Inheritance.bindOverrides(this);
    }
    

    // Java overloaded constructor with the same parameter count: Zig needs a different name
    pub fn create2__HashMap_HttpServletRequest(hashMap: ?*HashMap, httpServletRequest: ?*HttpServletRequest) *Self {
        const this = allocator.create(Self) catch unreachable;
        this.* = .{};
        Inheritance.setDynamic(this);
        this.jinit2__HashMap_HttpServletRequest(hashMap, httpServletRequest);
        return this;
    }

    pub fn jinit2__HashMap_HttpServletRequest(this: *Self, hashMap: ?*HashMap, httpServletRequest: ?*HttpServletRequest) void {
        _ = &this;
        Inheritance.construct(&this.base, "create", .{});
        this.initFields();
        this.weblisketSession = Inheritance.callStatic(WeblisketSession, "create2", .{ hashMap, httpServletRequest });
        _ = this.getFormData();
        if (Inheritance.call((jclinit_N66716: { Inheritance.clinit(LogConfigTypes); break :jclinit_N66716 Inheritance.Declaring(LogConfigTypes, "LOGGING").LOGGING; }).?, "contains", .{ Inheritance.fieldPointer(LogConfigTypeFactory.getInstance().?, "AUTHENTICATION").* })) {
            _ = Inheritance.call(this.logUtil.?, "putF", .{ this.outputSessionInfo(), this, Inheritance.fieldPointer(Inheritance.fieldPointer(this, "commonStrings").*.?, "CONSTRUCTOR").* });
        }
        Inheritance.bindOverrides(this);
    }
    

    // throws Exception
    pub fn getFormData(self: *Self) void {
        self.authenticated = Inheritance.upcast(@TypeOf(self.authenticated), self.weblisketSession.?.getAuthentication());
        self.sessionUserName = Inheritance.upcast(@TypeOf(self.sessionUserName), self.weblisketSession.?.getUserName());
        self.role = Inheritance.upcast(@TypeOf(self.role), self.weblisketSession.?.getRole());
        self.attemptsInteger = Inheritance.upcast(@TypeOf(self.attemptsInteger), self.weblisketSession.?.getAttempts());
        self.timeout = Inheritance.upcast(@TypeOf(self.timeout), self.weblisketSession.?.getTimeout());
    }
    

    // throws Exception
    pub fn invalidateSession(self: *Self) ?*Integer {
        { // try
            _ = self.weblisketSession.?.clear();
            return Inheritance.callStatic(Integer, "create1", .{ (jclinit_N67175: { Inheritance.clinit(TagSupport); break :jclinit_N67175 Inheritance.Declaring(TagSupport, "EVAL_BODY_INCLUDE").EVAL_BODY_INCLUDE; }) });
        }
        // catch (Exception e):
//             if (Inheritance.call((jclinit_N67220: { Inheritance.clinit(LogConfigTypes); break :jclinit_N67220 Inheritance.Declaring(LogConfigTypes, "LOGGING").LOGGING; }).?, "contains", .{ Inheritance.fieldPointer(LogConfigTypeFactory.getInstance().?, "AUTHENTICATIONERROR").* })) {
//                 _ = Inheritance.call(self.logUtil.?, "put", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "EXCEPTION").*, self, String.literal("invalidateSession()"), e });
//             }
//             return null;
    }
    

    pub fn isSessionOld(self: *Self) ?*Boolean {
        if (!Object.isNull(self.role)) {
            const timeCreated: i64 = self.weblisketSession.?.getCreationTime();
            const sessionTimout: i64 = self.role.?.getSessionTimeout();
            const calendar: ?*Calendar = Inheritance.upcast(?*Calendar, Calendar.getInstance());
            const timeFirst: i64 = Inheritance.arithmetic(.subtract, calendar.?.getTimeInMillis(), sessionTimout);
            if (timeFirst > timeCreated) {
                if (Inheritance.call((jclinit_N67753: { Inheritance.clinit(LogConfigTypes); break :jclinit_N67753 Inheritance.Declaring(LogConfigTypes, "LOGGING").LOGGING; }).?, "contains", .{ Inheritance.fieldPointer(LogConfigTypeFactory.getInstance().?, "AUTHENTICATION").* })) {
                    const stringBuffer: ?*StringMaker = StringMaker.create();
                    _ = Inheritance.call(stringBuffer.?, "append", .{ String.literal("Session Is Old - Timeout: ") });
                    _ = Inheritance.call(stringBuffer.?, "appendlong", .{ sessionTimout });
                    _ = Inheritance.call(stringBuffer.?, "append", .{ String.literal(" Eval: ") });
                    _ = Inheritance.call(stringBuffer.?, "appendlong", .{ timeFirst });
                    _ = Inheritance.call(stringBuffer.?, "append", .{ String.literal(" > ") });
                    _ = Inheritance.call(stringBuffer.?, "appendlong", .{ timeCreated });
                    _ = Inheritance.call(self.logUtil.?, "putF", .{ Object.toString(Object.of(stringBuffer)), self, String.literal("isSessionOld()") });
                }
                return Inheritance.upcast(?*Boolean, Inheritance.upcast(?*Boolean, (jclinit_N68070: { Inheritance.clinit(Boolean); break :jclinit_N68070 Inheritance.Declaring(Boolean, "TRUE").TRUE; })));
            }
        } else {
            if (Inheritance.call((jclinit_N67439: { Inheritance.clinit(LogConfigTypes); break :jclinit_N67439 Inheritance.Declaring(LogConfigTypes, "LOGGING").LOGGING; }).?, "contains", .{ Inheritance.fieldPointer(LogConfigTypeFactory.getInstance().?, "AUTHENTICATION").* })) {
                _ = Inheritance.call(self.logUtil.?, "putF", .{ String.literal("Role Is Not In Session"), self, String.literal("isSessionOld()") });
            }
        }
        return Inheritance.upcast(?*Boolean, self.isRarelyUsedSession());
    }
    

    pub fn isRarelyUsedSession(self: *Self) ?*Boolean {
        if (!Object.isNull(self.role)) {
            const timeCreated: i64 = self.weblisketSession.?.getCreationTime(); _ = timeCreated;
            const lastAccess: i64 = self.weblisketSession.?.getLastAccessedTime();
            const inactivityAllowed: i64 = self.role.?.getSessionInactivityTimeout();
            const calendar: ?*Calendar = Inheritance.upcast(?*Calendar, Calendar.getInstance());
            const timeFirst: i64 = Inheritance.arithmetic(.subtract, calendar.?.getTimeInMillis(), lastAccess);
            if (Inheritance.call((jclinit_N68502: { Inheritance.clinit(LogConfigTypes); break :jclinit_N68502 Inheritance.Declaring(LogConfigTypes, "LOGGING").LOGGING; }).?, "contains", .{ Inheritance.fieldPointer(LogConfigTypeFactory.getInstance().?, "AUTHENTICATION").* })) {
                const stringBuffer: ?*StringMaker = StringMaker.create();
                _ = Inheritance.call(stringBuffer.?, "append", .{ String.literal("Session Is Rarely Used - Timeout: ") });
                _ = Inheritance.call(stringBuffer.?, "appendlong", .{ lastAccess });
                _ = Inheritance.call(stringBuffer.?, "append", .{ String.literal(" Eval: ") });
                _ = Inheritance.call(stringBuffer.?, "appendlong", .{ timeFirst });
                _ = Inheritance.call(stringBuffer.?, "append", .{ String.literal(" > ") });
                _ = Inheritance.call(stringBuffer.?, "appendlong", .{ inactivityAllowed });
                _ = Inheritance.call(self.logUtil.?, "putF", .{ Object.toString(Object.of(stringBuffer)), self, String.literal("isRarelyUsedSession()") });
            }
        } else {
            if (Inheritance.call((jclinit_N68175: { Inheritance.clinit(LogConfigTypes); break :jclinit_N68175 Inheritance.Declaring(LogConfigTypes, "LOGGING").LOGGING; }).?, "contains", .{ Inheritance.fieldPointer(LogConfigTypeFactory.getInstance().?, "AUTHENTICATION").* })) {
                _ = Inheritance.call(self.logUtil.?, "putF", .{ String.literal("Role Is Not In Session"), self, String.literal("isRarelyUsedSession()") });
            }
        }
        return Inheritance.upcast(?*Boolean, Inheritance.upcast(?*Boolean, (jclinit_N68826: { Inheritance.clinit(Boolean); break :jclinit_N68826 Inheritance.Declaring(Boolean, "FALSE").FALSE; })));
    }
    

    pub fn validRole(self: *Self) ?*String {
        _ = &self;
        { // try
            const stringBuffer: ?*StringMaker = StringMaker.create();
            _ = Inheritance.call(stringBuffer.?, "append", .{ String.literal("Trying New login<p/>") });
            return Inheritance.upcast(?*String, Object.toString(Object.of(stringBuffer)));
        }
        // catch (Exception e):
//             const @"error": ?*String = String.literal("Failed to set valid role"); _ = @"error";
//             if (Inheritance.call((jclinit_N69024: { Inheritance.clinit(LogConfigTypes); break :jclinit_N69024 Inheritance.Declaring(LogConfigTypes, "LOGGING").LOGGING; }).?, "contains", .{ Inheritance.fieldPointer(LogConfigTypeFactory.getInstance().?, "AUTHENTICATIONERROR").* })) {
//                 _ = Inheritance.call(self.logUtil.?, "put", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "EXCEPTION").*, self, String.literal("validRole()"), e });
//             }
//             return Inheritance.upcast(?*String, @"error");
    }
    

    pub fn invalidRole(self: *Self) ?*String {
        { // try
            _ = Inheritance.call(self.weblisketSession.?, "setAuthenticated", .{ false });
            const stringBuffer: ?*StringMaker = StringMaker.create();
            _ = Inheritance.call(stringBuffer.?, "append", .{ String.literal("Sorry your username and password is invalid on this page. ") });
            _ = Inheritance.call(stringBuffer.?, "append", .{ String.literal("Trying New login<p/>") });
            return Inheritance.upcast(?*String, Object.toString(Object.of(stringBuffer)));
        }
        // catch (Exception e):
//             const @"error": ?*String = String.literal("Failed to set role invalid"); _ = @"error";
//             if (Inheritance.call((jclinit_N69404: { Inheritance.clinit(LogConfigTypes); break :jclinit_N69404 Inheritance.Declaring(LogConfigTypes, "LOGGING").LOGGING; }).?, "contains", .{ Inheritance.fieldPointer(LogConfigTypeFactory.getInstance().?, "AUTHENTICATIONERROR").* })) {
//                 _ = Inheritance.call(self.logUtil.?, "put", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "EXCEPTION").*, self, String.literal("invalidRole()"), e });
//             }
//             return Inheritance.upcast(?*String, @"error");
    }
    

    // throws Exception
    pub fn isAuthenticated(self: *Self) bool {
        if (Inheritance.call(BooleanUtil.getInstance().?, "getFromString", .{ self.authenticated })) {
            return true;
        } else {
            return false;
        }
    }
    

    pub fn isAuthenticationSessionValid(self: *Self, roles: ?*BasicArrayList) ?*Boolean {
        { // try
            if (!Object.isNull(self.role)) {
                if (self.isAuthenticated()) {
                    if (!Object.isNull(self.sessionUserName)) {
                        const basicUserRole: ?*BasicUserRole = Inheritance.upcast(?*BasicUserRole, self.role.?.getBasicUserRole());
                        const basicUserRoleArray: []?Object = roles.?.toArray();
                        const size: i32 = @as(i32, @intCast(basicUserRoleArray.len));
                        {
                            var index: i32 = 0;
                            while (index < size) : (index += 1) {
                            const mustBeOfRole: ?*BasicUserRole = Inheritance.upcast(?*BasicUserRole, Inheritance.cast(?*BasicUserRole, basicUserRoleArray[@intCast(index)]));
                            if (Object.equals(Object.of(basicUserRole), mustBeOfRole)) {
                                if (Object.equals(Object.of(basicUserRole), Inheritance.fieldPointer(UserRoleFactory.getInstance().?, "CUSTOMER").*)) {
                                    const userEntityInterface: ?*UserEntityInterface = Inheritance.upcast(?*UserEntityInterface, UserEntityFactory.getInstance());
                                    const userInterface: ?*UserInterface = Inheritance.upcast(?*UserInterface, Inheritance.call(userEntityInterface.?, "getUser", .{ self.sessionUserName }));
                                    if (!Inheritance.receiverOf(Inheritance.receiver(userInterface.?, "isSessionValid").isSessionValid().?, "booleanValue").booleanValue()) {
                                        return Inheritance.upcast(?*Boolean, Inheritance.upcast(?*Boolean, (jclinit_N70316: { Inheritance.clinit(Boolean); break :jclinit_N70316 Inheritance.Declaring(Boolean, "FALSE").FALSE; })));
                                    }
                                }
                                return Inheritance.upcast(?*Boolean, Inheritance.upcast(?*Boolean, (jclinit_N70342: { Inheritance.clinit(Boolean); break :jclinit_N70342 Inheritance.Declaring(Boolean, "TRUE").TRUE; })));
                            }
                            }
                        }
                    }
                    return Inheritance.upcast(?*Boolean, Inheritance.upcast(?*Boolean, (jclinit_N70438: { Inheritance.clinit(Boolean); break :jclinit_N70438 Inheritance.Declaring(Boolean, "FALSE").FALSE; })));
                }
            } else {
                if (Inheritance.call((jclinit_N69734: { Inheritance.clinit(LogConfigTypes); break :jclinit_N69734 Inheritance.Declaring(LogConfigTypes, "LOGGING").LOGGING; }).?, "contains", .{ Inheritance.fieldPointer(LogConfigTypeFactory.getInstance().?, "AUTHENTICATION").* })) {
                    _ = Inheritance.call(self.logUtil.?, "putF", .{ String.literal("Role Is Not In Session"), self, String.literal("isAuthenticationSessionValid()") });
                }
            }
            return Inheritance.upcast(?*Boolean, Inheritance.upcast(?*Boolean, (jclinit_N70464: { Inheritance.clinit(Boolean); break :jclinit_N70464 Inheritance.Declaring(Boolean, "FALSE").FALSE; })));
        }
        // catch (Exception e):
//             if (Inheritance.call((jclinit_N70503: { Inheritance.clinit(LogConfigTypes); break :jclinit_N70503 Inheritance.Declaring(LogConfigTypes, "LOGGING").LOGGING; }).?, "contains", .{ Inheritance.fieldPointer(LogConfigTypeFactory.getInstance().?, "AUTHENTICATIONERROR").* })) {
//                 _ = Inheritance.call(self.logUtil.?, "put", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "EXCEPTION").*, self, String.literal("isAuthenticatedSessionValid()"), e });
//             }
//             return Inheritance.upcast(?*Boolean, Inheritance.upcast(?*Boolean, (jclinit_N70618: { Inheritance.clinit(Boolean); break :jclinit_N70618 Inheritance.Declaring(Boolean, "FALSE").FALSE; })));
    }
    

    pub fn nextAttempt(self: *Self) void {
        if (!Object.isNull(self.attemptsInteger) and Inheritance.arithmetic(.greater, self.attemptsInteger.?.intValue(), 0)) {
            _ = Inheritance.call(self.weblisketSession.?, "setAttempts", .{ Inheritance.callStatic(Integer, "create1", .{ self.attemptsInteger.?.intValue() + 1 }) });
        } else {
            _ = Inheritance.call(self.weblisketSession.?, "setAttempts", .{ Inheritance.callStatic(Integer, "create1", .{ 1 }) });
        }
    }
    

    pub fn processIfNewLogin(self: *Self, userName: ?*String, password: ?*String) ?*Boolean {
        { // try
            if (Inheritance.call((jclinit_N70934: { Inheritance.clinit(LogConfigTypes); break :jclinit_N70934 Inheritance.Declaring(LogConfigTypes, "LOGGING").LOGGING; }).?, "contains", .{ Inheritance.fieldPointer(LogConfigTypeFactory.getInstance().?, "AUTHENTICATIONERROR").* })) {
                _ = Inheritance.call(self.logUtil.?, "putF", .{ String.plus(String.literal("Starting: "), userName), self, String.literal("processIfNewLogin()") });
            }
            if (!Object.isNull(userName) and Inheritance.call(userName.?, "compareTo", .{ Inheritance.fieldPointer(StringUtil.getInstance().?, "EMPTY_STRING").* }) != 0 and !Object.isNull(password) and Inheritance.call(password.?, "compareTo", .{ Inheritance.fieldPointer(StringUtil.getInstance().?, "EMPTY_STRING").* }) != 0) {
                var login: ?*String = null;
                const userEntityInterface: ?*UserEntityInterface = Inheritance.upcast(?*UserEntityInterface, UserEntityFactory.getInstance());
                login = Inheritance.upcast(@TypeOf(login), Inheritance.call(userEntityInterface.?, "login", .{ userName, password }));
                if (Inheritance.call(login.?, "compareTo", .{ (jclinit_N71345: { Inheritance.clinit(GLOBALS2); break :jclinit_N71345 Inheritance.Declaring(GLOBALS2, "LOGINSUCCESS").LOGINSUCCESS; }) }) == 0) {
                    const userInterface: ?*UserInterface = Inheritance.upcast(?*UserInterface, Inheritance.call(userEntityInterface.?, "getUser", .{ userName }));
                    if (Inheritance.receiverOf(Inheritance.receiver(userInterface.?, "isSessionValid").isSessionValid().?, "booleanValue").booleanValue()) {
                        _ = Inheritance.call(self.weblisketSession.?, "setAttempts", .{ Inheritance.callStatic(Integer, "create1", .{ 0 }) });
                        return Inheritance.upcast(?*Boolean, Inheritance.upcast(?*Boolean, (jclinit_N71507: { Inheritance.clinit(Boolean); break :jclinit_N71507 Inheritance.Declaring(Boolean, "TRUE").TRUE; })));
                    }
                }
                _ = self.nextAttempt();
                return Inheritance.upcast(?*Boolean, Inheritance.upcast(?*Boolean, (jclinit_N71552: { Inheritance.clinit(Boolean); break :jclinit_N71552 Inheritance.Declaring(Boolean, "FALSE").FALSE; })));
            }
            _ = self.nextAttempt();
            return Inheritance.upcast(?*Boolean, Inheritance.upcast(?*Boolean, (jclinit_N71590: { Inheritance.clinit(Boolean); break :jclinit_N71590 Inheritance.Declaring(Boolean, "FALSE").FALSE; })));
        }
        // catch (Exception e):
//             if (Inheritance.call((jclinit_N71629: { Inheritance.clinit(LogConfigTypes); break :jclinit_N71629 Inheritance.Declaring(LogConfigTypes, "LOGGING").LOGGING; }).?, "contains", .{ Inheritance.fieldPointer(LogConfigTypeFactory.getInstance().?, "AUTHENTICATIONERROR").* })) {
//                 _ = Inheritance.call(self.logUtil.?, "put", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "EXCEPTION").*, self, String.literal("processIfNewLogin()"), e });
//             }
//             return Inheritance.upcast(?*Boolean, Inheritance.upcast(?*Boolean, (jclinit_N71744: { Inheritance.clinit(Boolean); break :jclinit_N71744 Inheritance.Declaring(Boolean, "FALSE").FALSE; })));
    }
    

    pub fn processInvalidation(self: *Self) ?*Boolean {
        { // try
            if (Inheritance.call(BooleanUtil.getInstance().?, "getFromString", .{ self.timeout })) {
                _ = self.invalidateSession();
                return Inheritance.upcast(?*Boolean, Inheritance.upcast(?*Boolean, (jclinit_N71922: { Inheritance.clinit(Boolean); break :jclinit_N71922 Inheritance.Declaring(Boolean, "TRUE").TRUE; })));
            }
            {
                _ = Inheritance.call(self.weblisketSession.?, "setTimeout", .{ Inheritance.fieldPointer(BooleanFactory.getInstance().?, "TRUE_STRING").* });
                return Inheritance.upcast(?*Boolean, Inheritance.upcast(?*Boolean, (jclinit_N72000: { Inheritance.clinit(Boolean); break :jclinit_N72000 Inheritance.Declaring(Boolean, "FALSE").FALSE; })));
            }
        }
        // catch (Exception e):
//             if (Inheritance.call((jclinit_N72041: { Inheritance.clinit(LogConfigTypes); break :jclinit_N72041 Inheritance.Declaring(LogConfigTypes, "LOGGING").LOGGING; }).?, "contains", .{ Inheritance.fieldPointer(LogConfigTypeFactory.getInstance().?, "AUTHENTICATIONERROR").* })) {
//                 _ = Inheritance.call(self.logUtil.?, "put", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "EXCEPTION").*, self, String.literal("processInvalidation()"), e });
//             }
//             return Inheritance.upcast(?*Boolean, Inheritance.upcast(?*Boolean, (jclinit_N72156: { Inheritance.clinit(Boolean); break :jclinit_N72156 Inheritance.Declaring(Boolean, "FALSE").FALSE; })));
    }
    

    pub fn outputSessionInfo(self: *Self) ?*String {
        { // try
            const calendar: ?*Calendar = Inheritance.upcast(?*Calendar, Calendar.getInstance());
            const timeCreated: i64 = self.weblisketSession.?.getCreationTime();
            const stringBuffer: ?*StringMaker = StringMaker.create();
            const lastAccess: i64 = self.weblisketSession.?.getLastAccessedTime();
            _ = Inheritance.call(stringBuffer.?, "append", .{ String.plus(String.plus(String.literal("Time Since Last Access: "), (Inheritance.arithmetic(.subtract, calendar.?.getTimeInMillis(), lastAccess))), String.literal("<br/>\n")) });
            if (!Object.isNull(self.role)) {
                _ = Inheritance.call(stringBuffer.?, "append", .{ String.literal("Auth: ") });
                _ = Inheritance.call(stringBuffer.?, "append", .{ self.authenticated });
                _ = Inheritance.call(stringBuffer.?, "append", .{ String.literal(" UserName: ") });
                _ = Inheritance.call(stringBuffer.?, "append", .{ self.sessionUserName });
                _ = Inheritance.call(stringBuffer.?, "append", .{ String.literal(" Role: ") });
                _ = Inheritance.call(stringBuffer.?, "append", .{ Object.toString(Object.of(self.role)) });
                _ = Inheritance.call(stringBuffer.?, "append", .{ String.literal("<br/>\n") });
                _ = Inheritance.call(stringBuffer.?, "append", .{ String.literal("Time Left: ") });
                _ = Inheritance.call(stringBuffer.?, "appendlong", .{ Inheritance.number(i64, (Inheritance.arithmetic(.subtract, self.role.?.getSessionTimeout(), (Inheritance.arithmetic(.subtract, calendar.?.getTimeInMillis(), timeCreated))))) });
                _ = Inheritance.call(stringBuffer.?, "append", .{ String.literal("<br/>\n") });
                _ = Inheritance.call(stringBuffer.?, "append", .{ String.literal("Inactivity Time Allowed: ") });
                _ = Inheritance.call(stringBuffer.?, "appendlong", .{ Inheritance.number(i64, self.role.?.getSessionTimeout()) });
                _ = Inheritance.call(stringBuffer.?, "append", .{ String.literal("<br/>\n") });
                _ = Inheritance.call(stringBuffer.?, "append", .{ String.literal("Inactivity Time Allowed: ") });
                _ = Inheritance.call(stringBuffer.?, "appendlong", .{ Inheritance.number(i64, self.role.?.getSessionInactivityTimeout()) });
                _ = Inheritance.call(stringBuffer.?, "append", .{ String.literal("<br/>\n") });
            } else {
                _ = Inheritance.call(stringBuffer.?, "append", .{ String.literal("Role Is Not Set<br/>\n") });
            }
            return Inheritance.upcast(?*String, Object.toString(Object.of(stringBuffer)));
        }
        // catch (Exception e):
//             return String.literal("Error");
    }
    

    pub fn getRole(self: *Self) ?*UserRole {
        return Inheritance.upcast(?*UserRole, self.role);
    }
};

