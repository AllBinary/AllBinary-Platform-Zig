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
// package org.allbinary.game.configuration

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const Choice = @import("javax/microedition/lcdui/Choice.zig").Choice;
const Command = @import("javax/microedition/lcdui/Command.zig").Command;
const CommandListener = @import("javax/microedition/lcdui/CommandListener.zig").CommandListener;
const GameCommandsFactory = @import("org/allbinary/game/commands/GameCommandsFactory.zig").GameCommandsFactory;
const GameFeatureFormUtil = @import("org/allbinary/game/configuration/feature/GameFeatureFormUtil.zig").GameFeatureFormUtil;
const InGameFeatureChoiceGroups = @import("org/allbinary/game/configuration/feature/InGameFeatureChoiceGroups.zig").InGameFeatureChoiceGroups;
const BasicColor = @import("org/allbinary/graphics/color/BasicColor.zig").BasicColor;
const CommandForm = @import("org/allbinary/graphics/displayable/screen/CommandForm.zig").CommandForm;
const StringUtil = @import("org/allbinary/logic/string/StringUtil.zig").StringUtil;
const Exception = @import("java/lang/Exception.zig").Exception;

pub const InGameOptionsForm = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.game.configuration.InGameOptionsForm";
    base: CommandForm = undefined,
    pub var DISPLAY: ?*Command = null;
    pub var SAVE: ?*Command = null;
    pub var DEFAULT: ?*Command = null;

    // Static fields with runtime initializers: call staticInit once at startup
    pub fn staticInit() void {
        DISPLAY = Inheritance.callStatic(Command, "create4", .{ String.literal("Options In Game"), Inheritance.fieldPointer(StringUtil.getInstance().?, "EMPTY_STRING").*, (jclinit_N65928: { Inheritance.clinit(Command); break :jclinit_N65928 Inheritance.Declaring(Command, "SCREEN").SCREEN; }), 1 });
        SAVE = Inheritance.callStatic(Command, "create4", .{ String.literal("Save"), Inheritance.fieldPointer(StringUtil.getInstance().?, "EMPTY_STRING").*, (jclinit_N66029: { Inheritance.clinit(Command); break :jclinit_N66029 Inheritance.Declaring(Command, "SCREEN").SCREEN; }), 1 });
        DEFAULT = Inheritance.callStatic(Command, "create4", .{ String.literal("Default"), Inheritance.fieldPointer(StringUtil.getInstance().?, "EMPTY_STRING").*, (jclinit_N66130: { Inheritance.clinit(Command); break :jclinit_N66130 Inheritance.Declaring(Command, "SCREEN").SCREEN; }), 1 });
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
        Inheritance.clinit(CommandForm);
        staticInit();
    }
    

    pub fn create4(commandListener: ?*CommandListener, title: ?*String, backgrounBasicColor: ?*BasicColor, foregroundBasicColor: ?*BasicColor) *Self {
        Self.jclinit();
        const this = allocator.create(Self) catch unreachable;
        this.* = .{};
        Inheritance.setDynamic(this);
        this.jinit4(commandListener, title, backgrounBasicColor, foregroundBasicColor);
        return this;
    }

    pub fn jinit4(this: *Self, commandListener: ?*CommandListener, title: ?*String, backgrounBasicColor: ?*BasicColor, foregroundBasicColor: ?*BasicColor) void {
        _ = &this;
        Inheritance.construct(&this.base, "create4", .{ commandListener, title, backgrounBasicColor, foregroundBasicColor });
        _ = Inheritance.call(Inheritance.fieldPointer(this, "logUtil").*.?, "putF", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(this, "commonStrings").*.?, "START").*, this, Inheritance.fieldPointer(Inheritance.fieldPointer(this, "commonStrings").*.?, "CONSTRUCTOR").* });
        const gameFeatureFormUtil: ?*GameFeatureFormUtil = Inheritance.upcast(?*GameFeatureFormUtil, GameFeatureFormUtil.getInstance());
        _ = Inheritance.call(gameFeatureFormUtil.?, "addChoiceGroup", .{ this, Inheritance.receiverOf(InGameFeatureChoiceGroups.getExclusiveInstance().?, "get").get(), (jclinit_N66379: { Inheritance.clinit(Choice); break :jclinit_N66379 Inheritance.Declaring(Choice, "EXCLUSIVE").EXCLUSIVE; }) });
        _ = Inheritance.call(gameFeatureFormUtil.?, "addChoiceGroup", .{ this, Inheritance.receiverOf(InGameFeatureChoiceGroups.getMultipleInstance().?, "get").get(), (jclinit_N66445: { Inheritance.clinit(Choice); break :jclinit_N66445 Inheritance.Declaring(Choice, "MULTIPLE").MULTIPLE; }) });
        _ = Inheritance.call(this, "initCommands", .{ commandListener });
        Inheritance.bindOverrides(this);
    }
    

    pub fn initCommands(self: *Self, cmdListener: ?*CommandListener) void {
        _ = Inheritance.receiver(self, "removeAllCommands").removeAllCommands();
        _ = Inheritance.call(self, "addCommand", .{ Inheritance.fieldPointer(GameCommandsFactory.getInstance().?, "CLOSE_AND_SHOW_GAME_CANVAS").* });
        _ = Inheritance.call(self, "addCommand", .{ InGameOptionsForm.DEFAULT });
        _ = Inheritance.call(self, "setCommandListener", .{ cmdListener });
    }
};

