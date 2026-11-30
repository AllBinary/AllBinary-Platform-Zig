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
// package org.allbinary.business.time.modified

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const EntryData = @import("org/allbinary/business/entry/EntryData.zig").EntryData;
const DomNodeHelper = @import("org/allbinary/data/tree/dom/DomNodeHelper.zig").DomNodeHelper;
const DomNodeInterface = @import("org/allbinary/data/tree/dom/DomNodeInterface.zig").DomNodeInterface;
const ModDomHelper = @import("org/allbinary/data/tree/dom/ModDomHelper.zig").ModDomHelper;
const Document = @import("org/w3c/dom/Document.zig").Document;
const Node = @import("org/w3c/dom/Node.zig").Node;
const TimeLastModified = @import("org/allbinary/business/time/modified/TimeLastModified.zig").TimeLastModified;
const Exception = @import("java/lang/Exception.zig").Exception;

pub const TimeLastModifiedView = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.business.time.modified.TimeLastModifiedView";
    timeLastModified: ?*TimeLastModified = null,
    // Implements DomNodeInterface

    fn initFields(this: *Self) void {
        this.timeLastModified = null;
    }
    

    pub fn create1__TimeLastModified(timeLastModified: ?*TimeLastModified) *Self {
        const this = allocator.create(Self) catch unreachable;
        this.* = .{};
        Inheritance.setDynamic(this);
        this.jinit1__TimeLastModified(timeLastModified);
        return this;
    }

    pub fn jinit1__TimeLastModified(this: *Self, timeLastModified: ?*TimeLastModified) void {
        _ = &this;
        this.initFields();
        _ = Inheritance.call(this, "setTimeLastModified", .{ timeLastModified });
    }
    

    // Java overloaded constructor with the same parameter count: Zig needs a different name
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
        _ = Inheritance.call(this, "setTimeLastModified", .{ Inheritance.callStatic(TimeLastModified, "create1", .{ Inheritance.callStatic(DomNodeHelper, "getTextNodeValue", .{ node }) }) });
    }
    

    // throws Exception
    pub fn toXmlNode(self: *Self, document: ?*Document) ?*Node {
        return Inheritance.upcast(?*Node, Inheritance.callStatic(ModDomHelper, "createTextNode", .{ document, Inheritance.fieldPointer(EntryData.getInstance().?, "TIMECREATED").*, Object.toString(Object.of(self.getTimeLastModified())) }));
    }
    

    pub fn getTimeLastModified(self: *Self) ?*TimeLastModified {
        return Inheritance.upcast(?*TimeLastModified, self.timeLastModified);
    }
    

    pub fn setTimeLastModified(self: *Self, timeLastModified: ?*TimeLastModified) void {
        self.timeLastModified = timeLastModified;
    }
};

