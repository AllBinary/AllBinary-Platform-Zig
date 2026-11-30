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
// package views.business.context.modules.storefront.customizer.template.objectConfig

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const LogUtil = @import("org/allbinary/logic/communication/log/LogUtil.zig").LogUtil;
const TransformInfoDomNodeView = @import("org/allbinary/logic/visual/transform/info/TransformInfoDomNodeView.zig").TransformInfoDomNodeView;
const TransformInfoInterface = @import("org/allbinary/logic/visual/transform/info/TransformInfoInterface.zig").TransformInfoInterface;
const TransformInfosData = @import("org/allbinary/logic/visual/transform/info/TransformInfosData.zig").TransformInfosData;
const TransformInfoObjectConfigData = @import("org/allbinary/logic/visual/transform/info/objectConfig/TransformInfoObjectConfigData.zig").TransformInfoObjectConfigData;
const Document = @import("org/w3c/dom/Document.zig").Document;
const Node = @import("org/w3c/dom/Node.zig").Node;
const NodeList = @import("org/w3c/dom/NodeList.zig").NodeList;
const LogConfigTypeFactory = @import("org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory.zig").LogConfigTypeFactory;
const LogConfigTypes = @import("org/allbinary/logic/communication/log/config/type/LogConfigTypes.zig").LogConfigTypes;
const NoTemplateTransformInfoObjectConfig = @import("views/business/context/modules/storefront/customizer/template/objectConfig/NoTemplateTransformInfoObjectConfig.zig").NoTemplateTransformInfoObjectConfig;
const Exception = @import("java/lang/Exception.zig").Exception;

pub const InsertTemplateCustomizerTransformInfoObjectConfig = struct {
    const Self = @This();
    pub const java_name = "views.business.context.modules.storefront.customizer.template.objectConfig.InsertTemplateCustomizerTransformInfoObjectConfig";
    base: NoTemplateTransformInfoObjectConfig = undefined,
    logUtil: ?*LogUtil = null,

    fn initFields(this: *Self) void {
        this.logUtil = Inheritance.upcast(?*LogUtil, LogUtil.getInstance());
    }
    

    pub fn create1(transformInfoInterface: ?*TransformInfoInterface) *Self {
        const this = allocator.create(Self) catch unreachable;
        this.* = .{};
        Inheritance.setDynamic(this);
        this.jinit1(transformInfoInterface);
        return this;
    }

    pub fn jinit1(this: *Self, transformInfoInterface: ?*TransformInfoInterface) void {
        _ = &this;
        Inheritance.construct(&this.base, "create1", .{ transformInfoInterface });
        this.initFields();
        Inheritance.bindOverrides(this);
    }
    

    pub fn create2(transformInfoInterface: ?*TransformInfoInterface, document: ?*Document) *Self {
        const this = allocator.create(Self) catch unreachable;
        this.* = .{};
        Inheritance.setDynamic(this);
        this.jinit2(transformInfoInterface, document);
        return this;
    }

    pub fn jinit2(this: *Self, transformInfoInterface: ?*TransformInfoInterface, document: ?*Document) void {
        _ = &this;
        Inheritance.construct(&this.base, "create2", .{ transformInfoInterface, document });
        this.initFields();
        _ = Inheritance.call(this, "setDocument", .{ Inheritance.call(this, "generate", .{ Inheritance.receiver(this, "toXmlDoc").toXmlDoc() }) });
        Inheritance.bindOverrides(this);
    }
    

    pub fn create3(transformInfoInterface: ?*TransformInfoInterface, name: ?*String, @"type": ?*String) *Self {
        const this = allocator.create(Self) catch unreachable;
        this.* = .{};
        Inheritance.setDynamic(this);
        this.jinit3(transformInfoInterface, name, @"type");
        return this;
    }

    pub fn jinit3(this: *Self, transformInfoInterface: ?*TransformInfoInterface, name: ?*String, @"type": ?*String) void {
        _ = &this;
        Inheritance.construct(&this.base, "create3", .{ transformInfoInterface, name, @"type" });
        this.initFields();
        _ = Inheritance.call(this, "setDocument", .{ Inheritance.call(this, "generate", .{ Inheritance.receiver(this, "toXmlDoc").toXmlDoc() }) });
        Inheritance.bindOverrides(this);
    }
    

    // throws Exception
    pub fn set(self: *Self, aParentViewName: ?*String) void {
        if (Inheritance.call((jclinit_N66415: { Inheritance.clinit(LogConfigTypes); break :jclinit_N66415 Inheritance.Declaring(LogConfigTypes, "LOGGING").LOGGING; }).?, "contains", .{ Inheritance.fieldPointer(LogConfigTypeFactory.getInstance().?, "VIEW").* })) {
            _ = Inheritance.call(self.logUtil.?, "putF", .{ String.plus(String.literal("Setting: "), aParentViewName), self, String.literal("set()") });
        }
        const document: ?*Document = Inheritance.upcast(?*Document, Inheritance.receiver(self, "toXmlDoc").toXmlDoc());
        const parentComponentsNodeList: ?*NodeList = Inheritance.upcast(?*NodeList, Inheritance.call(document.?, "getElementsByTagName", .{ Inheritance.fieldPointer(TransformInfosData.getInstance().?, "NAME").* }));
        if (!Object.isNull(parentComponentsNodeList) and Inheritance.arithmetic(.greater, parentComponentsNodeList.?.getLength(), 0)) {
            if (Inheritance.call((jclinit_N67085: { Inheritance.clinit(LogConfigTypes); break :jclinit_N67085 Inheritance.Declaring(LogConfigTypes, "LOGGING").LOGGING; }).?, "contains", .{ Inheritance.fieldPointer(LogConfigTypeFactory.getInstance().?, "VIEW").* })) {
                _ = Inheritance.call(self.logUtil.?, "putF", .{ String.literal("Replacing"), self, String.literal("set()") });
            }
            const componentNode: ?*Node = Inheritance.upcast(?*Node, Inheritance.call(Inheritance.receiverOf(Inheritance.call(parentComponentsNodeList.?, "item", .{ 0 }).?, "getChildNodes").getChildNodes().?, "item", .{ 0 }));
            if (!Object.isNull(componentNode)) {
                _ = Inheritance.call(document.?, "removeChild", .{ componentNode });
            }
            _ = Inheritance.call(Inheritance.call(parentComponentsNodeList.?, "item", .{ 0 }).?, "appendChild", .{ Inheritance.call(Inheritance.callStatic(TransformInfoDomNodeView, "create1", .{ aParentViewName }), "toXmlNode", .{ document }) });
        } else {
            if (Inheritance.call((jclinit_N66693: { Inheritance.clinit(LogConfigTypes); break :jclinit_N66693 Inheritance.Declaring(LogConfigTypes, "LOGGING").LOGGING; }).?, "contains", .{ Inheritance.fieldPointer(LogConfigTypeFactory.getInstance().?, "VIEW").* })) {
                _ = Inheritance.call(self.logUtil.?, "putF", .{ String.literal("Setting"), self, String.literal("set()") });
            }
            const objectConfigNode: ?*Node = Inheritance.upcast(?*Node, Inheritance.call(Inheritance.call(document.?, "getElementsByTagName", .{ Inheritance.fieldPointer(TransformInfoObjectConfigData.getInstance().?, "NAME").* }).?, "item", .{ 0 }));
            const parentComponentsNode: ?*Node = Inheritance.upcast(?*Node, Inheritance.call(document.?, "createElement", .{ Inheritance.fieldPointer(TransformInfosData.getInstance().?, "NAME").* }));
            _ = Inheritance.call(objectConfigNode.?, "appendChild", .{ parentComponentsNode });
            const transformInfoDomNodeView: ?*TransformInfoDomNodeView = Inheritance.callStatic(TransformInfoDomNodeView, "create1", .{ aParentViewName });
            _ = Inheritance.call(parentComponentsNode.?, "appendChild", .{ Inheritance.call(transformInfoDomNodeView.?, "toXmlNode", .{ document }) });
        }
    }
};

