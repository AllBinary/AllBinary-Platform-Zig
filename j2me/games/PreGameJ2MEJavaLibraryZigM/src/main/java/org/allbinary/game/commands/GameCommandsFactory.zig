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
// package org.allbinary.game.commands

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const Command = @import("javax/microedition/lcdui/Command.zig").Command;
const CanvasStrings = @import("org/allbinary/graphics/displayable/CanvasStrings.zig").CanvasStrings;
const NullUtil = @import("org/allbinary/logic/NullUtil.zig").NullUtil;
const StringUtil = @import("org/allbinary/logic/string/StringUtil.zig").StringUtil;
const CommonStrings = @import("org/allbinary/string/CommonStrings.zig").CommonStrings;

pub const GameCommandsFactory = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.game.commands.GameCommandsFactory";
    pub const java_virtual = true;
    jdynamic: ?Object = null,
    TOGGLE_FULLSCREEN: ?*Command = null,
    TOGGLE_KEYBOARD: ?*Command = null,
    SET_MENU_DISPLAYABLE: ?*Command = null,
    APPLICATION_UPDATE: ?*Command = null,
    DISPLAY_ABOUT: ?*Command = null,
    OPEN_WEB_URL: ?*Command = null,
    CLOSE_OPTIONS: ?*Command = null,
    DISPLAY_OPTIONS: ?*Command = null,
    START_TRACE: ?*Command = null,
    STOP_TRACE: ?*Command = null,
    DEFAULT_OPTIONS: ?*Command = null,
    SHOW_GAME_CANVAS: ?*Command = null,
    CLOSE_AND_SHOW_GAME_CANVAS: ?*Command = null,
    QUIT_COMMAND: ?*Command = null,
    RESTART_COMMAND: ?*Command = null,
    DISPLAY_SAVE_FORM: ?*Command = null,
    SAVE: ?*Command = null,
    DISPLAY_LOAD_FORM: ?*Command = null,
    LOAD_FILE: ?*Command = null,
    DELETE_FILE: ?*Command = null,
    EXIT_COMMAND: ?*Command = null,
    EXIT_WITHOUT_PROGRESS_COMMAND: ?*Command = null,
    START_COMMAND: ?*Command = null,
    CONTINUE_COMMAND: ?*Command = null,
    SELECT_COMMAND: ?*Command = null,
    FEATURE_UPDATE: ?*Command = null,
    BUY_COMMAND: ?*Command = null,
    var instance: ?Object = null;

    // Static fields with runtime initializers: call staticInit once at startup
    pub fn staticInit() void {
        instance = Inheritance.upcast(?Object, Inheritance.fieldPointer(NullUtil.getInstance().?, "NULL_OBJECT").*);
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
        this.TOGGLE_FULLSCREEN = Inheritance.callStatic(Command, "create4", .{ String.literal("Toggle FullScreen"), Inheritance.fieldPointer(StringUtil.getInstance().?, "EMPTY_STRING").*, (jclinit_N65995: { Inheritance.clinit(Command); break :jclinit_N65995 Inheritance.Declaring(Command, "SCREEN").SCREEN; }), 1 });
        this.TOGGLE_KEYBOARD = Inheritance.callStatic(Command, "create4", .{ String.literal("Keyboard"), Inheritance.fieldPointer(StringUtil.getInstance().?, "EMPTY_STRING").*, (jclinit_N66092: { Inheritance.clinit(Command); break :jclinit_N66092 Inheritance.Declaring(Command, "SCREEN").SCREEN; }), 1 });
        this.SET_MENU_DISPLAYABLE = Inheritance.callStatic(Command, "create4", .{ String.literal("Set Menu Displayable"), Inheritance.fieldPointer(StringUtil.getInstance().?, "EMPTY_STRING").*, (jclinit_N66189: { Inheritance.clinit(Command); break :jclinit_N66189 Inheritance.Declaring(Command, "SCREEN").SCREEN; }), 1 });
        this.APPLICATION_UPDATE = Inheritance.callStatic(Command, "create4", .{ Inheritance.fieldPointer(CommonStrings.getInstance().?, "UPDATE").*, Inheritance.fieldPointer(StringUtil.getInstance().?, "EMPTY_STRING").*, (jclinit_N66306: { Inheritance.clinit(Command); break :jclinit_N66306 Inheritance.Declaring(Command, "SCREEN").SCREEN; }), 1 });
        this.DISPLAY_ABOUT = Inheritance.callStatic(Command, "create4", .{ Inheritance.fieldPointer(CanvasStrings.getInstance().?, "ABOUT").*, Inheritance.fieldPointer(StringUtil.getInstance().?, "EMPTY_STRING").*, (jclinit_N66423: { Inheritance.clinit(Command); break :jclinit_N66423 Inheritance.Declaring(Command, "SCREEN").SCREEN; }), 2 });
        this.OPEN_WEB_URL = Inheritance.callStatic(Command, "create4", .{ String.literal("Open Web URL"), Inheritance.fieldPointer(StringUtil.getInstance().?, "EMPTY_STRING").*, (jclinit_N66520: { Inheritance.clinit(Command); break :jclinit_N66520 Inheritance.Declaring(Command, "SCREEN").SCREEN; }), 2 });
        this.CLOSE_OPTIONS = Inheritance.callStatic(Command, "create4", .{ String.literal("Back"), Inheritance.fieldPointer(StringUtil.getInstance().?, "EMPTY_STRING").*, (jclinit_N66621: { Inheritance.clinit(Command); break :jclinit_N66621 Inheritance.Declaring(Command, "SCREEN").SCREEN; }), 1 });
        this.DISPLAY_OPTIONS = Inheritance.callStatic(Command, "create4", .{ Inheritance.fieldPointer(CanvasStrings.getInstance().?, "OPTIONS").*, Inheritance.fieldPointer(StringUtil.getInstance().?, "EMPTY_STRING").*, (jclinit_N66738: { Inheritance.clinit(Command); break :jclinit_N66738 Inheritance.Declaring(Command, "SCREEN").SCREEN; }), 2 });
        this.START_TRACE = Inheritance.callStatic(Command, "create4", .{ String.literal("Start Trace"), Inheritance.fieldPointer(StringUtil.getInstance().?, "EMPTY_STRING").*, (jclinit_N66835: { Inheritance.clinit(Command); break :jclinit_N66835 Inheritance.Declaring(Command, "SCREEN").SCREEN; }), 1 });
        this.STOP_TRACE = Inheritance.callStatic(Command, "create4", .{ String.literal("Stop Trace"), Inheritance.fieldPointer(StringUtil.getInstance().?, "EMPTY_STRING").*, (jclinit_N66932: { Inheritance.clinit(Command); break :jclinit_N66932 Inheritance.Declaring(Command, "SCREEN").SCREEN; }), 1 });
        this.DEFAULT_OPTIONS = Inheritance.callStatic(Command, "create4", .{ String.literal("Default"), Inheritance.fieldPointer(StringUtil.getInstance().?, "EMPTY_STRING").*, (jclinit_N67029: { Inheritance.clinit(Command); break :jclinit_N67029 Inheritance.Declaring(Command, "SCREEN").SCREEN; }), 1 });
        this.SHOW_GAME_CANVAS = Inheritance.callStatic(Command, "create4", .{ String.literal("Back to Game"), Inheritance.fieldPointer(StringUtil.getInstance().?, "EMPTY_STRING").*, (jclinit_N67126: { Inheritance.clinit(Command); break :jclinit_N67126 Inheritance.Declaring(Command, "SCREEN").SCREEN; }), 1 });
        this.CLOSE_AND_SHOW_GAME_CANVAS = Inheritance.callStatic(Command, "create4", .{ String.literal("Back"), Inheritance.fieldPointer(StringUtil.getInstance().?, "EMPTY_STRING").*, (jclinit_N67223: { Inheritance.clinit(Command); break :jclinit_N67223 Inheritance.Declaring(Command, "SCREEN").SCREEN; }), 1 });
        this.QUIT_COMMAND = Inheritance.callStatic(Command, "create4", .{ String.literal("Quit"), Inheritance.fieldPointer(StringUtil.getInstance().?, "EMPTY_STRING").*, (jclinit_N67320: { Inheritance.clinit(Command); break :jclinit_N67320 Inheritance.Declaring(Command, "STOP").STOP; }), 1 });
        this.RESTART_COMMAND = Inheritance.callStatic(Command, "create4", .{ String.literal("Restart"), Inheritance.fieldPointer(StringUtil.getInstance().?, "EMPTY_STRING").*, (jclinit_N67417: { Inheritance.clinit(Command); break :jclinit_N67417 Inheritance.Declaring(Command, "SCREEN").SCREEN; }), 0 });
        this.DISPLAY_SAVE_FORM = Inheritance.callStatic(Command, "create4", .{ String.literal("Save To"), Inheritance.fieldPointer(StringUtil.getInstance().?, "EMPTY_STRING").*, (jclinit_N67514: { Inheritance.clinit(Command); break :jclinit_N67514 Inheritance.Declaring(Command, "SCREEN").SCREEN; }), 3 });
        this.SAVE = Inheritance.callStatic(Command, "create4", .{ String.literal("Save"), Inheritance.fieldPointer(StringUtil.getInstance().?, "EMPTY_STRING").*, (jclinit_N67611: { Inheritance.clinit(Command); break :jclinit_N67611 Inheritance.Declaring(Command, "SCREEN").SCREEN; }), 3 });
        this.DISPLAY_LOAD_FORM = Inheritance.callStatic(Command, "create4", .{ String.literal("Load"), Inheritance.fieldPointer(StringUtil.getInstance().?, "EMPTY_STRING").*, (jclinit_N67708: { Inheritance.clinit(Command); break :jclinit_N67708 Inheritance.Declaring(Command, "SCREEN").SCREEN; }), 3 });
        this.LOAD_FILE = Inheritance.callStatic(Command, "create4", .{ String.literal("Load File"), Inheritance.fieldPointer(StringUtil.getInstance().?, "EMPTY_STRING").*, (jclinit_N67805: { Inheritance.clinit(Command); break :jclinit_N67805 Inheritance.Declaring(Command, "SCREEN").SCREEN; }), 3 });
        this.DELETE_FILE = Inheritance.callStatic(Command, "create4", .{ String.literal("Delete File"), Inheritance.fieldPointer(StringUtil.getInstance().?, "EMPTY_STRING").*, (jclinit_N67902: { Inheritance.clinit(Command); break :jclinit_N67902 Inheritance.Declaring(Command, "SCREEN").SCREEN; }), 1 });
        this.EXIT_COMMAND = Inheritance.callStatic(Command, "create4", .{ String.literal("Exit"), Inheritance.fieldPointer(StringUtil.getInstance().?, "EMPTY_STRING").*, (jclinit_N67999: { Inheritance.clinit(Command); break :jclinit_N67999 Inheritance.Declaring(Command, "EXIT").EXIT; }), 2 });
        this.EXIT_WITHOUT_PROGRESS_COMMAND = Inheritance.callStatic(Command, "create4", .{ String.literal("Exit Without Progress"), Inheritance.fieldPointer(StringUtil.getInstance().?, "EMPTY_STRING").*, (jclinit_N68096: { Inheritance.clinit(Command); break :jclinit_N68096 Inheritance.Declaring(Command, "EXIT").EXIT; }), 2 });
        this.START_COMMAND = Inheritance.callStatic(Command, "create4", .{ Inheritance.fieldPointer(CommonStrings.getInstance().?, "START").*, Inheritance.fieldPointer(StringUtil.getInstance().?, "EMPTY_STRING").*, (jclinit_N68213: { Inheritance.clinit(Command); break :jclinit_N68213 Inheritance.Declaring(Command, "SCREEN").SCREEN; }), 1 });
        this.CONTINUE_COMMAND = Inheritance.callStatic(Command, "create4", .{ String.literal("Continue"), Inheritance.fieldPointer(StringUtil.getInstance().?, "EMPTY_STRING").*, (jclinit_N68310: { Inheritance.clinit(Command); break :jclinit_N68310 Inheritance.Declaring(Command, "SCREEN").SCREEN; }), 1 });
        this.SELECT_COMMAND = Inheritance.callStatic(Command, "create4", .{ String.literal("Select"), Inheritance.fieldPointer(StringUtil.getInstance().?, "EMPTY_STRING").*, (jclinit_N68407: { Inheritance.clinit(Command); break :jclinit_N68407 Inheritance.Declaring(Command, "SCREEN").SCREEN; }), 1 });
        this.FEATURE_UPDATE = Inheritance.callStatic(Command, "create4", .{ String.literal("Feature Update"), Inheritance.fieldPointer(StringUtil.getInstance().?, "EMPTY_STRING").*, (jclinit_N68504: { Inheritance.clinit(Command); break :jclinit_N68504 Inheritance.Declaring(Command, "SCREEN").SCREEN; }), 1 });
        this.BUY_COMMAND = Inheritance.callStatic(Command, "create4", .{ String.literal("BUY"), Inheritance.fieldPointer(StringUtil.getInstance().?, "EMPTY_STRING").*, (jclinit_N68601: { Inheritance.clinit(Command); break :jclinit_N68601 Inheritance.Declaring(Command, "SCREEN").SCREEN; }), 1 });
    }
    

    pub fn getInstance() ?*GameCommandsFactory {
        Self.jclinit();
        if (Object.same(GameCommandsFactory.instance, Inheritance.fieldPointer(NullUtil.getInstance().?, "NULL_OBJECT").*)) {
            GameCommandsFactory.instance = Inheritance.upcast(@TypeOf(GameCommandsFactory.instance), GameCommandsFactory.create());
        }
        return Inheritance.upcast(?*GameCommandsFactory, Inheritance.upcast(?*GameCommandsFactory, Inheritance.cast(?*GameCommandsFactory, GameCommandsFactory.instance)));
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

