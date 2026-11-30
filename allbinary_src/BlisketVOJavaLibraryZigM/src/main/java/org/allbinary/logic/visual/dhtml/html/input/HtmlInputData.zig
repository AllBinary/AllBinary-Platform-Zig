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

pub const HtmlInputData = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.logic.visual.dhtml.html.input.HtmlInputData";
    TEXT: ?*String = null,
    RADIO: ?*String = null,
    CHECKBOX: ?*String = null,
    HIDDEN: ?*String = null,
    IMAGE: ?*String = null,
    PASSWORD: ?*String = null,
    RESET: ?*String = null,
    SUBMIT: ?*String = null,
    TYPES: []?*String = &.{},
    var instance: ?*HtmlInputData = null;

    // Static fields with runtime initializers: call staticInit once at startup
    pub fn staticInit() void {
        instance = HtmlInputData.create();
    }

    var jclinit_done: bool = false;
    pub fn jclinit() void {
        if (jclinit_done) return;
        jclinit_done = true;
        staticInit();
    }

    fn initFields(this: *Self) void {
        this.TEXT = String.literal("text");
        this.RADIO = String.literal("radio");
        this.CHECKBOX = String.literal("checkbox");
        this.HIDDEN = String.literal("hidden");
        this.IMAGE = String.literal("image");
        this.PASSWORD = String.literal("password");
        this.RESET = String.literal("reset");
        this.SUBMIT = String.literal("submit");
        this.TYPES = @constCast(&[_]?*String{ Inheritance.upcast(?*String, this.TEXT), Inheritance.upcast(?*String, this.RADIO), Inheritance.upcast(?*String, this.CHECKBOX), Inheritance.upcast(?*String, this.HIDDEN), Inheritance.upcast(?*String, this.IMAGE), Inheritance.upcast(?*String, this.PASSWORD), Inheritance.upcast(?*String, this.RADIO), Inheritance.upcast(?*String, this.RESET), Inheritance.upcast(?*String, this.SUBMIT) })[0..];
    }

    pub fn create() *Self {
        Self.jclinit();
        const this = allocator.create(Self) catch unreachable;
        this.* = .{};
        Inheritance.setDynamic(this);
        this.jinit();
        return this;
    }

    pub fn jinit(this: *Self) void {
        _ = &this;
        this.initFields();
    }
    

    pub fn getInstance() ?*HtmlInputData {
        Self.jclinit();
        return Inheritance.upcast(?*HtmlInputData, Inheritance.upcast(?*HtmlInputData, HtmlInputData.instance));
    }
};

