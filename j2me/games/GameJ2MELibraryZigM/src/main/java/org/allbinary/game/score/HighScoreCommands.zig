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
// package org.allbinary.game.score

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const Command = @import("javax/microedition/lcdui/Command.zig").Command;
const StringUtil = @import("org/allbinary/logic/string/StringUtil.zig").StringUtil;

pub const HighScoreCommands = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.game.score.HighScoreCommands";
    pub const java_virtual = true;
    jdynamic: ?Object = null,
    DISPLAY: ?*Command = null,
    PERSONAL: ?*Command = null,
    WORLD: ?*Command = null,
    var instance: ?*HighScoreCommands = null;

    // Static fields with runtime initializers: call staticInit once at startup
    pub fn staticInit() void {
        instance = HighScoreCommands.create();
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
        this.DISPLAY = Inheritance.callStatic(Command, "create4", .{ String.literal("Scores"), Inheritance.fieldPointer(StringUtil.getInstance().?, "EMPTY_STRING").*, (jclinit_N65806: { Inheritance.clinit(Command); break :jclinit_N65806 Inheritance.Declaring(Command, "SCREEN").SCREEN; }), 1 });
        this.PERSONAL = Inheritance.callStatic(Command, "create4", .{ String.literal("Personal"), Inheritance.fieldPointer(StringUtil.getInstance().?, "EMPTY_STRING").*, (jclinit_N65903: { Inheritance.clinit(Command); break :jclinit_N65903 Inheritance.Declaring(Command, "SCREEN").SCREEN; }), 1 });
        this.WORLD = Inheritance.callStatic(Command, "create4", .{ String.literal("World"), Inheritance.fieldPointer(StringUtil.getInstance().?, "EMPTY_STRING").*, (jclinit_N66000: { Inheritance.clinit(Command); break :jclinit_N66000 Inheritance.Declaring(Command, "SCREEN").SCREEN; }), 1 });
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
    

    pub fn getInstance() ?*HighScoreCommands {
        Self.jclinit();
        return Inheritance.upcast(?*HighScoreCommands, Inheritance.upcast(?*HighScoreCommands, HighScoreCommands.instance));
    }
};

