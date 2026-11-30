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
// const JspTagException = @import("javax/servlet/jsp/JspTagException.zig").JspTagException;
const PaymentGatewayHelperFactory = @import("admin/taghelpers/PaymentGatewayHelperFactory.zig").PaymentGatewayHelperFactory;
const AbResponseHandler = @import("org/allbinary/logic/communication/http/request/AbResponseHandler.zig").AbResponseHandler;
const LogUtil = @import("org/allbinary/logic/communication/log/LogUtil.zig").LogUtil;
const LicensingException = @import("org/allbinary/logic/system/security/licensing/LicensingException.zig").LicensingException;
const GLOBALS2 = @import("org/allbinary/globals/GLOBALS2.zig").GLOBALS2;
const LogConfigTypeFactory = @import("org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory.zig").LogConfigTypeFactory;
const LogConfigTypes = @import("org/allbinary/logic/communication/log/config/type/LogConfigTypes.zig").LogConfigTypes;
const TableTag = @import("admin/tags/TableTag.zig").TableTag;
const Exception = @import("java/lang/Exception.zig").Exception;
const Class = @import("java/lang/Class.zig").Class;

pub const PaymentGatewayTag = struct {
    const Self = @This();
    pub const java_name = "admin.tags.PaymentGatewayTag";
    base: TableTag = undefined,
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
        _ = Inheritance.call(this, "setTagHelperFactory", .{ PaymentGatewayHelperFactory.create() });
        _ = Inheritance.call(this, "setTagRequestHelperFactory", .{ PaymentGatewayHelperFactory.create() });
        Inheritance.bindOverrides(this);
    }
    

    // throws LicensingException, Exception
    pub fn process(self: *Self) ?*String {
        { // try
            const anyType: ?Object = Inheritance.upcast(?Object, Inheritance.call(PaymentGatewayHelperFactory.create(), "getInstance", .{ Inheritance.receiver(self, "getPropertiesHashMap").getPropertiesHashMap(), Inheritance.fieldPointer(self, "pageContext").* }));
            const helperClass: ?*anyopaque = Inheritance.upcast(?*anyopaque, @as(?*anyopaque, @ptrCast(@constCast(Object.of(anyType).?.class))));
            const method: ?*Method = Inheritance.upcast(?*Method, @import("java/lang/Class.zig").Class.getMethodOf(helperClass, .{ Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "PROCESS").*, null }));
            const result: ?*String = Inheritance.upcast(?*String, Inheritance.cast(?*String, Inheritance.call(method.?, "invoke", .{ anyType, null })));
            return Inheritance.upcast(?*String, result);
        }
        // catch (LicensingException e):
//             _ = Inheritance.call(self.logUtil.?, "put", .{ String.literal("LicensingException"), self, Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "PROCESS").*, e });
//             std.debug.panic("{any}", .{e});
        // catch (Exception e):
//             if (Inheritance.call((jclinit_N66415: { Inheritance.clinit(LogConfigTypes); break :jclinit_N66415 Inheritance.Declaring(LogConfigTypes, "LOGGING").LOGGING; }).?, "contains", .{ Inheritance.fieldPointer(LogConfigTypeFactory.getInstance().?, "SQLTAGSERROR").* })) {
//                 _ = Inheritance.call(self.logUtil.?, "put", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "EXCEPTION").*, self, Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "PROCESS").*, e });
//             }
//             std.debug.panic("{any}", .{e});
    }
    

    // throws JspTagException
    pub fn doStartTag(self: *Self) i32 {
        { // try
            if (Inheritance.receiver(self, "isEnabled").isEnabled()) {
                if (Inheritance.call(Inheritance.receiver(self, "getCommand").getCommand().?, "compareTo", .{ (jclinit_N66687: { Inheritance.clinit(GLOBALS2); break :jclinit_N66687 Inheritance.Declaring(GLOBALS2, "AUTHORIZEORDEREVALBODYONERROR").AUTHORIZEORDEREVALBODYONERROR; }) }) == 0 or Inheritance.call(Inheritance.receiver(self, "getCommand").getCommand().?, "compareTo", .{ (jclinit_N66734: { Inheritance.clinit(GLOBALS2); break :jclinit_N66734 Inheritance.Declaring(GLOBALS2, "AUTHORIZEORDERANDEVALBODY").AUTHORIZEORDERANDEVALBODY; }) }) == 0 or Inheritance.call(Inheritance.receiver(self, "getCommand").getCommand().?, "compareTo", .{ (jclinit_N66782: { Inheritance.clinit(GLOBALS2); break :jclinit_N66782 Inheritance.Declaring(GLOBALS2, "AUTHORIZEFORMEVALBODYONERROR").AUTHORIZEFORMEVALBODYONERROR; }) }) == 0) {
                    const output: ?*String = Inheritance.upcast(?*String, self.process());
                    {
                        _ = Inheritance.call(Inheritance.receiverOf(Inheritance.fieldPointer(self, "pageContext").*.?, "getOut").getOut().?, "print", .{ String.plus(output, String.literal("<br />")) });
                    }
                    if (Inheritance.call(Inheritance.receiver(self, "getCommand").getCommand().?, "compareTo", .{ (jclinit_N66964: { Inheritance.clinit(GLOBALS2); break :jclinit_N66964 Inheritance.Declaring(GLOBALS2, "AUTHORIZEORDEREVALBODYONERROR").AUTHORIZEORDEREVALBODYONERROR; }) }) == 0) {
                        return Inheritance.fieldPointer(self, "SKIP_BODY").*;
                    } else {
                        return Inheritance.fieldPointer(self, "EVAL_BODY_INCLUDE").*;
                    }
                } else {
                    return Inheritance.receiver(&self.base, "doStartTag").doStartTag();
                }
            }
            return Inheritance.Declaring(Self, "SKIP_BODY").SKIP_BODY;
        }
        // catch (Exception e):
//             _ = Inheritance.callStatic(AbResponseHandler, "sendJspTagRedirect", .{ Inheritance.fieldPointer(self, "pageContext").*, e });
//             return Inheritance.Declaring(Self, "SKIP_BODY").SKIP_BODY;
    }
};

