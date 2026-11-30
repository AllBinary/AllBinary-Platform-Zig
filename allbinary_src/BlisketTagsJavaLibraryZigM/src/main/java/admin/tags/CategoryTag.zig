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
const CategoryHelperFactory = @import("admin/taghelpers/CategoryHelperFactory.zig").CategoryHelperFactory;
const CategoryRequestHelperFactory = @import("admin/taghelpers/CategoryRequestHelperFactory.zig").CategoryRequestHelperFactory;
const CategoryData = @import("org/allbinary/business/category/CategoryData.zig").CategoryData;
const AbResponseHandler = @import("org/allbinary/logic/communication/http/request/AbResponseHandler.zig").AbResponseHandler;
const LogUtil = @import("org/allbinary/logic/communication/log/LogUtil.zig").LogUtil;
const LicensingException = @import("org/allbinary/logic/system/security/licensing/LicensingException.zig").LicensingException;
const TransformInfoData = @import("org/allbinary/logic/visual/transform/info/TransformInfoData.zig").TransformInfoData;
const LogConfigTypeFactory = @import("org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory.zig").LogConfigTypeFactory;
const LogConfigTypes = @import("org/allbinary/logic/communication/log/config/type/LogConfigTypes.zig").LogConfigTypes;
const TableTag = @import("admin/tags/TableTag.zig").TableTag;
const Exception = @import("java/lang/Exception.zig").Exception;
const Class = @import("java/lang/Class.zig").Class;

pub const CategoryTag = struct {
    const Self = @This();
    pub const java_name = "admin.tags.CategoryTag";
    base: TableTag = undefined,
    logUtil: ?*LogUtil = null,
    xsl: ?*String = null,

    fn initFields(this: *Self) void {
        this.logUtil = Inheritance.upcast(?*LogUtil, LogUtil.getInstance());
        this.xsl = null;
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
        _ = Inheritance.call(this, "setTagHelperFactory", .{ CategoryHelperFactory.create() });
        _ = Inheritance.call(this, "setTagRequestHelperFactory", .{ CategoryRequestHelperFactory.create() });
        Inheritance.bindOverrides(this);
    }
    

    pub fn setXsl(self: *Self, value: ?*String) void {
        self.xsl = value;
    }
    

    // throws LicensingException
    pub fn viewCategory(self: *Self) ?*String {
        { // try
            const anyType: ?Object = Inheritance.upcast(?Object, Inheritance.call(CategoryRequestHelperFactory.create(), "getInstance", .{ Inheritance.receiver(self, "getPropertiesHashMap").getPropertiesHashMap(), Inheritance.fieldPointer(self, "pageContext").* }));
            const helperClass: ?*anyopaque = Inheritance.upcast(?*anyopaque, @as(?*anyopaque, @ptrCast(@constCast(Object.of(anyType).?.class))));
            const method: ?*Method = Inheritance.upcast(?*Method, @import("java/lang/Class.zig").Class.getMethodOf(helperClass, .{ String.literal("viewCategory"), null }));
            const result: ?*String = Inheritance.upcast(?*String, Inheritance.cast(?*String, Inheritance.call(method.?, "invoke", .{ anyType, null })));
            return Inheritance.upcast(?*String, result);
        }
        // catch (LicensingException e):
//             std.debug.panic("{any}", .{e});
        // catch (Exception e):
//             const @"error": ?*String = String.literal("Failed to view a Category"); _ = @"error";
//             if (Inheritance.call((jclinit_N66542: { Inheritance.clinit(LogConfigTypes); break :jclinit_N66542 Inheritance.Declaring(LogConfigTypes, "LOGGING").LOGGING; }).?, "contains", .{ Inheritance.fieldPointer(LogConfigTypeFactory.getInstance().?, "SQLTAGSERROR").* })) {
//                 _ = Inheritance.call(self.logUtil.?, "put", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "EXCEPTION").*, self, String.literal("viewCategory()"), e });
//             }
//             return Inheritance.upcast(?*String, @"error");
    }
    

    // throws LicensingException
    pub fn viewCategories(self: *Self) ?*String {
        { // try
            const anyType: ?Object = Inheritance.upcast(?Object, Inheritance.call(CategoryRequestHelperFactory.create(), "getInstance", .{ Inheritance.receiver(self, "getPropertiesHashMap").getPropertiesHashMap(), Inheritance.fieldPointer(self, "pageContext").* }));
            const helperClass: ?*anyopaque = Inheritance.upcast(?*anyopaque, @as(?*anyopaque, @ptrCast(@constCast(Object.of(anyType).?.class))));
            const method: ?*Method = Inheritance.upcast(?*Method, @import("java/lang/Class.zig").Class.getMethodOf(helperClass, .{ String.literal("viewCategories"), null }));
            const result: ?*String = Inheritance.upcast(?*String, Inheritance.cast(?*String, Inheritance.call(method.?, "invoke", .{ anyType, null })));
            return Inheritance.upcast(?*String, result);
        }
        // catch (LicensingException e):
//             std.debug.panic("{any}", .{e});
        // catch (Exception e):
//             const @"error": ?*String = String.literal("Failed to view a Categories"); _ = @"error";
//             if (Inheritance.call((jclinit_N67079: { Inheritance.clinit(LogConfigTypes); break :jclinit_N67079 Inheritance.Declaring(LogConfigTypes, "LOGGING").LOGGING; }).?, "contains", .{ Inheritance.fieldPointer(LogConfigTypeFactory.getInstance().?, "SQLTAGSERROR").* })) {
//                 _ = Inheritance.call(self.logUtil.?, "put", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "EXCEPTION").*, self, String.literal("viewCategories()"), e });
//             }
//             return Inheritance.upcast(?*String, @"error");
    }
    

    // throws JspTagException
    pub fn doStartTag(self: *Self) i32 {
        { // try
            if (Inheritance.receiver(self, "isEnabled").isEnabled()) {
                if (!Object.isNull(Inheritance.receiver(self, "getCommand").getCommand())) {
                    _ = Inheritance.call(Inheritance.receiver(self, "getPropertiesHashMap").getPropertiesHashMap().?, "put", .{ Inheritance.fieldPointer(TransformInfoData.getInstance().?, "TEMPLATEFILENAME").*, self.xsl });
                    if (Inheritance.call(Inheritance.receiver(self, "getCommand").getCommand().?, "compareTo", .{ Inheritance.fieldPointer(CategoryData.getInstance().?, "VIEW").* }) == 0) {
                        const output: ?*String = Inheritance.upcast(?*String, self.viewCategory());
                        if (Inheritance.call((jclinit_N67719: { Inheritance.clinit(LogConfigTypes); break :jclinit_N67719 Inheritance.Declaring(LogConfigTypes, "LOGGING").LOGGING; }).?, "contains", .{ Inheritance.fieldPointer(LogConfigTypeFactory.getInstance().?, "JSPTAGEXTRAOUTPUT").* })) {
                            _ = Inheritance.call(Inheritance.receiverOf(Inheritance.fieldPointer(self, "pageContext").*.?, "getOut").getOut().?, "print", .{ output });
                        }
                    } else if (Inheritance.call(Inheritance.receiver(self, "getCommand").getCommand().?, "compareTo", .{ Inheritance.fieldPointer(CategoryData.getInstance().?, "VIEW").* }) == 0) {
                        const output: ?*String = Inheritance.upcast(?*String, self.viewCategories());
                        if (Inheritance.call((jclinit_N67572: { Inheritance.clinit(LogConfigTypes); break :jclinit_N67572 Inheritance.Declaring(LogConfigTypes, "LOGGING").LOGGING; }).?, "contains", .{ Inheritance.fieldPointer(LogConfigTypeFactory.getInstance().?, "JSPTAGEXTRAOUTPUT").* })) {
                            _ = Inheritance.call(Inheritance.receiverOf(Inheritance.fieldPointer(self, "pageContext").*.?, "getOut").getOut().?, "print", .{ output });
                        }
                    } else {
                        return Inheritance.receiver(&self.base, "doStartTag").doStartTag();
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

