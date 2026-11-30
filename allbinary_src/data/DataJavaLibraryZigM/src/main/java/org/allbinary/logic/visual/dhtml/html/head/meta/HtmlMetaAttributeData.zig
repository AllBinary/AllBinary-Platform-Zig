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
// package org.allbinary.logic.visual.dhtml.html.head.meta

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");

pub const HtmlMetaAttributeData = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.logic.visual.dhtml.html.head.meta.HtmlMetaAttributeData";
    id: i32 = 0,
    name: ?*String = null,

    fn initFields(this: *Self) void {
        _ = this;
        
        
    }
    

    pub fn create2(id: i32, value: ?*String) *Self {
        const this = allocator.create(Self) catch unreachable;
        this.* = .{};
        Inheritance.setDynamic(this);
        this.jinit2(id, value);
        return this;
    }

    pub fn jinit2(this: *Self, id: i32, value: ?*String) void {
        _ = &this;
        this.initFields();
        this.name = value;
        this.id = id;
    }
    

    pub fn equals(self: *Self, htmlMetaAttributeData: ?*HtmlMetaAttributeData) bool {
        if (htmlMetaAttributeData.?.id == self.id) {
            return true;
        } else {
            return false;
        }
    }
    

    pub fn toString(self: *Self) ?*String {
        return Inheritance.upcast(?*String, self.name);
    }
};

