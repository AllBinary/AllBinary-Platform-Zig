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
// package org.allbinary.log

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const BasicArrayList = @import("org/allbinary/util/BasicArrayList.zig").BasicArrayList;
const BasicArrayListD = @import("org/allbinary/util/BasicArrayListD.zig").BasicArrayListD;
const StdUtil = @import("org/allbinary/logic/StdUtil.zig").StdUtil;

pub const LOGGING = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.log.LOGGING";
    name: ?*String = null,
    var logging: ?*BasicArrayList = null;
    pub var GRAPHICSPAINT: ?*LOGGING = null;
    pub var GRAPHICSCREATION: ?*LOGGING = null;
    pub var GRAPHICSDELETION: ?*LOGGING = null;
    pub var LOADINGERROR: ?*LOGGING = null;
    pub var MENUEVENT: ?*LOGGING = null;
    pub var MOUSEEVENT: ?*LOGGING = null;
    pub var KEYEVENT: ?*LOGGING = null;
    pub var ACTIONEVENT: ?*LOGGING = null;
    pub var ADJUSTMENTEVENT: ?*LOGGING = null;
    pub var COMPONENTEVENT: ?*LOGGING = null;
    pub var CONTAINEREVENT: ?*LOGGING = null;
    pub var FOCUSEVENT: ?*LOGGING = null;
    pub var HIERARCHYEVENT: ?*LOGGING = null;
    pub var INPUTEVENT: ?*LOGGING = null;
    pub var INVOCATIONEVENT: ?*LOGGING = null;
    pub var ITEMEVENT: ?*LOGGING = null;
    pub var PAINTEVENT: ?*LOGGING = null;
    pub var TEXTEVENT: ?*LOGGING = null;
    pub var WINDOWEVENT: ?*LOGGING = null;

    // Static fields with runtime initializers: call staticInit once at startup
    pub fn staticInit() void {
        logging = Inheritance.upcast(?*BasicArrayList, BasicArrayListD.create());
        GRAPHICSPAINT = Inheritance.callStatic(LOGGING, "create1", .{ String.literal("Graphics Paint") });
        GRAPHICSCREATION = Inheritance.callStatic(LOGGING, "create1", .{ String.literal("Graphics Creation") });
        GRAPHICSDELETION = Inheritance.callStatic(LOGGING, "create1", .{ String.literal("Graphics Deletion") });
        LOADINGERROR = Inheritance.callStatic(LOGGING, "create1", .{ String.literal("Loading Error") });
        MENUEVENT = Inheritance.callStatic(LOGGING, "create1", .{ String.literal("Menu Action Event") });
        MOUSEEVENT = Inheritance.callStatic(LOGGING, "create1", .{ String.literal("Mouse Action Event") });
        KEYEVENT = Inheritance.callStatic(LOGGING, "create1", .{ String.literal("Keyboard Action Event") });
        ACTIONEVENT = Inheritance.callStatic(LOGGING, "create1", .{ String.literal("Action Event") });
        ADJUSTMENTEVENT = Inheritance.callStatic(LOGGING, "create1", .{ String.literal("Adjustment Action Event") });
        COMPONENTEVENT = Inheritance.callStatic(LOGGING, "create1", .{ String.literal("Component Action Event") });
        CONTAINEREVENT = Inheritance.callStatic(LOGGING, "create1", .{ String.literal("Container Action Event") });
        FOCUSEVENT = Inheritance.callStatic(LOGGING, "create1", .{ String.literal("Focus Action Event") });
        HIERARCHYEVENT = Inheritance.callStatic(LOGGING, "create1", .{ String.literal("Hierarchy Action Event") });
        INPUTEVENT = Inheritance.callStatic(LOGGING, "create1", .{ String.literal("Input Action Event") });
        INVOCATIONEVENT = Inheritance.callStatic(LOGGING, "create1", .{ String.literal("Invocation Action Event") });
        ITEMEVENT = Inheritance.callStatic(LOGGING, "create1", .{ String.literal("Item Action Event") });
        PAINTEVENT = Inheritance.callStatic(LOGGING, "create1", .{ String.literal("Paint Action Event") });
        TEXTEVENT = Inheritance.callStatic(LOGGING, "create1", .{ String.literal("Text Action Event") });
        WINDOWEVENT = Inheritance.callStatic(LOGGING, "create1", .{ String.literal("Window Action Event") });
    }

    var jclinit_done: bool = false;
    pub fn jclinit() void {
        if (jclinit_done) return;
        jclinit_done = true;
        staticInit();
    }

    fn initFields(this: *Self) void {
        _ = this;
        
    }
    

    pub fn create1(value: ?*String) *Self {
        Self.jclinit();
        const this = allocator.create(Self) catch unreachable;
        this.* = .{};
        Inheritance.setDynamic(this);
        this.jinit1(value);
        return this;
    }

    pub fn jinit1(this: *Self, value: ?*String) void {
        _ = &this;
        this.initFields();
        this.name = value;
        _ = Inheritance.call(LOGGING.logging.?, "add", .{ value });
    }
    

    pub fn contains(logType: ?*LOGGING) bool {
        Self.jclinit();
        return Inheritance.call(LOGGING.logging.?, "contains", .{ Object.toString(Object.of(logType)) });
    }
    

    pub fn toString(self: *Self) ?*String {
        return Inheritance.upcast(?*String, self.name);
    }
};

