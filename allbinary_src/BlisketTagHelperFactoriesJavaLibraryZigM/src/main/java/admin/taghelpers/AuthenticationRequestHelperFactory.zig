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
const HashMap = @import("java/util/HashMap.zig").HashMap;
// const HttpServletRequest = @import("javax/servlet/http/HttpServletRequest.zig").HttpServletRequest;
// const PageContext = @import("javax/servlet/jsp/PageContext.zig").PageContext;
const LogUtil = @import("org/allbinary/logic/communication/log/LogUtil.zig").LogUtil;
const LicensingException = @import("org/allbinary/logic/system/security/licensing/LicensingException.zig").LicensingException;
const LogConfigTypeFactory = @import("org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory.zig").LogConfigTypeFactory;
const LogConfigTypes = @import("org/allbinary/logic/communication/log/config/type/LogConfigTypes.zig").LogConfigTypes;
const AuthenticationRequestHelper = @import("admin/taghelpers/AuthenticationRequestHelper.zig").AuthenticationRequestHelper;
const TagHelperFactory = @import("admin/taghelpers/TagHelperFactory.zig").TagHelperFactory;
const Exception = @import("java/lang/Exception.zig").Exception;

pub const AuthenticationRequestHelperFactory = struct {
    const Self = @This();
    pub const java_name = "admin.taghelpers.AuthenticationRequestHelperFactory";
    base: TagHelperFactory = undefined,
    logUtil: ?*LogUtil = null,

    fn initFields(this: *Self) void {
        this.logUtil = Inheritance.upcast(?*LogUtil, LogUtil.getInstance());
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
        Inheritance.bindOverrides(this);
    }
    

    // throws LicensingException
    pub fn getInstance__HashMap_PageContext(self: *Self, hashMap: ?*HashMap, pageContext: ?*PageContext) ?Object {
        _ = &self;
        { // try
            return Inheritance.upcast(?Object, Inheritance.upcast(?Object, Inheritance.callStatic(AuthenticationRequestHelper, "create2", .{ hashMap, pageContext })));
        }
        // catch (Exception e):
//             if (Inheritance.call((jclinit_N65960: { Inheritance.clinit(LogConfigTypes); break :jclinit_N65960 Inheritance.Declaring(LogConfigTypes, "LOGGING").LOGGING; }).?, "contains", .{ Inheritance.fieldPointer(LogConfigTypeFactory.getInstance().?, "TAGHELPERFACTORYERROR").* })) {
//                 _ = Inheritance.call(self.logUtil.?, "put", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "EXCEPTION").*, self, Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "GET_INSTANCE").*, e });
//             }
//             return null;
    }
    

    // throws LicensingException
    // Java overloaded method with the same parameter count: Zig needs a different name
    pub fn getInstance__HashMap_HttpServletRequest(self: *Self, hashMap: ?*HashMap, httpServletRequest: ?*HttpServletRequest) ?Object {
        _ = &self;
        { // try
            return Inheritance.upcast(?Object, Inheritance.upcast(?Object, Inheritance.callStatic(AuthenticationRequestHelper, "create2", .{ hashMap, httpServletRequest })));
        }
        // catch (Exception e):
//             if (Inheritance.call((jclinit_N66259: { Inheritance.clinit(LogConfigTypes); break :jclinit_N66259 Inheritance.Declaring(LogConfigTypes, "LOGGING").LOGGING; }).?, "contains", .{ Inheritance.fieldPointer(LogConfigTypeFactory.getInstance().?, "TAGHELPERFACTORYERROR").* })) {
//                 _ = Inheritance.call(self.logUtil.?, "put", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "EXCEPTION").*, self, Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "GET_INSTANCE").*, e });
//             }
//             return null;
    }
};

