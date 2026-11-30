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
// package org.allbinary.logic.visual.transform.info.objectConfig

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const BasicArrayList = @import("org/allbinary/util/BasicArrayList.zig").BasicArrayList;
const BasicArrayListD = @import("org/allbinary/util/BasicArrayListD.zig").BasicArrayListD;
const DomNodeHelper = @import("org/allbinary/data/tree/dom/DomNodeHelper.zig").DomNodeHelper;
const DomSearchHelper = @import("org/allbinary/data/tree/dom/DomSearchHelper.zig").DomSearchHelper;
const DomDocumentHelper = @import("org/allbinary/data/tree/dom/document/DomDocumentHelper.zig").DomDocumentHelper;
const XmlDocumentHelper = @import("org/allbinary/data/tree/dom/document/XmlDocumentHelper.zig").XmlDocumentHelper;
const LogUtil = @import("org/allbinary/logic/communication/log/LogUtil.zig").LogUtil;
const InputOutputTypeData = @import("org/allbinary/logic/io/InputOutputTypeData.zig").InputOutputTypeData;
const OutputTypeData = @import("org/allbinary/logic/io/OutputTypeData.zig").OutputTypeData;
const StringMaker = @import("org/allbinary/logic/string/StringMaker.zig").StringMaker;
const TransformInfoData = @import("org/allbinary/logic/visual/transform/info/TransformInfoData.zig").TransformInfoData;
const TransformInfoDomNode = @import("org/allbinary/logic/visual/transform/info/TransformInfoDomNode.zig").TransformInfoDomNode;
const TransformInfoInterface = @import("org/allbinary/logic/visual/transform/info/TransformInfoInterface.zig").TransformInfoInterface;
const TransformInfosData = @import("org/allbinary/logic/visual/transform/info/TransformInfosData.zig").TransformInfosData;
const XslData = @import("org/allbinary/logic/visual/transform/template/XslData.zig").XslData;
const CommonStrings = @import("org/allbinary/string/CommonStrings.zig").CommonStrings;
const Attr = @import("org/w3c/dom/Attr.zig").Attr;
const Document = @import("org/w3c/dom/Document.zig").Document;
const NamedNodeMap = @import("org/w3c/dom/NamedNodeMap.zig").NamedNodeMap;
const Node = @import("org/w3c/dom/Node.zig").Node;
const NodeList = @import("org/w3c/dom/NodeList.zig").NodeList;
const LogConfigTypeFactory = @import("org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory.zig").LogConfigTypeFactory;
const LogConfigTypes = @import("org/allbinary/logic/communication/log/config/type/LogConfigTypes.zig").LogConfigTypes;
const TransformInfoObjectConfigData = @import("org/allbinary/logic/visual/transform/info/objectConfig/TransformInfoObjectConfigData.zig").TransformInfoObjectConfigData;
const TransformInfoObjectConfigInterface = @import("org/allbinary/logic/visual/transform/info/objectConfig/TransformInfoObjectConfigInterface.zig").TransformInfoObjectConfigInterface;
const Exception = @import("java/lang/Exception.zig").Exception;

pub const TransformInfoObjectConfig = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.logic.visual.transform.info.objectConfig.TransformInfoObjectConfig";
    pub const java_interfaces = .{ TransformInfoObjectConfigInterface };
    logUtil: ?*LogUtil = null,
    commonStrings: ?*CommonStrings = null,
    ownerTransformInfoInterface: ?*TransformInfoInterface = null,
    document: ?*Document = null,
    outputTypeName: ?*String = null,
    // Implements TransformInfoObjectConfigInterface

    fn initFields(this: *Self) void {
        this.logUtil = Inheritance.upcast(?*LogUtil, LogUtil.getInstance());
        this.commonStrings = Inheritance.upcast(?*CommonStrings, CommonStrings.getInstance());
        
        
        this.outputTypeName = null;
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
        this.initFields();
        this.ownerTransformInfoInterface = transformInfoInterface;
        _ = this.createDocument();
        if (Inheritance.call((jclinit_N66633: { Inheritance.clinit(LogConfigTypes); break :jclinit_N66633 Inheritance.Declaring(LogConfigTypes, "LOGGING").LOGGING; }).?, "contains", .{ Inheritance.fieldPointer(LogConfigTypeFactory.getInstance().?, "VIEW").* })) {
            const stringBuffer: ?*StringMaker = StringMaker.create();
            _ = Inheritance.call(stringBuffer.?, "append", .{ String.literal("TransformInfo: ") });
            if (!Object.isNull(this.ownerTransformInfoInterface)) {
                _ = Inheritance.call(stringBuffer.?, "append", .{ Inheritance.receiver(this.ownerTransformInfoInterface.?, "getName").getName() });
            } else {
                _ = Inheritance.call(stringBuffer.?, "append", .{ String.literal("No Owner!?#@") });
            }
            _ = Inheritance.call(stringBuffer.?, "append", .{ String.literal("\nConstructed with document: ") });
            _ = Inheritance.call(stringBuffer.?, "append", .{ Object.toString(Object.of(this)) });
            _ = Inheritance.call(this.logUtil.?, "putF", .{ Object.toString(Object.of(stringBuffer)), this, String.literal("Constructor(TransformInfoInterface)") });
        }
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
        this.initFields();
        this.ownerTransformInfoInterface = transformInfoInterface;
        this.document = document;
        const node: ?*Node = Inheritance.upcast(?*Node, Inheritance.callStatic(DomSearchHelper, "getNodeNoThrow", .{ Inheritance.fieldPointer(OutputTypeData.getInstance().?, "NAME").*, Inheritance.receiverOf(this.getRootNode().?, "getChildNodes").getChildNodes() }));
        if (!Object.isNull(node)) {
            _ = Inheritance.call(this, "setOutputTypeName", .{ Inheritance.callStatic(DomNodeHelper, "getTextNodeValue", .{ node }) });
        }
        if (Inheritance.call((jclinit_N67251: { Inheritance.clinit(LogConfigTypes); break :jclinit_N67251 Inheritance.Declaring(LogConfigTypes, "LOGGING").LOGGING; }).?, "contains", .{ Inheritance.fieldPointer(LogConfigTypeFactory.getInstance().?, "VIEW").* })) {
            const stringBuffer: ?*StringMaker = StringMaker.create();
            _ = Inheritance.call(stringBuffer.?, "append", .{ String.literal("TransformInfo: ") });
            if (!Object.isNull(this.ownerTransformInfoInterface)) {
                _ = Inheritance.call(stringBuffer.?, "append", .{ Inheritance.receiver(this.ownerTransformInfoInterface.?, "getName").getName() });
            } else {
                _ = Inheritance.call(stringBuffer.?, "append", .{ String.literal("No Owner!?#@") });
            }
            _ = Inheritance.call(stringBuffer.?, "append", .{ String.literal("\nConstructed with document: ") });
            _ = Inheritance.call(stringBuffer.?, "append", .{ Object.toString(Object.of(this)) });
            _ = Inheritance.call(this.logUtil.?, "putF", .{ Object.toString(Object.of(stringBuffer)), this, String.literal("Constructor(TransformInfoInterface, Document)") });
        }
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
        _ = @"type";
        this.initFields();
        this.ownerTransformInfoInterface = transformInfoInterface;
        _ = this.createDocument();
        const configNameAttr: ?*Attr = Inheritance.upcast(?*Attr, Inheritance.call(this.document.?, "createAttribute", .{ Inheritance.fieldPointer(TransformInfoObjectConfigData.getInstance().?, "NAME").* }));
        _ = Inheritance.call(configNameAttr.?, "setValue", .{ name });
        const objectConfigNode: ?*Node = Inheritance.upcast(?*Node, Inheritance.call(Inheritance.call(this.document.?, "getElementsByTagName", .{ Inheritance.fieldPointer(TransformInfoObjectConfigData.getInstance().?, "NAME").* }).?, "item", .{ 0 }));
        _ = Inheritance.call(objectConfigNode.?, "appendChild", .{ configNameAttr });
        if (Inheritance.call((jclinit_N67931: { Inheritance.clinit(LogConfigTypes); break :jclinit_N67931 Inheritance.Declaring(LogConfigTypes, "LOGGING").LOGGING; }).?, "contains", .{ Inheritance.fieldPointer(LogConfigTypeFactory.getInstance().?, "VIEW").* })) {
            const stringBuffer: ?*StringMaker = StringMaker.create();
            _ = Inheritance.call(stringBuffer.?, "append", .{ String.literal("TransformInfo: ") });
            if (!Object.isNull(this.ownerTransformInfoInterface)) {
                _ = Inheritance.call(stringBuffer.?, "append", .{ Inheritance.receiver(this.ownerTransformInfoInterface.?, "getName").getName() });
            } else {
                _ = Inheritance.call(stringBuffer.?, "append", .{ String.literal("No Owner!?#@") });
            }
            _ = Inheritance.call(stringBuffer.?, "append", .{ String.literal("\nConstructed with document: ") });
            _ = Inheritance.call(stringBuffer.?, "append", .{ Object.toString(Object.of(this)) });
            _ = Inheritance.call(this.logUtil.?, "putF", .{ Object.toString(Object.of(stringBuffer)), this, String.literal("Constructor(TransformInfoInterface, name, type)") });
        }
    }
    

    pub fn createDocument(self: *Self) void {
        self.document = Inheritance.upcast(@TypeOf(self.document), DomDocumentHelper.create_Method());
        const objectConfigNode: ?*Node = Inheritance.upcast(?*Node, Inheritance.call(self.document.?, "createElement", .{ Inheritance.fieldPointer(TransformInfoObjectConfigData.getInstance().?, "NAME").* }));
        _ = Inheritance.call(self.document.?, "appendChild", .{ objectConfigNode });
    }
    

    pub fn getTransformInfoInterface(self: *Self) ?*TransformInfoInterface {
        return Inheritance.upcast(?*TransformInfoInterface, self.ownerTransformInfoInterface);
    }
    

    // throws Exception
    pub fn toXmlDoc(self: *Self) ?*Document {
        return Inheritance.upcast(?*Document, self.document);
    }
    

    pub fn setDocument(self: *Self, document: ?*Document) void {
        self.document = document;
    }
    

    pub fn containsView(self: *Self, transformInfoInterface: ?*TransformInfoInterface) bool {
        const objectConfigNode: ?*Node = Inheritance.upcast(?*Node, Inheritance.call(Inheritance.call(self.document.?, "getElementsByTagName", .{ Inheritance.fieldPointer(TransformInfoObjectConfigData.getInstance().?, "NAME").* }).?, "item", .{ 0 }));
        const viewNodeList: ?*NodeList = Inheritance.upcast(?*NodeList, objectConfigNode.?.getChildNodes());
        const numberOfViews: i32 = viewNodeList.?.getLength();
        {
            var index: i32 = 0;
            while (index < numberOfViews) : (index += 1) {
            const viewNode: ?*Node = Inheritance.upcast(?*Node, Inheritance.call(viewNodeList.?, "item", .{ index }));
            const viewAttributes: ?*NamedNodeMap = Inheritance.upcast(?*NamedNodeMap, viewNode.?.getAttributes());
            const attrNode: ?*Attr = Inheritance.upcast(?*Attr, Inheritance.cast(?*Attr, Inheritance.call(viewAttributes.?, "getNamedItem", .{ Inheritance.fieldPointer(TransformInfoData.getInstance().?, "NAME").* })));
            if (Inheritance.call(Inheritance.receiver(transformInfoInterface.?, "getName").getName().?, "compareTo", .{ attrNode.?.getValue() }) == 0) {
                return true;
            }
            }
        }
        return false;
    }
    

    // throws Exception
    pub fn getTemplateAttributes(self: *Self) ?*NamedNodeMap {
        const componentNode: ?*Node = Inheritance.upcast(?*Node, Inheritance.call(Inheritance.call(self.document.?, "getElementsByTagName", .{ Inheritance.fieldPointer(TransformInfoObjectConfigData.getInstance().?, "NAME").* }).?, "item", .{ 0 }));
        return Inheritance.upcast(?*NamedNodeMap, componentNode.?.getAttributes());
    }
    

    // throws Exception
    pub fn getName(self: *Self) ?*String {
        const attrNode: ?*Attr = Inheritance.upcast(?*Attr, Inheritance.cast(?*Attr, Inheritance.call(self.getTemplateAttributes().?, "getNamedItem", .{ Inheritance.fieldPointer(TransformInfoObjectConfigData.getInstance().?, "NAME").* })));
        return Inheritance.upcast(?*String, attrNode.?.getValue());
    }
    

    // throws Exception
    pub fn setName(self: *Self, name: ?*String) void {
        const attrNode: ?*Attr = Inheritance.upcast(?*Attr, Inheritance.cast(?*Attr, Inheritance.call(self.getTemplateAttributes().?, "getNamedItem", .{ Inheritance.fieldPointer(TransformInfoObjectConfigData.getInstance().?, "NAME").* })));
        _ = Inheritance.call(attrNode.?, "setValue", .{ name });
    }
    

    // throws Exception
    pub fn getNodeVector(self: *Self, nodeName: ?*String) ?*BasicArrayList {
        const componentsNodeList: ?*NodeList = Inheritance.upcast(?*NodeList, Inheritance.call(self.document.?, "getElementsByTagName", .{ nodeName }));
        if (!Object.isNull(componentsNodeList) and Inheritance.arithmetic(.greater, componentsNodeList.?.getLength(), 0)) {
            const viewNodeVector: ?*BasicArrayList = Inheritance.upcast(?*BasicArrayList, Inheritance.callStatic(DomSearchHelper, "getAllNodes", .{ Inheritance.fieldPointer(TransformInfoData.getInstance().?, "NAME").*, Inheritance.receiverOf(Inheritance.call(componentsNodeList.?, "item", .{ 0 }).?, "getChildNodes").getChildNodes() }));
            const numberOfViews: i32 = viewNodeVector.?.size();
            if (Inheritance.call((jclinit_N69974: { Inheritance.clinit(LogConfigTypes); break :jclinit_N69974 Inheritance.Declaring(LogConfigTypes, "LOGGING").LOGGING; }).?, "contains", .{ Inheritance.fieldPointer(LogConfigTypeFactory.getInstance().?, "VIEW").* })) {
                const stringBuffer: ?*StringMaker = StringMaker.create();
                _ = Inheritance.call(stringBuffer.?, "append", .{ String.literal("Number Of ") });
                _ = Inheritance.call(stringBuffer.?, "append", .{ nodeName });
                _ = Inheritance.call(stringBuffer.?, "append", .{ String.literal(" Nodes: ") });
                _ = Inheritance.call(stringBuffer.?, "appendint", .{ numberOfViews });
                _ = Inheritance.call(self.logUtil.?, "putF", .{ Object.toString(Object.of(stringBuffer)), self, String.literal("getNodeVector(nodename)") });
            }
            return Inheritance.upcast(?*BasicArrayList, viewNodeVector);
        }
        return Inheritance.upcast(?*BasicArrayList, BasicArrayListD.create());
    }
    

    // throws Exception
    pub fn getTransformDomNodes1(self: *Self, nodeName: ?*String) ?*BasicArrayList {
        const viewVector: ?*BasicArrayList = Inheritance.upcast(?*BasicArrayList, BasicArrayListD.create());
        const viewNodeVector: ?*BasicArrayList = Inheritance.upcast(?*BasicArrayList, Inheritance.call(self, "getNodeVector", .{ nodeName }));
        const size: i32 = viewNodeVector.?.size();
        {
            var index: i32 = 0;
            while (index < size) : (index += 1) {
            const viewNode: ?*Node = Inheritance.upcast(?*Node, Inheritance.cast(?*Node, Inheritance.call(viewNodeVector.?, "get", .{ index })));
            _ = Inheritance.call(viewVector.?, "add", .{ Inheritance.callStatic(TransformInfoDomNode, "create1", .{ viewNode }) });
            }
        }
        return Inheritance.upcast(?*BasicArrayList, viewVector);
    }
    

    // throws Exception
    pub fn getTransforms1(self: *Self, nodeName: ?*String) ?*BasicArrayList {
        const viewVector: ?*BasicArrayList = Inheritance.upcast(?*BasicArrayList, BasicArrayListD.create());
        const viewNodeVector: ?*BasicArrayList = Inheritance.upcast(?*BasicArrayList, Inheritance.call(self, "getNodeVector", .{ nodeName }));
        const size: i32 = viewNodeVector.?.size();
        {
            var index: i32 = 0;
            while (index < size) : (index += 1) {
            const viewNode: ?*Node = Inheritance.upcast(?*Node, Inheritance.cast(?*Node, Inheritance.call(viewNodeVector.?, "get", .{ index })));
            _ = Inheritance.call(viewVector.?, "add", .{ Inheritance.callStatic(TransformInfoDomNode, "create1", .{ viewNode }).getTransformInfoInterface() });
            }
        }
        return Inheritance.upcast(?*BasicArrayList, viewVector);
    }
    

    // throws Exception
    pub fn getTransformsGroup(self: *Self, group: ?*String) ?*BasicArrayList {
        if (Inheritance.call((jclinit_N71130: { Inheritance.clinit(LogConfigTypes); break :jclinit_N71130 Inheritance.Declaring(LogConfigTypes, "LOGGING").LOGGING; }).?, "contains", .{ Inheritance.fieldPointer(LogConfigTypeFactory.getInstance().?, "VIEW").* })) {
            _ = Inheritance.call(self.logUtil.?, "putF", .{ String.plus(String.literal("Started: "), group), self, String.literal("getTransformsGroup()") });
        }
        const viewVector: ?*BasicArrayList = Inheritance.upcast(?*BasicArrayList, BasicArrayListD.create());
        const GROUP: ?*String = Inheritance.upcast(?*String, Inheritance.fieldPointer(TransformInfosData.getInstance().?, "GROUP").*);
        const componentsNodeList: ?*NodeList = Inheritance.upcast(?*NodeList, Inheritance.call(self.document.?, "getElementsByTagName", .{ GROUP }));
        if (!Object.isNull(componentsNodeList) and Inheritance.arithmetic(.greater, componentsNodeList.?.getLength(), 0)) {
            var componentsNode: ?*Node = Inheritance.upcast(?*Node, Inheritance.call(componentsNodeList.?, "item", .{ 0 }));
            const length: i32 = componentsNodeList.?.getLength();
            {
                var index: i32 = 0;
                while (index < length) : (index += 1) {
                const node: ?*Node = Inheritance.upcast(?*Node, Inheritance.call(componentsNodeList.?, "item", .{ index }));
                const attributes: ?*NamedNodeMap = Inheritance.upcast(?*NamedNodeMap, node.?.getAttributes());
                const attrNode: ?*Attr = Inheritance.upcast(?*Attr, Inheritance.cast(?*Attr, Inheritance.call(attributes.?, "getNamedItem", .{ GROUP })));
                const value: ?*String = Inheritance.upcast(?*String, attrNode.?.getValue());
                if (Inheritance.call(value.?, "compareTo", .{ group }) == 0) {
                    componentsNode = node;
                    break;
                }
                }
            }
            const viewNodeVector: ?*BasicArrayList = Inheritance.upcast(?*BasicArrayList, Inheritance.callStatic(DomSearchHelper, "getAllNodes", .{ Inheritance.fieldPointer(TransformInfoData.getInstance().?, "NAME").*, componentsNode.?.getChildNodes() }));
            const numberOfViews: i32 = viewNodeVector.?.size();
            if (Inheritance.call((jclinit_N72196: { Inheritance.clinit(LogConfigTypes); break :jclinit_N72196 Inheritance.Declaring(LogConfigTypes, "LOGGING").LOGGING; }).?, "contains", .{ Inheritance.fieldPointer(LogConfigTypeFactory.getInstance().?, "VIEW").* })) {
                _ = Inheritance.call(self.logUtil.?, "putF", .{ String.plus(String.literal("Number Of Nodes: "), numberOfViews), self, String.literal("getTransformsGroup()") });
            }
            const size: i32 = viewNodeVector.?.size();
            {
                var index: i32 = 0;
                while (index < size) : (index += 1) {
                const viewNode: ?*Node = Inheritance.upcast(?*Node, Inheritance.cast(?*Node, Inheritance.call(viewNodeVector.?, "get", .{ index })));
                _ = Inheritance.call(viewVector.?, "add", .{ Inheritance.callStatic(TransformInfoDomNode, "create1", .{ viewNode }) });
                }
            }
        } else {
            if (Inheritance.call((jclinit_N71450: { Inheritance.clinit(LogConfigTypes); break :jclinit_N71450 Inheritance.Declaring(LogConfigTypes, "LOGGING").LOGGING; }).?, "contains", .{ Inheritance.fieldPointer(LogConfigTypeFactory.getInstance().?, "VIEW").* })) {
                if (Object.isNull(componentsNodeList)) {
                    _ = Inheritance.call(self.logUtil.?, "putF", .{ String.literal("Number Of Nodes: NULL"), self, String.literal("getTransformsGroup()") });
                } else {
                    _ = Inheritance.call(self.logUtil.?, "putF", .{ String.literal("Number Of Nodes: 0"), self, String.literal("getTransformsGroup()") });
                }
            }
        }
        return Inheritance.upcast(?*BasicArrayList, viewVector);
    }
    

    // throws Exception
    pub fn getTransformDomNodes(self: *Self) ?*BasicArrayList {
        return Inheritance.upcast(?*BasicArrayList, Inheritance.call(self, "getTransformDomNodes", .{ Inheritance.fieldPointer(TransformInfosData.getInstance().?, "GROUP").* }));
    }
    

    // throws Exception
    pub fn getTransforms(self: *Self) ?*BasicArrayList {
        return Inheritance.upcast(?*BasicArrayList, Inheritance.call(self, "getTransforms", .{ Inheritance.fieldPointer(TransformInfosData.getInstance().?, "NAME").* }));
    }
    

    // throws Exception
    pub fn getGroupTransforms(self: *Self) ?*BasicArrayList {
        return Inheritance.upcast(?*BasicArrayList, Inheritance.call(self, "getTransforms", .{ Inheritance.fieldPointer(TransformInfosData.getInstance().?, "GROUP").* }));
    }
    

    // throws Exception
    pub fn getParentTransforms(self: *Self) ?*BasicArrayList {
        return Inheritance.upcast(?*BasicArrayList, Inheritance.call(self, "getTransforms", .{ Inheritance.fieldPointer(TransformInfoData.getInstance().?, "PARENT").* }));
    }
    

    pub fn getRootNode(self: *Self) ?*Node {
        return Inheritance.upcast(?*Node, Inheritance.call(Inheritance.call(self.document.?, "getElementsByTagName", .{ Inheritance.fieldPointer(TransformInfoObjectConfigData.getInstance().?, "NAME").* }).?, "item", .{ 0 }));
    }
    

    pub fn setOutputTypeName(self: *Self, outputTypeName: ?*String) void {
        self.outputTypeName = outputTypeName;
    }
    

    // throws Exception
    pub fn getOutputTypeName(self: *Self) ?*String {
        return Inheritance.upcast(?*String, self.outputTypeName);
    }
    

    // throws Exception
    pub fn getInputOutputTypeName(self: *Self) ?*String {
        const node: ?*Node = Inheritance.upcast(?*Node, Inheritance.callStatic(DomSearchHelper, "getNode", .{ Inheritance.fieldPointer(InputOutputTypeData.getInstance().?, "NAME").*, Inheritance.receiverOf(self.getRootNode().?, "getChildNodes").getChildNodes() }));
        return Inheritance.upcast(?*String, Inheritance.callStatic(DomNodeHelper, "getTextNodeValue", .{ node }));
    }
    

    // throws Exception
    pub fn getInputOutputTypeFile(self: *Self) ?*String {
        const node: ?*Node = Inheritance.upcast(?*Node, Inheritance.callStatic(DomSearchHelper, "getNode", .{ Inheritance.fieldPointer(InputOutputTypeData.getInstance().?, "FILE").*, Inheritance.receiverOf(self.getRootNode().?, "getChildNodes").getChildNodes() }));
        return Inheritance.upcast(?*String, Inheritance.callStatic(DomNodeHelper, "getTextNodeValue", .{ node }));
    }
    

    // throws Exception
    pub fn getImportUriPath(self: *Self) ?*String {
        const node: ?*Node = Inheritance.upcast(?*Node, Inheritance.callStatic(DomSearchHelper, "getNode", .{ Inheritance.fieldPointer(XslData.getInstance().?, "ROOT_IMPORT_URI").*, Inheritance.receiverOf(self.getRootNode().?, "getChildNodes").getChildNodes() }));
        return Inheritance.upcast(?*String, Inheritance.callStatic(DomNodeHelper, "getTextNodeValue", .{ node }));
    }
    

    pub fn toString(self: *Self) ?*String {
        { // try
            if (!Object.isNull(self.document)) {
                return Inheritance.upcast(?*String, Inheritance.callStatic(XmlDocumentHelper, "toString", .{ self.document }));
            } else {
                return null;
            }
        }
        // catch (Exception e):
//             if (Inheritance.call((jclinit_N73753: { Inheritance.clinit(LogConfigTypes); break :jclinit_N73753 Inheritance.Declaring(LogConfigTypes, "LOGGING").LOGGING; }).?, "contains", .{ Inheritance.fieldPointer(LogConfigTypeFactory.getInstance().?, "VIEWERROR").* })) {
//                 _ = Inheritance.call(self.logUtil.?, "putF", .{ String.literal("DOM Document error"), self, Inheritance.fieldPointer(self.commonStrings.?, "TOSTRING").* });
//             }
//             return null;
    }
};

