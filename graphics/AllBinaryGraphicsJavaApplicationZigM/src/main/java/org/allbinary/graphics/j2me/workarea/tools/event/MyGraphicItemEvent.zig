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
// package org.allbinary.graphics.j2me.workarea.tools.event

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
// const MutableTreeNode = @import("javax/swing/tree/MutableTreeNode.zig").MutableTreeNode;
const EventObject = @import("java/util/EventObject.zig").EventObject;
const MyGraphicItemEventSource = @import("org/allbinary/graphics/j2me/workarea/tools/event/MyGraphicItemEventSource.zig").MyGraphicItemEventSource;

pub const MyGraphicItemEvent = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.graphics.j2me.workarea.tools.event.MyGraphicItemEvent";
    base: EventObject = undefined,
    

    pub fn create1(source: ?Object) *Self {
        const this = allocator.create(Self) catch unreachable;
        this.* = .{};
        Inheritance.setDynamic(this);
        this.jinit1(source);
        return this;
    }

    pub fn jinit1(this: *Self, source: ?Object) void {
        _ = &this;
        Inheritance.construct(&this.base, "create1", .{ source });
        Inheritance.bindOverrides(this);
    }
    

    pub fn getSource(self: *Self) ?Object {
        return Inheritance.upcast(?Object, Inheritance.upcast(?Object, Inheritance.receiver(&self.base, "getSource").getSource()));
    }
    

    pub fn toString(self: *Self) ?*String {
        return Inheritance.upcast(?*String, String.valueOf(&self.base));
    }
    

    pub fn getCommand(self: *Self) ?*String {
        const myEventSource: ?*MyGraphicItemEventSource = Inheritance.upcast(?*MyGraphicItemEventSource, Inheritance.cast(?*MyGraphicItemEventSource, self.getSource()));
        return Inheritance.upcast(?*String, myEventSource.?.getCommand());
    }
    

    pub fn getTreeNode(self: *Self) ?*MutableTreeNode {
        const myEventSource: ?*MyGraphicItemEventSource = Inheritance.upcast(?*MyGraphicItemEventSource, Inheritance.cast(?*MyGraphicItemEventSource, self.getSource()));
        return Inheritance.upcast(?*MutableTreeNode, myEventSource.?.getTreeNode());
    }
    

    pub fn getAngle(self: *Self) f64 {
        const myEventSource: ?*MyGraphicItemEventSource = Inheritance.upcast(?*MyGraphicItemEventSource, Inheritance.cast(?*MyGraphicItemEventSource, self.getSource()));
        return myEventSource.?.getAngle();
    }
};

