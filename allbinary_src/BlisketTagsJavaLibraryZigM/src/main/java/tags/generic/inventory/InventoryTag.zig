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
// package tags.generic.inventory

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const Method = @import("java/lang/reflect/Method.zig").Method;
// const JspTagException = @import("javax/servlet/jsp/JspTagException.zig").JspTagException;
const AbResponseHandler = @import("org/allbinary/logic/communication/http/request/AbResponseHandler.zig").AbResponseHandler;
const LogUtil = @import("org/allbinary/logic/communication/log/LogUtil.zig").LogUtil;
const LicensingException = @import("org/allbinary/logic/system/security/licensing/LicensingException.zig").LicensingException;
const InventoryHelperFactory = @import("taghelpers/InventoryHelperFactory.zig").InventoryHelperFactory;
const StoreValidationTransformTag = @import("tags/StoreValidationTransformTag.zig").StoreValidationTransformTag;
const GLOBALS2 = @import("org/allbinary/globals/GLOBALS2.zig").GLOBALS2;
const LogConfigTypeFactory = @import("org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory.zig").LogConfigTypeFactory;
const LogConfigTypes = @import("org/allbinary/logic/communication/log/config/type/LogConfigTypes.zig").LogConfigTypes;
const Exception = @import("java/lang/Exception.zig").Exception;
const Class = @import("java/lang/Class.zig").Class;

pub const InventoryTag = struct {
    const Self = @This();
    pub const java_name = "tags.generic.inventory.InventoryTag";
    base: StoreValidationTransformTag = undefined,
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
        Inheritance.construct(&this.base, "create", .{  });
        this.initFields();
        Inheritance.bindOverrides(this);
    }
    

    // throws LicensingException
    pub fn search(self: *Self) void {
        { // try
            const anyType: ?Object = Inheritance.upcast(?Object, Inheritance.call(InventoryHelperFactory.create(), "getInstance", .{ Inheritance.receiver(self, "getPropertiesHashMap").getPropertiesHashMap(), Inheritance.fieldPointer(self, "pageContext").* }));
            const addressHelperClass: ?*anyopaque = Inheritance.upcast(?*anyopaque, @as(?*anyopaque, @ptrCast(@constCast(Object.of(anyType).?.class))));
            const method: ?*Method = Inheritance.upcast(?*Method, @import("java/lang/Class.zig").Class.getMethodOf(addressHelperClass, .{ String.literal("search"), null }));
            const result: ?*String = Inheritance.upcast(?*String, Inheritance.cast(?*String, Inheritance.call(method.?, "invoke", .{ anyType, null })));
            _ = Inheritance.call(Inheritance.receiverOf(Inheritance.fieldPointer(self, "pageContext").*.?, "getOut").getOut().?, "print", .{ result });
        }
        // catch (LicensingException e):
//             std.debug.panic("{any}", .{e});
        // catch (Exception e):
//             const @"error": ?*String = String.literal("Failed to search Inventory by keyword"); _ = @"error";
//             if (Inheritance.call((jclinit_N66364: { Inheritance.clinit(LogConfigTypes); break :jclinit_N66364 Inheritance.Declaring(LogConfigTypes, "LOGGING").LOGGING; }).?, "contains", .{ Inheritance.fieldPointer(LogConfigTypeFactory.getInstance().?, "SQLTAGSERROR").* })) {
//                 _ = Inheritance.call(self.logUtil.?, "put", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "EXCEPTION").*, self, String.literal("search()"), e });
//             }
//             { // try
//                 _ = Inheritance.call(Inheritance.receiverOf(Inheritance.fieldPointer(self, "pageContext").*.?, "getOut").getOut().?, "print", .{ String.plus(@"error", String.literal("<br>")) });
//                 _ = Inheritance.call(Inheritance.receiverOf(Inheritance.fieldPointer(self, "pageContext").*.?, "getOut").getOut().?, "print", .{ String.plus(String.plus(String.literal("Exception: "), e), String.literal("<br>")) });
//             }
//             // catch (Exception e2):
// //                 if (Inheritance.call((jclinit_N66611: { Inheritance.clinit(LogConfigTypes); break :jclinit_N66611 Inheritance.Declaring(LogConfigTypes, "LOGGING").LOGGING; }).?, "contains", .{ Inheritance.fieldPointer(LogConfigTypeFactory.getInstance().?, "LICENSINGERROR").* })) {
// //                     _ = Inheritance.call(self.logUtil.?, "put", .{ String.literal("Exception in Exception Handling"), self, String.literal("search()"), e });
// //                 }
    }
    

    // throws LicensingException
    pub fn viewSummary(self: *Self) void {
        { // try
            const anyType: ?Object = Inheritance.upcast(?Object, Inheritance.call(InventoryHelperFactory.create(), "getInstance", .{ Inheritance.receiver(self, "getPropertiesHashMap").getPropertiesHashMap(), Inheritance.fieldPointer(self, "pageContext").* }));
            const helperClass: ?*anyopaque = Inheritance.upcast(?*anyopaque, @as(?*anyopaque, @ptrCast(@constCast(Object.of(anyType).?.class))));
            const method: ?*Method = Inheritance.upcast(?*Method, @import("java/lang/Class.zig").Class.getMethodOf(helperClass, .{ String.literal("viewSummary"), null }));
            const result: ?*String = Inheritance.upcast(?*String, Inheritance.cast(?*String, Inheritance.call(method.?, "invoke", .{ anyType, null })));
            _ = Inheritance.call(Inheritance.receiverOf(Inheritance.fieldPointer(self, "pageContext").*.?, "getOut").getOut().?, "print", .{ result });
        }
        // catch (LicensingException e):
//             std.debug.panic("{any}", .{e});
        // catch (Exception e):
//             const @"error": ?*String = String.literal("Failed to View Summary"); _ = @"error";
//             if (Inheritance.call((jclinit_N67165: { Inheritance.clinit(LogConfigTypes); break :jclinit_N67165 Inheritance.Declaring(LogConfigTypes, "LOGGING").LOGGING; }).?, "contains", .{ Inheritance.fieldPointer(LogConfigTypeFactory.getInstance().?, "SQLTAGSERROR").* })) {
//                 _ = Inheritance.call(self.logUtil.?, "put", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "EXCEPTION").*, self, String.literal("viewSummary()"), e });
//             }
//             { // try
//                 _ = Inheritance.call(Inheritance.receiverOf(Inheritance.fieldPointer(self, "pageContext").*.?, "getOut").getOut().?, "print", .{ String.plus(@"error", String.literal("<br>")) });
//                 _ = Inheritance.call(Inheritance.receiverOf(Inheritance.fieldPointer(self, "pageContext").*.?, "getOut").getOut().?, "print", .{ String.plus(String.plus(String.literal("Exception: "), e), String.literal("<br>")) });
//             }
//             // catch (Exception e2):
// //                 if (Inheritance.call((jclinit_N67412: { Inheritance.clinit(LogConfigTypes); break :jclinit_N67412 Inheritance.Declaring(LogConfigTypes, "LOGGING").LOGGING; }).?, "contains", .{ Inheritance.fieldPointer(LogConfigTypeFactory.getInstance().?, "LICENSINGERROR").* })) {
// //                     _ = Inheritance.call(self.logUtil.?, "put", .{ String.literal("Exception in Exception Handling"), self, String.literal("viewSummary())"), e });
// //                 }
    }
    

    // throws JspTagException
    pub fn doStartTag(self: *Self) i32 {
        { // try
            if (!Object.isNull(Inheritance.receiver(self, "getCommand").getCommand())) {
                if (Inheritance.call(Inheritance.receiver(self, "getCommand").getCommand().?, "compareTo", .{ (jclinit_N67651: { Inheritance.clinit(GLOBALS2); break :jclinit_N67651 Inheritance.Declaring(GLOBALS2, "SEARCH").SEARCH; }) }) == 0) {
                    _ = Inheritance.call(self, "setName", .{ String.literal("Basic Search Inventory View") });
                    _ = Inheritance.call(self, "setObjectFile", .{ String.literal("views.generic.inventory.AutoSearchValidationInventoryView") });
                    _ = self.search();
                    return Inheritance.Declaring(Self, "EVAL_BODY_INCLUDE").EVAL_BODY_INCLUDE;
                } else if (Inheritance.call(Inheritance.receiver(self, "getCommand").getCommand().?, "compareTo", .{ (jclinit_N67701: { Inheritance.clinit(GLOBALS2); break :jclinit_N67701 Inheritance.Declaring(GLOBALS2, "VIEWSUMMARY").VIEWSUMMARY; }) }) == 0) {
                    _ = Inheritance.call(self, "setName", .{ String.literal("Basic Inventory View") });
                    _ = Inheritance.call(self, "setObjectFile", .{ String.literal("views.generic.inventory.AutoValidationInventoryView") });
                    _ = self.viewSummary();
                    return Inheritance.Declaring(Self, "EVAL_BODY_INCLUDE").EVAL_BODY_INCLUDE;
                } else if (Inheritance.call(Inheritance.receiver(self, "getCommand").getCommand().?, "compareTo", .{ (jclinit_N67751: { Inheritance.clinit(GLOBALS2); break :jclinit_N67751 Inheritance.Declaring(GLOBALS2, "VIEW").VIEW; }) }) == 0) {
                    _ = Inheritance.call(self, "setName", .{ String.literal("Basic Inventory View") });
                    _ = Inheritance.call(self, "setObjectFile", .{ String.literal("views.generic.inventory.AutoValidationInventoryView") });
                    return Inheritance.receiver(&self.base, "doStartTag").doStartTag();
                } else {
                    std.debug.panic("{any}", .{exception: { _ = .{ String.plus(String.literal("No Such View Command: "), Inheritance.receiver(self, "getCommand").getCommand()) }; break :exception error.Exception; }});
                }
            }
            std.debug.panic("{any}", .{exception: { _ = .{ String.literal("Command Null") }; break :exception error.Exception; }});
        }
        // catch (LicensingException e):
//             _ = Inheritance.callStatic(AbResponseHandler, "sendJspTagLicensingRedirect", .{ Inheritance.fieldPointer(self, "pageContext").*, e });
//             return Inheritance.Declaring(Self, "SKIP_BODY").SKIP_BODY;
        // catch (Exception e):
//             _ = Inheritance.callStatic(AbResponseHandler, "sendJspTagRedirect", .{ Inheritance.fieldPointer(self, "pageContext").*, e });
//             return Inheritance.Declaring(Self, "SKIP_BODY").SKIP_BODY;
    }
};

