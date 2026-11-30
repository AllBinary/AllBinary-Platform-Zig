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
// package org.allbinary.logic.visual.dhtml.html.input

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const BooleanFactory = @import("org/allbinary/logic/java/bool/BooleanFactory.zig").BooleanFactory;
const HtmlInputData = @import("org/allbinary/logic/visual/dhtml/html/input/HtmlInputData.zig").HtmlInputData;
const HtmlValueInput = @import("org/allbinary/logic/visual/dhtml/html/input/HtmlValueInput.zig").HtmlValueInput;

pub const HtmlRadioInput = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.logic.visual.dhtml.html.input.HtmlRadioInput";
    base: HtmlValueInput = undefined,
    CHECKED: ?*String = null,

    fn initFields(this: *Self) void {
        this.CHECKED = String.literal("checked");
    }
    

    pub fn create4(before: ?*String, name: ?*String, value: ?*String, after: ?*String) *Self {
        const this = allocator.create(Self) catch unreachable;
        this.* = .{};
        Inheritance.setDynamic(this);
        this.jinit4(before, name, value, after);
        return this;
    }

    pub fn jinit4(this: *Self, before: ?*String, name: ?*String, value: ?*String, after: ?*String) void {
        _ = &this;
        Inheritance.construct(&this.base, "create5", .{ before, Inheritance.fieldPointer(HtmlInputData.getInstance().?, "RADIO").*, name, value, after });
        this.initFields();
        Inheritance.bindOverrides(this);
    }
    

    pub fn setSelected(self: *Self) void {
        _ = Inheritance.callSuper(&self.base, "addAttribute", .{ self.CHECKED, Inheritance.fieldPointer(BooleanFactory.getInstance().?, "TRUE_STRING").* });
    }
};

