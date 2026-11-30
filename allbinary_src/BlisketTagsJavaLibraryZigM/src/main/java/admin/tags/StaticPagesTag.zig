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
const StaticPagesHelperFactory = @import("admin/taghelpers/StaticPagesHelperFactory.zig").StaticPagesHelperFactory;
const StaticPagesRequestHelperFactory = @import("admin/taghelpers/StaticPagesRequestHelperFactory.zig").StaticPagesRequestHelperFactory;
const AbResponseHandler = @import("org/allbinary/logic/communication/http/request/AbResponseHandler.zig").AbResponseHandler;
const LogUtil = @import("org/allbinary/logic/communication/log/LogUtil.zig").LogUtil;
const SearchData = @import("org/allbinary/logic/control/search/SearchData.zig").SearchData;
const LicensingException = @import("org/allbinary/logic/system/security/licensing/LicensingException.zig").LicensingException;
const TransformInfoData = @import("org/allbinary/logic/visual/transform/info/TransformInfoData.zig").TransformInfoData;
const LogConfigTypeFactory = @import("org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory.zig").LogConfigTypeFactory;
const LogConfigTypes = @import("org/allbinary/logic/communication/log/config/type/LogConfigTypes.zig").LogConfigTypes;
const TableTag = @import("admin/tags/TableTag.zig").TableTag;
const Exception = @import("java/lang/Exception.zig").Exception;
const Class = @import("java/lang/Class.zig").Class;

pub const StaticPagesTag = struct {
    const Self = @This();
    pub const java_name = "admin.tags.StaticPagesTag";
    base: TableTag = undefined,
    logUtil: ?*LogUtil = null,
    xslFile: ?*String = null,

    fn initFields(this: *Self) void {
        this.logUtil = Inheritance.upcast(?*LogUtil, LogUtil.getInstance());
        this.xslFile = null;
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
        _ = Inheritance.call(this, "setTagHelperFactory", .{ StaticPagesHelperFactory.create() });
        _ = Inheritance.call(this, "setTagRequestHelperFactory", .{ StaticPagesRequestHelperFactory.create() });
        Inheritance.bindOverrides(this);
    }
    

    pub fn setXsl(self: *Self, value: ?*String) void {
        self.xslFile = value;
    }
    

    // throws LicensingException
    pub fn generateStaticPages(self: *Self) ?*String {
        { // try
            const anyType: ?Object = Inheritance.upcast(?Object, Inheritance.call(StaticPagesRequestHelperFactory.create(), "getInstance", .{ Inheritance.receiver(self, "getPropertiesHashMap").getPropertiesHashMap(), Inheritance.fieldPointer(self, "pageContext").* }));
            const helperClass: ?*anyopaque = Inheritance.upcast(?*anyopaque, @as(?*anyopaque, @ptrCast(@constCast(Object.of(anyType).?.class))));
            const method: ?*Method = Inheritance.upcast(?*Method, @import("java/lang/Class.zig").Class.getMethodOf(helperClass, .{ String.literal("generateStaticPages"), null }));
            const result: ?*String = Inheritance.upcast(?*String, Inheritance.cast(?*String, Inheritance.call(method.?, "invoke", .{ anyType, null })));
            return Inheritance.upcast(?*String, result);
        }
        // catch (LicensingException e):
//             std.debug.panic("{any}", .{e});
        // catch (Exception e):
//             const @"error": ?*String = String.literal("Failed to generate staticpages table"); _ = @"error";
//             if (Inheritance.call((jclinit_N66551: { Inheritance.clinit(LogConfigTypes); break :jclinit_N66551 Inheritance.Declaring(LogConfigTypes, "LOGGING").LOGGING; }).?, "contains", .{ Inheritance.fieldPointer(LogConfigTypeFactory.getInstance().?, "SQLTAGSERROR").* })) {
//                 _ = Inheritance.call(self.logUtil.?, "put", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "EXCEPTION").*, self, String.literal("generateStaticPages()"), e });
//             }
//             return Inheritance.upcast(?*String, @"error");
    }
    

    // throws LicensingException
    pub fn makePublic(self: *Self) ?*String {
        { // try
            const anyType: ?Object = Inheritance.upcast(?Object, Inheritance.call(StaticPagesRequestHelperFactory.create(), "getInstance", .{ Inheritance.receiver(self, "getPropertiesHashMap").getPropertiesHashMap(), Inheritance.fieldPointer(self, "pageContext").* }));
            const helperClass: ?*anyopaque = Inheritance.upcast(?*anyopaque, @as(?*anyopaque, @ptrCast(@constCast(Object.of(anyType).?.class))));
            const method: ?*Method = Inheritance.upcast(?*Method, @import("java/lang/Class.zig").Class.getMethodOf(helperClass, .{ String.literal("makePublic"), null }));
            const result: ?*String = Inheritance.upcast(?*String, Inheritance.cast(?*String, Inheritance.call(method.?, "invoke", .{ anyType, null })));
            return Inheritance.upcast(?*String, result);
        }
        // catch (LicensingException e):
//             std.debug.panic("{any}", .{e});
        // catch (Exception e):
//             const @"error": ?*String = String.literal("Failed to makePublic"); _ = @"error";
//             if (Inheritance.call((jclinit_N67088: { Inheritance.clinit(LogConfigTypes); break :jclinit_N67088 Inheritance.Declaring(LogConfigTypes, "LOGGING").LOGGING; }).?, "contains", .{ Inheritance.fieldPointer(LogConfigTypeFactory.getInstance().?, "SQLTAGSERROR").* })) {
//                 _ = Inheritance.call(self.logUtil.?, "put", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "EXCEPTION").*, self, String.literal("makePublic()"), e });
//             }
//             return Inheritance.upcast(?*String, @"error");
    }
    

    // throws JspTagException
    pub fn doStartTag(self: *Self) i32 {
        { // try
            if (Inheritance.receiver(self, "isEnabled").isEnabled()) {
                if (!Object.isNull(Inheritance.receiver(self, "getCommand").getCommand())) {
                    if (Inheritance.call(Inheritance.receiver(self, "getCommand").getCommand().?, "compareTo", .{ (jclinit_N67356: { Inheritance.clinit(SearchData); break :jclinit_N67356 Inheritance.Declaring(SearchData, "GENERATESTATICPAGES").GENERATESTATICPAGES; }) }) == 0) {
                        _ = Inheritance.call(Inheritance.receiver(self, "getPropertiesHashMap").getPropertiesHashMap().?, "put", .{ Inheritance.fieldPointer(TransformInfoData.getInstance().?, "TEMPLATEFILENAME").*, self.xslFile });
                        const output: ?*String = Inheritance.upcast(?*String, self.generateStaticPages());
                        if (Inheritance.call((jclinit_N67729: { Inheritance.clinit(LogConfigTypes); break :jclinit_N67729 Inheritance.Declaring(LogConfigTypes, "LOGGING").LOGGING; }).?, "contains", .{ Inheritance.fieldPointer(LogConfigTypeFactory.getInstance().?, "JSPTAGEXTRAOUTPUT").* })) {
                            _ = Inheritance.call(Inheritance.receiverOf(Inheritance.fieldPointer(self, "pageContext").*.?, "getOut").getOut().?, "print", .{ output });
                        }
                    } else if (Inheritance.call(Inheritance.receiver(self, "getCommand").getCommand().?, "compareTo", .{ (jclinit_N67406: { Inheritance.clinit(SearchData); break :jclinit_N67406 Inheritance.Declaring(SearchData, "MAKEPUBLIC").MAKEPUBLIC; }) }) == 0) {
                        const output: ?*String = Inheritance.upcast(?*String, self.makePublic());
                        if (Inheritance.call((jclinit_N67511: { Inheritance.clinit(LogConfigTypes); break :jclinit_N67511 Inheritance.Declaring(LogConfigTypes, "LOGGING").LOGGING; }).?, "contains", .{ Inheritance.fieldPointer(LogConfigTypeFactory.getInstance().?, "JSPTAGEXTRAOUTPUT").* })) {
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

