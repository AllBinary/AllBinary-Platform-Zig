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
// package org.allbinary.logic.communication.java.vm.stats

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const HashMap = @import("java/util/HashMap.zig").HashMap;
const DomNodeInterface = @import("org/allbinary/data/tree/dom/DomNodeInterface.zig").DomNodeInterface;
const ModDomHelper = @import("org/allbinary/data/tree/dom/ModDomHelper.zig").ModDomHelper;
const Document = @import("org/w3c/dom/Document.zig").Document;
const Node = @import("org/w3c/dom/Node.zig").Node;
const JvmStatisticsData = @import("org/allbinary/logic/communication/java/vm/stats/JvmStatisticsData.zig").JvmStatisticsData;
const JvmStatisticsMapping = @import("org/allbinary/logic/communication/java/vm/stats/JvmStatisticsMapping.zig").JvmStatisticsMapping;
const Exception = @import("java/lang/Exception.zig").Exception;

pub const JvmStatisticsView = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.logic.communication.java.vm.stats.JvmStatisticsView";
    base: JvmStatisticsMapping = undefined,
    // Implements DomNodeInterface
    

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
        Inheritance.bindOverrides(this);
    }
    

    // throws Exception
    pub fn toXmlNode(self: *Self, document: ?*Document) ?*Node {
        const hashMap: ?*HashMap = Inheritance.upcast(?*HashMap, Inheritance.receiver(self, "toHashMap").toHashMap());
        const node: ?*Node = Inheritance.upcast(?*Node, Inheritance.callStatic(ModDomHelper, "createNameValueNodes", .{ document, (jclinit_N65868: { Inheritance.clinit(JvmStatisticsData); break :jclinit_N65868 Inheritance.Declaring(JvmStatisticsData, "NAME").NAME; }), hashMap }));
        return Inheritance.upcast(?*Node, node);
    }
};

