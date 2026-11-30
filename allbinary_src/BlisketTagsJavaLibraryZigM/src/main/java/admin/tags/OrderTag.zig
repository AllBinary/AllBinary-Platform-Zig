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
// const JspTagException = @import("javax/servlet/jsp/JspTagException.zig").JspTagException;
// const TagSupport = @import("javax/servlet/jsp/tagext/TagSupport.zig").TagSupport;
const OrderHelperFactory = @import("admin/taghelpers/OrderHelperFactory.zig").OrderHelperFactory;
const StoreFrontData = @import("org/allbinary/business/context/modules/storefront/StoreFrontData.zig").StoreFrontData;
const PaymentGatewayData = @import("org/allbinary/business/user/commerce/money/payment/gateway/PaymentGatewayData.zig").PaymentGatewayData;
const StdUtil = @import("org/allbinary/logic/StdUtil.zig").StdUtil;
const AbResponseHandler = @import("org/allbinary/logic/communication/http/request/AbResponseHandler.zig").AbResponseHandler;
const LogUtil = @import("org/allbinary/logic/communication/log/LogUtil.zig").LogUtil;
const LicensingException = @import("org/allbinary/logic/system/security/licensing/LicensingException.zig").LicensingException;
const CustomTagSupport = @import("tags/CustomTagSupport.zig").CustomTagSupport;
const GLOBALS2 = @import("org/allbinary/globals/GLOBALS2.zig").GLOBALS2;
const LogConfigTypeFactory = @import("org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory.zig").LogConfigTypeFactory;
const LogConfigTypes = @import("org/allbinary/logic/communication/log/config/type/LogConfigTypes.zig").LogConfigTypes;
const Boolean = @import("java/lang/Boolean.zig").Boolean;
const Exception = @import("java/lang/Exception.zig").Exception;
const Class = @import("java/lang/Class.zig").Class;

pub const OrderTag = struct {
    const Self = @This();
    pub const java_name = "admin.tags.OrderTag";
    base: CustomTagSupport = undefined,
    logUtil: ?*LogUtil = null,
    command: ?*String = null,
    storeName: ?*String = null,
    propertiesHashMap: ?*HashMap = null,

    fn initFields(this: *Self) void {
        this.logUtil = Inheritance.upcast(?*LogUtil, LogUtil.getInstance());
        this.command = null;
        this.storeName = null;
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
        Inheritance.bindOverrides(this);
    }
    

    pub fn setCommand(self: *Self, command: ?*String) void {
        self.command = command;
    }
    

    pub fn setStoreName(self: *Self, value: ?*String) void {
        self.storeName = value;
    }
    

    // throws LicensingException
    pub fn process(self: *Self) ?*String {
        { // try
            const anyType: ?Object = Inheritance.upcast(?Object, Inheritance.call(OrderHelperFactory.create(), "getInstance", .{ self.propertiesHashMap, Inheritance.fieldPointer(self, "pageContext").* }));
            const helperClass: ?*anyopaque = Inheritance.upcast(?*anyopaque, @as(?*anyopaque, @ptrCast(@constCast(Object.of(anyType).?.class))));
            const method: ?*Method = Inheritance.upcast(?*Method, @import("java/lang/Class.zig").Class.getMethodOf(helperClass, .{ Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "PROCESS").*, null }));
            const result: ?*String = Inheritance.upcast(?*String, Inheritance.cast(?*String, Inheritance.call(method.?, "invoke", .{ anyType, null })));
            return Inheritance.upcast(?*String, result);
        }
        // catch (LicensingException e):
//             std.debug.panic("{any}", .{e});
        // catch (Exception e):
//             const @"error": ?*String = String.literal("Failed to Process Order: "); _ = @"error";
//             if (Inheritance.call((jclinit_N66738: { Inheritance.clinit(LogConfigTypes); break :jclinit_N66738 Inheritance.Declaring(LogConfigTypes, "LOGGING").LOGGING; }).?, "contains", .{ Inheritance.fieldPointer(LogConfigTypeFactory.getInstance().?, "SQLTAGSERROR").* })) {
//                 _ = Inheritance.call(self.logUtil.?, "put", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "EXCEPTION").*, self, Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "PROCESS").*, e });
//             }
//             return Inheritance.upcast(?*String, @"error");
    }
    

    // throws LicensingException
    pub fn setPaymentGateway(self: *Self) ?*Boolean {
        { // try
            const anyType: ?Object = Inheritance.upcast(?Object, Inheritance.call(OrderHelperFactory.create(), "getInstance", .{ self.propertiesHashMap, Inheritance.fieldPointer(self, "pageContext").* }));
            const addressHelperClass: ?*anyopaque = Inheritance.upcast(?*anyopaque, @as(?*anyopaque, @ptrCast(@constCast(Object.of(anyType).?.class))));
            const method: ?*Method = Inheritance.upcast(?*Method, @import("java/lang/Class.zig").Class.getMethodOf(addressHelperClass, .{ String.literal("setPaymentGateway"), null }));
            const result: ?*Boolean = Inheritance.upcast(?*Boolean, Inheritance.cast(?*Boolean, Inheritance.call(method.?, "invoke", .{ anyType, null })));
            return Inheritance.upcast(?*Boolean, result);
        }
        // catch (LicensingException e):
//             std.debug.panic("{any}", .{e});
        // catch (Exception e):
//             const @"error": ?*String = String.literal("Failed to setPaymentGateway for Order"); _ = @"error";
//             if (Inheritance.call((jclinit_N67290: { Inheritance.clinit(LogConfigTypes); break :jclinit_N67290 Inheritance.Declaring(LogConfigTypes, "LOGGING").LOGGING; }).?, "contains", .{ Inheritance.fieldPointer(LogConfigTypeFactory.getInstance().?, "SQLTAGSERROR").* })) {
//                 _ = Inheritance.call(self.logUtil.?, "put", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "EXCEPTION").*, self, String.literal("setPaymentGateway()"), e });
//             }
//             return Inheritance.upcast(?*Boolean, Inheritance.upcast(?*Boolean, (jclinit_N67405: { Inheritance.clinit(Boolean); break :jclinit_N67405 Inheritance.Declaring(Boolean, "FALSE").FALSE; })));
    }
    

    // throws JspTagException
    pub fn doStartTag(self: *Self) i32 {
        { // try
            if (!Object.isNull(self.command)) {
                self.propertiesHashMap = Inheritance.upcast(@TypeOf(self.propertiesHashMap), Inheritance.receiverOf(StdUtil.getInstance().?, "createHashMap").createHashMap());
                _ = Inheritance.call(self.propertiesHashMap.?, "put", .{ Inheritance.fieldPointer(StoreFrontData.getInstance().?, "NAME").*, self.storeName });
                if (Inheritance.call(self.command.?, "compareTo", .{ (jclinit_N67652: { Inheritance.clinit(GLOBALS2); break :jclinit_N67652 Inheritance.Declaring(GLOBALS2, "PROCESS").PROCESS; }) }) == 0) {
                    _ = self.process();
                } else if (Inheritance.call(self.command.?, "compareTo", .{ Object.toString(Object.of((jclinit_N67709: { Inheritance.clinit(PaymentGatewayData); break :jclinit_N67709 Inheritance.Declaring(PaymentGatewayData, "NAME").NAME; }))) }) == 0) {
                    if (Object.same(self.setPaymentGateway(), (jclinit_N67756: { Inheritance.clinit(Boolean); break :jclinit_N67756 Inheritance.Declaring(Boolean, "TRUE").TRUE; }))) {
                        return (jclinit_N67781: { Inheritance.clinit(TagSupport); break :jclinit_N67781 Inheritance.Declaring(TagSupport, "EVAL_BODY_INCLUDE").EVAL_BODY_INCLUDE; });
                    }
                }
            }
            return (jclinit_N67833: { Inheritance.clinit(TagSupport); break :jclinit_N67833 Inheritance.Declaring(TagSupport, "SKIP_BODY").SKIP_BODY; });
        }
        // catch (LicensingException e):
//             _ = Inheritance.callStatic(AbResponseHandler, "sendJspTagLicensingRedirect", .{ Inheritance.fieldPointer(self, "pageContext").*, e });
//             return Inheritance.Declaring(Self, "SKIP_BODY").SKIP_BODY;
        // catch (Exception e):
//             _ = Inheritance.callStatic(AbResponseHandler, "sendJspTagRedirect", .{ Inheritance.fieldPointer(self, "pageContext").*, e });
//             return Inheritance.Declaring(Self, "SKIP_BODY").SKIP_BODY;
    }
};

