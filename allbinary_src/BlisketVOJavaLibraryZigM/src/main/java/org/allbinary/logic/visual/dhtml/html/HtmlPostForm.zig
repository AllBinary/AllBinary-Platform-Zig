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
// package org.allbinary.logic.visual.dhtml.html

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const HtmlForm = @import("org/allbinary/logic/visual/dhtml/html/HtmlForm.zig").HtmlForm;

pub const HtmlPostForm = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.logic.visual.dhtml.html.HtmlPostForm";
    base: HtmlForm = undefined,
    

    pub fn create1(action: ?*String) *Self {
        const this = allocator.create(Self) catch unreachable;
        this.* = .{};
        Inheritance.setDynamic(this);
        this.jinit1(action);
        return this;
    }

    pub fn jinit1(this: *Self, action: ?*String) void {
        _ = &this;
        Inheritance.construct(&this.base, "create1", .{ action });
        _ = Inheritance.call(this, "setPost", .{  });
        Inheritance.bindOverrides(this);
    }
};

