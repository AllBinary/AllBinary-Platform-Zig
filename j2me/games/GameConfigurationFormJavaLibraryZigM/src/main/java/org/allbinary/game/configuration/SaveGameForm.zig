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
const CommandListener = @import("javax/microedition/lcdui/CommandListener.zig").CommandListener;
const TextField = @import("javax/microedition/lcdui/TextField.zig").TextField;
const MIDPUtil = @import("org/allbinary/MIDPUtil.zig").MIDPUtil;
const GameCommandsFactory = @import("org/allbinary/game/commands/GameCommandsFactory.zig").GameCommandsFactory;
const BasicColor = @import("org/allbinary/graphics/color/BasicColor.zig").BasicColor;
const CommandForm = @import("org/allbinary/graphics/displayable/screen/CommandForm.zig").CommandForm;
const ABSystemWrapper = @import("org/allbinary/logic/ABSystemWrapper.zig").ABSystemWrapper;
const Long = @import("java/lang/Long.zig").Long;
const Exception = @import("java/lang/Exception.zig").Exception;

pub const SaveGameForm = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.game.configuration.SaveGameForm";
    base: CommandForm = undefined,
    meUtil: ?*MIDPUtil = null,
    var FORM: ?*CommandForm = null;

    // Static fields with runtime initializers: call staticInit once at startup
    pub fn staticInit() void {
        FORM = Inheritance.upcast(?*CommandForm, CommandForm.getNullCommandForm());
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

    fn initFields(this: *Self) void {
        this.meUtil = Inheritance.upcast(?*MIDPUtil, MIDPUtil.getInstance());
    }
    

    // throws Exception
    pub fn createForm(commandListener: ?*CommandListener, title: ?*String, backgrounBasicColor: ?*BasicColor, foregroundBasicColor: ?*BasicColor) ?*CommandForm {
        Self.jclinit();
        SaveGameForm.FORM = Inheritance.upcast(@TypeOf(SaveGameForm.FORM), Inheritance.callStatic(SaveGameForm, "create4", .{ commandListener, title, backgrounBasicColor, foregroundBasicColor }));
        return Inheritance.upcast(?*CommandForm, Inheritance.upcast(?*CommandForm, SaveGameForm.FORM));
    }
    

    pub fn getInstance() ?*CommandForm {
        Self.jclinit();
        return Inheritance.upcast(?*CommandForm, Inheritance.upcast(?*CommandForm, SaveGameForm.FORM));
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
        this.initFields();
        _ = Inheritance.call(Inheritance.fieldPointer(this, "logUtil").*.?, "putF", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(this, "commonStrings").*.?, "START").*, this, Inheritance.fieldPointer(Inheritance.fieldPointer(this, "commonStrings").*.?, "CONSTRUCTOR").* });
        const timeString: ?*String = Inheritance.upcast(?*String, String.valueOf(Inheritance.receiverOf(ABSystemWrapper.getInstance().?, "currentTimeMillis").currentTimeMillis()));
        _ = Inheritance.call(this.meUtil.?, "appendItem", .{ this, Inheritance.callStatic(TextField, "create4", .{ String.literal("Name: "), timeString, 30, (jclinit_N66386: { Inheritance.clinit(TextField); break :jclinit_N66386 Inheritance.Declaring(TextField, "ANY").ANY; }) }) });
        _ = Inheritance.call(this, "initCommands", .{ commandListener });
        Inheritance.bindOverrides(this);
    }
    

    pub fn initCommands(self: *Self, cmdListener: ?*CommandListener) void {
        const gameCommandsFactory: ?*GameCommandsFactory = Inheritance.upcast(?*GameCommandsFactory, GameCommandsFactory.getInstance());
        _ = Inheritance.receiver(self, "removeAllCommands").removeAllCommands();
        _ = Inheritance.call(self, "addCommand", .{ Inheritance.fieldPointer(gameCommandsFactory.?, "SAVE").* });
        _ = Inheritance.call(self, "addCommand", .{ Inheritance.fieldPointer(gameCommandsFactory.?, "CLOSE_AND_SHOW_GAME_CANVAS").* });
        _ = Inheritance.call(self, "setCommandListener", .{ cmdListener });
    }
};

