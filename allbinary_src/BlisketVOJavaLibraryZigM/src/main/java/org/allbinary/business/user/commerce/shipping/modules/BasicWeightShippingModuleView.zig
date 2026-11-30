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
// package org.allbinary.business.user.commerce.shipping.modules

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const ShippingMethodData = @import("org/allbinary/business/user/commerce/shipping/ShippingMethodData.zig").ShippingMethodData;
const DomNodeInterface = @import("org/allbinary/data/tree/dom/DomNodeInterface.zig").DomNodeInterface;
const ModDomHelper = @import("org/allbinary/data/tree/dom/ModDomHelper.zig").ModDomHelper;
const DomDocumentHelper = @import("org/allbinary/data/tree/dom/document/DomDocumentHelper.zig").DomDocumentHelper;
const LogUtil = @import("org/allbinary/logic/communication/log/LogUtil.zig").LogUtil;
const Document = @import("org/w3c/dom/Document.zig").Document;
const Node = @import("org/w3c/dom/Node.zig").Node;
const LogConfigTypeFactory = @import("org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory.zig").LogConfigTypeFactory;
const LogConfigTypes = @import("org/allbinary/logic/communication/log/config/type/LogConfigTypes.zig").LogConfigTypes;
const BasicWeightShippingModule = @import("org/allbinary/business/user/commerce/shipping/modules/BasicWeightShippingModule.zig").BasicWeightShippingModule;
const Boolean = @import("java/lang/Boolean.zig").Boolean;
const Exception = @import("java/lang/Exception.zig").Exception;

pub const BasicWeightShippingModuleView = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.business.user.commerce.shipping.modules.BasicWeightShippingModuleView";
    base: BasicWeightShippingModule = undefined,
    logUtil: ?*LogUtil = null,
    // Implements DomNodeInterface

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
    

    pub fn isValid(self: *Self) ?*Boolean {
        _ = &self;
        return null;
    }
    

    pub fn toValidationInfoDoc(self: *Self) ?*Document {
        _ = &self;
        return null;
    }
    

    pub fn toValidationInfoNode(self: *Self, document: ?*Document) ?*Node {
        _ = document;
        _ = &self;
        return null;
    }
    

    pub fn validationInfo(self: *Self) ?*String {
        _ = &self;
        return null;
    }
    

    pub fn toXmlNode(self: *Self, document: ?*Document) ?*Node {
        { // try
            const shippingMethodNode: ?*Node = Inheritance.upcast(?*Node, Inheritance.call(document.?, "createElement", .{ (jclinit_N66225: { Inheritance.clinit(ShippingMethodData); break :jclinit_N66225 Inheritance.Declaring(ShippingMethodData, "NAME").NAME; }) }));
            _ = Inheritance.call(shippingMethodNode.?, "appendChild", .{ Inheritance.callStatic(ModDomHelper, "createNameValueNodes", .{ document, (jclinit_N66304: { Inheritance.clinit(ShippingMethodData); break :jclinit_N66304 Inheritance.Declaring(ShippingMethodData, "NAME").NAME; }), Inheritance.receiver(self, "getName").getName() }) });
            _ = Inheritance.call(shippingMethodNode.?, "appendChild", .{ Inheritance.callStatic(ModDomHelper, "createNameValueNodes", .{ document, (jclinit_N66381: { Inheritance.clinit(ShippingMethodData); break :jclinit_N66381 Inheritance.Declaring(ShippingMethodData, "DESCRIPTION").DESCRIPTION; }), Inheritance.receiver(self, "getDescription").getDescription() }) });
            return Inheritance.upcast(?*Node, shippingMethodNode);
        }
        // catch (Exception e):
//             if (Inheritance.call((jclinit_N66447: { Inheritance.clinit(LogConfigTypes); break :jclinit_N66447 Inheritance.Declaring(LogConfigTypes, "LOGGING").LOGGING; }).?, "contains", .{ Inheritance.fieldPointer(LogConfigTypeFactory.getInstance().?, "SQLLOGGING").* })) {
//                 _ = Inheritance.call(self.logUtil.?, "put", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "EXCEPTION").*, self, String.literal("toXmlNode"), e });
//             }
//             return null;
    }
    

    pub fn toXmlDoc(self: *Self) ?*Document {
        _ = &self;
        { // try
            const document: ?*Document = Inheritance.upcast(?*Document, DomDocumentHelper.create_Method());
            return Inheritance.upcast(?*Document, document);
        }
        // catch (Exception e):
//             if (Inheritance.call((jclinit_N66731: { Inheritance.clinit(LogConfigTypes); break :jclinit_N66731 Inheritance.Declaring(LogConfigTypes, "LOGGING").LOGGING; }).?, "contains", .{ Inheritance.fieldPointer(LogConfigTypeFactory.getInstance().?, "SQLLOGGING").* })) {
//                 _ = Inheritance.call(self.logUtil.?, "put", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "EXCEPTION").*, self, String.literal("toXmlDoc"), e });
//             }
//             return null;
    }
    

    pub fn view(self: *Self) ?*String {
        _ = &self;
        { // try
            return Inheritance.upcast(?*String, Inheritance.upcast(?*String, Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "NOT_IMPLEMENTED").*));
        }
        // catch (Exception e):
//             if (Inheritance.call((jclinit_N66956: { Inheritance.clinit(LogConfigTypes); break :jclinit_N66956 Inheritance.Declaring(LogConfigTypes, "LOGGING").LOGGING; }).?, "contains", .{ Inheritance.fieldPointer(LogConfigTypeFactory.getInstance().?, "SQLLOGGING").* })) {
//                 _ = Inheritance.call(self.logUtil.?, "put", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "EXCEPTION").*, self, String.literal("view"), e });
//             }
//             return null;
    }
};

