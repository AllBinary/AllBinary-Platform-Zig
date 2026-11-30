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
const DomNodeInterface = @import("org/allbinary/data/tree/dom/DomNodeInterface.zig").DomNodeInterface;
const Attr = @import("org/w3c/dom/Attr.zig").Attr;
const Document = @import("org/w3c/dom/Document.zig").Document;
const NamedNodeMap = @import("org/w3c/dom/NamedNodeMap.zig").NamedNodeMap;
const Node = @import("org/w3c/dom/Node.zig").Node;
const TransformInfoData = @import("org/allbinary/logic/visual/transform/info/TransformInfoData.zig").TransformInfoData;
const TransformInfoDomNode = @import("org/allbinary/logic/visual/transform/info/TransformInfoDomNode.zig").TransformInfoDomNode;
const TransformInfoInterface = @import("org/allbinary/logic/visual/transform/info/TransformInfoInterface.zig").TransformInfoInterface;
const Exception = @import("java/lang/Exception.zig").Exception;

pub const TransformInfoDomNodeView = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.logic.visual.transform.info.TransformInfoDomNodeView";
    base: TransformInfoDomNode = undefined,
    // Implements DomNodeInterface
    

    pub fn create2__TransformInfoInterface_String(transformInfoInterface: ?*TransformInfoInterface, mapping: ?*String) *Self {
        const this = allocator.create(Self) catch unreachable;
        this.* = .{};
        Inheritance.setDynamic(this);
        this.jinit2__TransformInfoInterface_String(transformInfoInterface, mapping);
        return this;
    }

    pub fn jinit2__TransformInfoInterface_String(this: *Self, transformInfoInterface: ?*TransformInfoInterface, mapping: ?*String) void {
        _ = &this;
        Inheritance.construct(&this.base, "create2", .{ transformInfoInterface, mapping });
        Inheritance.bindOverrides(this);
    }
    

    pub fn create1__TransformInfoInterface(transformInfoInterface: ?*TransformInfoInterface) *Self {
        const this = allocator.create(Self) catch unreachable;
        this.* = .{};
        Inheritance.setDynamic(this);
        this.jinit1__TransformInfoInterface(transformInfoInterface);
        return this;
    }

    pub fn jinit1__TransformInfoInterface(this: *Self, transformInfoInterface: ?*TransformInfoInterface) void {
        _ = &this;
        Inheritance.construct(&this.base, "create1", .{ transformInfoInterface });
        Inheritance.bindOverrides(this);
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
        Inheritance.construct(&this.base, "create2", .{ name, mappedName });
        Inheritance.bindOverrides(this);
    }
    

    // Java overloaded constructor with the same parameter count: Zig needs a different name
    pub fn create1__String(name: ?*String) *Self {
        const this = allocator.create(Self) catch unreachable;
        this.* = .{};
        Inheritance.setDynamic(this);
        this.jinit1__String(name);
        return this;
    }

    pub fn jinit1__String(this: *Self, name: ?*String) void {
        _ = &this;
        Inheritance.construct(&this.base, "create2", .{ name, null });
        Inheritance.bindOverrides(this);
    }
    

    // throws Exception
    pub fn toXmlNode(self: *Self, document: ?*Document) ?*Node {
        const transformInfoData: ?*TransformInfoData = Inheritance.upcast(?*TransformInfoData, TransformInfoData.getInstance());
        const subViewNode: ?*Node = Inheritance.upcast(?*Node, Inheritance.call(document.?, "createElement", .{ Inheritance.fieldPointer(transformInfoData.?, "NAME").* }));
        const viewNameAttr: ?*Attr = Inheritance.upcast(?*Attr, Inheritance.call(document.?, "createAttribute", .{ Inheritance.fieldPointer(transformInfoData.?, "NAME").* }));
        _ = Inheritance.call(viewNameAttr.?, "setValue", .{ Inheritance.receiverOf(Inheritance.receiver(self, "getTransformInfoInterface").getTransformInfoInterface().?, "getName").getName() });
        const componentNodeAttributes: ?*NamedNodeMap = Inheritance.upcast(?*NamedNodeMap, subViewNode.?.getAttributes());
        _ = Inheritance.call(componentNodeAttributes.?, "setNamedItem", .{ viewNameAttr });
        if (!Object.isNull(Inheritance.receiver(self, "getMappedName").getMappedName())) {
            const mappedNameAttr: ?*Attr = Inheritance.upcast(?*Attr, Inheritance.call(document.?, "createAttribute", .{ Inheritance.fieldPointer(transformInfoData.?, "MAPPED").* }));
            _ = Inheritance.call(mappedNameAttr.?, "setValue", .{ Inheritance.receiver(self, "getMappedName").getMappedName() });
            _ = Inheritance.call(componentNodeAttributes.?, "setNamedItem", .{ mappedNameAttr });
        }
        return Inheritance.upcast(?*Node, subViewNode);
    }
};

