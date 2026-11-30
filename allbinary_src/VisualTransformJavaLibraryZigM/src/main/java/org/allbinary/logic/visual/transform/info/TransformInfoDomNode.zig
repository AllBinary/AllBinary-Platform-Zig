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
// package org.allbinary.logic.visual.transform.info

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const DomNodeHelper = @import("org/allbinary/data/tree/dom/DomNodeHelper.zig").DomNodeHelper;
const DomSearchHelper = @import("org/allbinary/data/tree/dom/DomSearchHelper.zig").DomSearchHelper;
const LogUtil = @import("org/allbinary/logic/communication/log/LogUtil.zig").LogUtil;
const StringMaker = @import("org/allbinary/logic/string/StringMaker.zig").StringMaker;
const Attr = @import("org/w3c/dom/Attr.zig").Attr;
const NamedNodeMap = @import("org/w3c/dom/NamedNodeMap.zig").NamedNodeMap;
const Node = @import("org/w3c/dom/Node.zig").Node;
const NodeList = @import("org/w3c/dom/NodeList.zig").NodeList;
const LogConfigTypeFactory = @import("org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory.zig").LogConfigTypeFactory;
const LogConfigTypes = @import("org/allbinary/logic/communication/log/config/type/LogConfigTypes.zig").LogConfigTypes;
const TransformInfo = @import("org/allbinary/logic/visual/transform/info/TransformInfo.zig").TransformInfo;
const TransformInfoData = @import("org/allbinary/logic/visual/transform/info/TransformInfoData.zig").TransformInfoData;
const TransformInfoInterface = @import("org/allbinary/logic/visual/transform/info/TransformInfoInterface.zig").TransformInfoInterface;
const Exception = @import("java/lang/Exception.zig").Exception;

pub const TransformInfoDomNode = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.logic.visual.transform.info.TransformInfoDomNode";
    logUtil: ?*LogUtil = null,
    transformInfoInterface: ?*TransformInfoInterface = null,
    mappedName: ?*String = null,

    fn initFields(this: *Self) void {
        this.logUtil = Inheritance.upcast(?*LogUtil, LogUtil.getInstance());
        
        
    }
    

    pub fn create1__Node(node: ?*Node) *Self {
        const this = allocator.create(Self) catch unreachable;
        this.* = .{};
        Inheritance.setDynamic(this);
        this.jinit1__Node(node);
        return this;
    }

    pub fn jinit1__Node(this: *Self, node: ?*Node) void {
        _ = &this;
        this.initFields();
        if (Inheritance.call((jclinit_N66046: { Inheritance.clinit(LogConfigTypes); break :jclinit_N66046 Inheritance.Declaring(LogConfigTypes, "LOGGING").LOGGING; }).?, "contains", .{ Inheritance.fieldPointer(LogConfigTypeFactory.getInstance().?, "VIEW").* })) {
            _ = Inheritance.call(this.logUtil.?, "putF", .{ String.plus(String.literal("Constructing TransformInfo From TransformInfoDomNode: "), node.?.getNodeName()), this, String.literal("TransformInfoDomNode(Node node)") });
        }
        const transformInfoData: ?*TransformInfoData = Inheritance.upcast(?*TransformInfoData, TransformInfoData.getInstance());
        const attributes: ?*NamedNodeMap = Inheritance.upcast(?*NamedNodeMap, node.?.getAttributes());
        const attrNode: ?*Attr = Inheritance.upcast(?*Attr, Inheritance.cast(?*Attr, Inheritance.call(attributes.?, "getNamedItem", .{ Inheritance.fieldPointer(transformInfoData.?, "NAME").* })));
        const name: ?*String = Inheritance.upcast(?*String, attrNode.?.getValue());
        const nodeList: ?*NodeList = Inheritance.upcast(?*NodeList, node.?.getChildNodes());
        if (Inheritance.arithmetic(.greater, nodeList.?.getLength(), 1)) {
            if (Inheritance.call((jclinit_N66808: { Inheritance.clinit(LogConfigTypes); break :jclinit_N66808 Inheritance.Declaring(LogConfigTypes, "LOGGING").LOGGING; }).?, "contains", .{ Inheritance.fieldPointer(LogConfigTypeFactory.getInstance().?, "VIEW").* })) {
                const stringBuffer: ?*StringMaker = StringMaker.create();
                _ = Inheritance.call(stringBuffer.?, "append", .{ String.literal("Constructing Complete TransformInfo Node For: ") });
                _ = Inheritance.call(stringBuffer.?, "append", .{ name });
                _ = Inheritance.call(stringBuffer.?, "append", .{ String.literal(" with ") });
                _ = Inheritance.call(stringBuffer.?, "appendint", .{ Inheritance.number(i32, nodeList.?.getLength()) });
                _ = Inheritance.call(stringBuffer.?, "append", .{ String.literal(" children") });
                _ = Inheritance.call(this.logUtil.?, "putF", .{ Object.toString(Object.of(stringBuffer)), this, String.literal("TransformInfoObjectConfigComponent(Node node)") });
            }
            const objectFileNameNode: ?*Node = Inheritance.upcast(?*Node, Inheritance.callStatic(DomSearchHelper, "getNode", .{ Inheritance.fieldPointer(transformInfoData.?, "OBJECTFILENAME").*, nodeList }));
            const objectFileName: ?*String = Inheritance.upcast(?*String, Inheritance.callStatic(DomNodeHelper, "getTextNodeValue", .{ objectFileNameNode }));
            const objectConfigFileNameNode: ?*Node = Inheritance.upcast(?*Node, Inheritance.callStatic(DomSearchHelper, "getNode", .{ Inheritance.fieldPointer(transformInfoData.?, "OBJECTCONFIGFILENAME").*, nodeList }));
            const objectConfigFileName: ?*String = Inheritance.upcast(?*String, Inheritance.callStatic(DomNodeHelper, "getTextNodeValue", .{ objectConfigFileNameNode }));
            const templateFileNameNode: ?*Node = Inheritance.upcast(?*Node, Inheritance.callStatic(DomSearchHelper, "getNode", .{ Inheritance.fieldPointer(transformInfoData.?, "TEMPLATEFILENAME").*, nodeList }));
            const templateFileName: ?*String = Inheritance.upcast(?*String, Inheritance.callStatic(DomNodeHelper, "getTextNodeValue", .{ templateFileNameNode }));
            const dataFileNameNode: ?*Node = Inheritance.upcast(?*Node, Inheritance.callStatic(DomSearchHelper, "getNode", .{ Inheritance.fieldPointer(transformInfoData.?, "DATAFILENAME").*, nodeList }));
            const dataFileName: ?*String = Inheritance.upcast(?*String, Inheritance.callStatic(DomNodeHelper, "getTextNodeValue", .{ dataFileNameNode }));
            this.transformInfoInterface = Inheritance.upcast(@TypeOf(this.transformInfoInterface), Inheritance.cast(?*TransformInfoInterface, Inheritance.callStatic(TransformInfo, "create5", .{ name, objectFileName, objectConfigFileName, templateFileName, dataFileName })));
        } else {
            if (Inheritance.call((jclinit_N66445: { Inheritance.clinit(LogConfigTypes); break :jclinit_N66445 Inheritance.Declaring(LogConfigTypes, "LOGGING").LOGGING; }).?, "contains", .{ Inheritance.fieldPointer(LogConfigTypeFactory.getInstance().?, "VIEW").* })) {
                const stringBuffer: ?*StringMaker = StringMaker.create();
                _ = Inheritance.call(stringBuffer.?, "append", .{ String.literal("Constructing Partial TransformInfo Node For: ") });
                _ = Inheritance.call(stringBuffer.?, "append", .{ name });
                _ = Inheritance.call(stringBuffer.?, "append", .{ String.literal(" with ") });
                _ = Inheritance.call(stringBuffer.?, "appendint", .{ Inheritance.number(i32, nodeList.?.getLength()) });
                _ = Inheritance.call(stringBuffer.?, "append", .{ String.literal(" children") });
                _ = Inheritance.call(this.logUtil.?, "putF", .{ Object.toString(Object.of(stringBuffer)), this, String.literal("TransformInfoObjectConfigComponent(Node node)") });
            }
            this.transformInfoInterface = Inheritance.upcast(@TypeOf(this.transformInfoInterface), Inheritance.cast(?*TransformInfoInterface, Inheritance.callStatic(TransformInfo, "create1", .{ name })));
        }
        const templateAttrNode: ?*Attr = Inheritance.upcast(?*Attr, Inheritance.cast(?*Attr, Inheritance.call(attributes.?, "getNamedItem", .{ Inheritance.fieldPointer(transformInfoData.?, "MAPPED").* })));
        if (!Object.isNull(templateAttrNode)) {
            this.mappedName = Inheritance.upcast(@TypeOf(this.mappedName), templateAttrNode.?.getValue());
        } else {
            this.mappedName = Inheritance.upcast(@TypeOf(this.mappedName), Inheritance.receiverOf(this.getTransformInfoInterface().?, "getName").getName());
        }
    }
    

    // Java overloaded constructor with the same parameter count: Zig needs a different name
    pub fn create1__TransformInfoInterface(transformInfoInterface: ?*TransformInfoInterface) *Self {
        const this = allocator.create(Self) catch unreachable;
        this.* = .{};
        Inheritance.setDynamic(this);
        this.jinit1__TransformInfoInterface(transformInfoInterface);
        return this;
    }

    pub fn jinit1__TransformInfoInterface(this: *Self, transformInfoInterface: ?*TransformInfoInterface) void {
        _ = &this;
        this.initFields();
        this.transformInfoInterface = transformInfoInterface;
        this.mappedName = Inheritance.upcast(@TypeOf(this.mappedName), Inheritance.receiver(transformInfoInterface.?, "getName").getName());
    }
    

    pub fn create2__TransformInfoInterface_String(transformInfoInterface: ?*TransformInfoInterface, mappedName: ?*String) *Self {
        const this = allocator.create(Self) catch unreachable;
        this.* = .{};
        Inheritance.setDynamic(this);
        this.jinit2__TransformInfoInterface_String(transformInfoInterface, mappedName);
        return this;
    }

    pub fn jinit2__TransformInfoInterface_String(this: *Self, transformInfoInterface: ?*TransformInfoInterface, mappedName: ?*String) void {
        _ = &this;
        this.initFields();
        this.transformInfoInterface = transformInfoInterface;
        this.mappedName = mappedName;
    }
    

    // Java overloaded constructor with the same parameter count: Zig needs a different name
    pub fn create2__String_String(name: ?*String, mappedName: ?*String) *Self {
        const this = allocator.create(Self) catch unreachable;
        this.* = .{};
        Inheritance.setDynamic(this);
        this.jinit2__String_String(name, mappedName);
        return this;
    }

    pub fn jinit2__String_String(this: *Self, name: ?*String, mappedName: ?*String) void {
        _ = &this;
        this.initFields();
        this.transformInfoInterface = Inheritance.upcast(@TypeOf(this.transformInfoInterface), Inheritance.callStatic(TransformInfo, "create1", .{ name }));
        this.mappedName = mappedName;
    }
    

    pub fn getTransformInfoInterface(self: *Self) ?*TransformInfoInterface {
        return Inheritance.upcast(?*TransformInfoInterface, self.transformInfoInterface);
    }
    

    pub fn getMappedName(self: *Self) ?*String {
        return Inheritance.upcast(?*String, self.mappedName);
    }
    

    pub fn getReplaceKey(self: *Self) ?*String {
        const stringBuffer: ?*StringMaker = StringMaker.create();
        _ = Inheritance.call(stringBuffer.?, "append", .{ String.literal("<transform:component name=\"") });
        _ = Inheritance.call(stringBuffer.?, "append", .{ String.literal("body") });
        _ = Inheritance.call(stringBuffer.?, "append", .{ String.literal("\"/>") });
        const key: ?*String = Inheritance.upcast(?*String, Object.toString(Object.of(stringBuffer)));
        if (Inheritance.call((jclinit_N68562: { Inheritance.clinit(LogConfigTypes); break :jclinit_N68562 Inheritance.Declaring(LogConfigTypes, "LOGGING").LOGGING; }).?, "contains", .{ Inheritance.fieldPointer(LogConfigTypeFactory.getInstance().?, "VIEW").* })) {
            _ = Inheritance.call(self.logUtil.?, "putF", .{ String.plus(String.literal("Component Key: "), key), self, String.literal("getReplaceKey()") });
        }
        return Inheritance.upcast(?*String, key);
    }
};

