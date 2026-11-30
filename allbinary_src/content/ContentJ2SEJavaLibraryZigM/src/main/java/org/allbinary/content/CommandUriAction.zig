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
// package org.allbinary.content

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const Command = @import("javax/microedition/lcdui/Command.zig").Command;
const StdUtil = @import("org/allbinary/logic/StdUtil.zig").StdUtil;
const LogUtil = @import("org/allbinary/logic/communication/log/LogUtil.zig").LogUtil;
const CommonStrings = @import("org/allbinary/string/CommonStrings.zig").CommonStrings;
const ABHashtable = @import("org/allbinary/util/ABHashtable.zig").ABHashtable;
const Exception = @import("java/lang/Exception.zig").Exception;

pub const CommandUriAction = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.content.CommandUriAction";
    logUtil: ?*LogUtil = null,
    commonStrings: ?*CommonStrings = null,
    hashtable: ?*ABHashtable = null,
    var instance: ?*CommandUriAction = null;

    // Static fields with runtime initializers: call staticInit once at startup
    pub fn staticInit() void {
        instance = CommandUriAction.create();
    }

    var jclinit_done: bool = false;
    pub fn jclinit() void {
        if (jclinit_done) return;
        jclinit_done = true;
        staticInit();
    }

    fn initFields(this: *Self) void {
        this.logUtil = Inheritance.upcast(?*LogUtil, LogUtil.getInstance());
        this.commonStrings = Inheritance.upcast(?*CommonStrings, CommonStrings.getInstance());
        this.hashtable = Inheritance.upcast(?*ABHashtable, Inheritance.receiverOf(StdUtil.getInstance().?, "createHashtable").createHashtable());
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
    

    pub fn getInstance() ?*CommandUriAction {
        Self.jclinit();
        return Inheritance.upcast(?*CommandUriAction, Inheritance.upcast(?*CommandUriAction, CommandUriAction.instance));
    }
    

    pub fn add(self: *Self, command: ?*Command, url: ?*String) void {
        _ = Inheritance.call(self.hashtable.?, "put", .{ command, url });
    }
    

    pub fn process(self: *Self, command: ?*Command) void {
        _ = command;
        _ = &self;
        { // try
        }
        // catch (Exception e):
//             _ = Inheritance.call(self.logUtil.?, "put", .{ Inheritance.fieldPointer(self.commonStrings.?, "EXCEPTION").*, self, Inheritance.fieldPointer(self.commonStrings.?, "PROCESS").*, e });
    }
    

    pub fn getIntent(self: *Self, command: ?*Command) ?*Intent {
        const url: ?*String = Inheritance.upcast(?*String, Inheritance.cast(?*String, Inheritance.call(self.hashtable.?, "get", .{ command }))); _ = url;
        return Inheritance.upcast(?*Intent, Inheritance.upcast(?*Intent, Inheritance.fieldPointer(self, "intent").*));
    }
};

