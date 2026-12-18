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
// package org.allbinary.graphics.displayable.command

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const Command = @import("javax/microedition/lcdui/Command.zig").Command;
const StringUtil = @import("org/allbinary/logic/string/StringUtil.zig").StringUtil;

pub const MyCommandsFactory = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.graphics.displayable.command.MyCommandsFactory";
    pub const java_virtual = true;
    jdynamic: ?Object = null,
    NO_COMMAND: ?*Command = null,
    GAUGE_CHANGE: ?*Command = null,
    SET_DISPLAYABLE: ?*Command = null,
    PAUSE_COMMAND: ?*Command = null,
    RESUME_COMMAND: ?*Command = null,
    var instance: ?*MyCommandsFactory = null;

    // Static fields with runtime initializers: call staticInit once at startup
    pub fn staticInit() void {
        instance = MyCommandsFactory.create();
    }

    var jclinit_state: u8 = 0;
    pub fn jclinit() void {
        if (@atomicLoad(u8, &jclinit_state, .acquire) == 2) return;
        Inheritance.classInitEnter();
        if (jclinit_state != 0) {
            Inheritance.classInitExit();
            return;
        }
        jclinit_state = 1;
        defer {
            @atomicStore(u8, &jclinit_state, 2, .release);
            Inheritance.classInitExit();
        }
        staticInit();
    }

    fn initFields(this: *Self) void {
        this.NO_COMMAND = Inheritance.callStatic(Command, "create4", .{ Inheritance.fieldPointer(StringUtil.getInstance().?, "EMPTY_STRING").*, Inheritance.fieldPointer(StringUtil.getInstance().?, "EMPTY_STRING").*, -1, -1 });
        this.GAUGE_CHANGE = Inheritance.callStatic(Command, "create4", .{ String.literal("GAUGE_CHANGE"), Inheritance.fieldPointer(StringUtil.getInstance().?, "EMPTY_STRING").*, (jclinit_N65922: { Inheritance.clinit(Command); break :jclinit_N65922 Inheritance.Declaring(Command, "ITEM").ITEM; }), 1 });
        this.SET_DISPLAYABLE = Inheritance.callStatic(Command, "create4", .{ String.literal("Display"), Inheritance.fieldPointer(StringUtil.getInstance().?, "EMPTY_STRING").*, (jclinit_N66023: { Inheritance.clinit(Command); break :jclinit_N66023 Inheritance.Declaring(Command, "SCREEN").SCREEN; }), 2 });
        this.PAUSE_COMMAND = Inheritance.callStatic(Command, "create4", .{ String.literal("Pause"), Inheritance.fieldPointer(StringUtil.getInstance().?, "EMPTY_STRING").*, (jclinit_N66120: { Inheritance.clinit(Command); break :jclinit_N66120 Inheritance.Declaring(Command, "SCREEN").SCREEN; }), 0 });
        this.RESUME_COMMAND = Inheritance.callStatic(Command, "create4", .{ String.literal("Resume"), Inheritance.fieldPointer(StringUtil.getInstance().?, "EMPTY_STRING").*, (jclinit_N66217: { Inheritance.clinit(Command); break :jclinit_N66217 Inheritance.Declaring(Command, "SCREEN").SCREEN; }), 0 });
    }
    

    pub fn getInstance() ?*MyCommandsFactory {
        Self.jclinit();
        return Inheritance.upcast(?*MyCommandsFactory, Inheritance.upcast(?*MyCommandsFactory, MyCommandsFactory.instance));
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
};

