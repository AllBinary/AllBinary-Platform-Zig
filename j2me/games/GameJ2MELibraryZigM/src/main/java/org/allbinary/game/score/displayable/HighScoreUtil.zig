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
// package org.allbinary.game.score.displayable

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const Command = @import("javax/microedition/lcdui/Command.zig").Command;
const CommandListener = @import("javax/microedition/lcdui/CommandListener.zig").CommandListener;
const GameInfo = @import("org/allbinary/game/GameInfo.zig").GameInfo;
const HighScore = @import("org/allbinary/game/score/HighScore.zig").HighScore;
const HighScoreNamePersistanceSingleton = @import("org/allbinary/game/score/HighScoreNamePersistanceSingleton.zig").HighScoreNamePersistanceSingleton;
const HighScores = @import("org/allbinary/game/score/HighScores.zig").HighScores;
const HighScoresFactoryInterface = @import("org/allbinary/game/score/HighScoresFactoryInterface.zig").HighScoresFactoryInterface;
const HighScoresHelperBaseInterface = @import("org/allbinary/game/score/HighScoresHelperBaseInterface.zig").HighScoresHelperBaseInterface;
const HighScoresResultsListener = @import("org/allbinary/game/score/HighScoresResultsListener.zig").HighScoresResultsListener;
const MyCanvas = @import("org/allbinary/graphics/displayable/MyCanvas.zig").MyCanvas;
const LogUtil = @import("org/allbinary/logic/communication/log/LogUtil.zig").LogUtil;
const StringMaker = @import("org/allbinary/logic/string/StringMaker.zig").StringMaker;
const StringUtil = @import("org/allbinary/logic/string/StringUtil.zig").StringUtil;
const AbeClientInformationInterface = @import("org/allbinary/logic/system/security/licensing/AbeClientInformationInterface.zig").AbeClientInformationInterface;
const CommonStrings = @import("org/allbinary/string/CommonStrings.zig").CommonStrings;
const Exception = @import("java/lang/Exception.zig").Exception;

pub const HighScoreUtil = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.game.score.displayable.HighScoreUtil";
    pub const java_virtual = true;
    pub const java_interfaces = .{ HighScoresResultsListener };
    jdynamic: ?Object = null,
    logUtil: ?*LogUtil = null,
    commonStrings: ?*CommonStrings = null,
    highScoresFactoryInterface: ?*HighScoresFactoryInterface = null,
    highScoresArray: []?*HighScores = &.{},
    highScore: ?*HighScore = null,
    abeClientInformation: ?*AbeClientInformationInterface = null,
    gameInfo: ?*GameInfo = null,
    highScoresHelper: ?*HighScoresHelperBaseInterface = null,
    firstTime: bool = false,
    // Implements HighScoresResultsListener
    pub var SUBMIT_TEXTBOX_COMMAND: ?*Command = null;

    // Static fields with runtime initializers: call staticInit once at startup
    pub fn staticInit() void {
        SUBMIT_TEXTBOX_COMMAND = Inheritance.callStatic(Command, "create4", .{ String.literal("Submit"), Inheritance.fieldPointer(StringUtil.getInstance().?, "EMPTY_STRING").*, (jclinit_N66208: { Inheritance.clinit(Command); break :jclinit_N66208 Inheritance.Declaring(Command, "SCREEN").SCREEN; }), 1 });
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
        this.logUtil = Inheritance.upcast(?*LogUtil, LogUtil.getInstance());
        this.commonStrings = Inheritance.upcast(?*CommonStrings, CommonStrings.getInstance());
        
        
        
        
        
        
        this.firstTime = true;
    }
    

    pub fn create7(highScoresFactoryInterface: ?*HighScoresFactoryInterface, highScoresHelper: ?*HighScoresHelperBaseInterface, abeClientInformation: ?*AbeClientInformationInterface, gameInfo: ?*GameInfo, cmdListener: ?*CommandListener, name: ?*String, highScore: ?*HighScore) *Self {
        Self.jclinit();
        const this = allocator.create(Self) catch unreachable;
        this.* = .{};
        Inheritance.setDynamic(this);
        this.jinit7(highScoresFactoryInterface, highScoresHelper, abeClientInformation, gameInfo, cmdListener, name, highScore);
        return this;
    }

    pub fn jinit7(this: *Self, highScoresFactoryInterface: ?*HighScoresFactoryInterface, highScoresHelper: ?*HighScoresHelperBaseInterface, abeClientInformation: ?*AbeClientInformationInterface, gameInfo: ?*GameInfo, cmdListener: ?*CommandListener, name: ?*String, highScore: ?*HighScore) void {
        _ = &this;
        _ = cmdListener;
        _ = name;
        this.initFields();
        this.highScoresFactoryInterface = highScoresFactoryInterface;
        this.highScoresHelper = highScoresHelper;
        this.highScoresArray = Inheritance.upcast(@TypeOf(this.highScoresArray), Inheritance.call(this.highScoresHelper.?, "getHighScoresArray", .{  }));
        this.highScore = highScore;
        this.abeClientInformation = abeClientInformation;
        this.gameInfo = gameInfo;
    }
    

    pub fn setHighScoresArray(self: *Self, highScoresArray: []?*HighScores) void {
        self.highScoresArray = highScoresArray;
        self.firstTime = false;
        _ = Inheritance.call(self, "saveHighScore", .{  });
    }
    

    pub fn update(self: *Self, name: ?*String) void {
        _ = Inheritance.call(HighScoreNamePersistanceSingleton.getInstance().?, "save", .{ self.abeClientInformation, self.gameInfo, name });
        _ = Inheritance.call(self.highScore.?, "setName", .{ name });
    }
    

    pub fn saveHighScore(self: *Self) void {
        _ = Inheritance.call(self.logUtil.?, "putF", .{ Object.toString(Object.of(Inheritance.call(Inheritance.call(StringMaker.create(), "append", .{ Inheritance.fieldPointer(self.commonStrings.?, "START").* }).?, "append", .{ Inheritance.call(StringUtil.getInstance().?, "toString", .{ self.highScore }) }))), self, String.literal("saveHighScore") });
        const size: i32 = @as(i32, @intCast(self.highScoresArray.len));
        if (self.firstTime and size == 0) {
            _ = Inheritance.call(self.logUtil.?, "putF", .{ String.literal("Games canvas did not give us any HighScores"), self, String.literal("saveHighScore") });
            _ = Inheritance.call(self.highScoresFactoryInterface.?, "fetchHighScores", .{ self.gameInfo, self });
            return;
        }
        var highScores: ?*HighScores = null;
        var highScoresAsString: ?*String = null;
        {
            var index: i32 = 0;
            while (index < size) : (index += 1) {
            highScores = Inheritance.upcast(@TypeOf(highScores), self.highScoresArray[@intCast(index)]);
            _ = Inheritance.call(highScores.?, "addHighScore", .{ self.highScore });
            highScoresAsString = Inheritance.upcast(@TypeOf(highScoresAsString), Object.toString(Object.of(highScores)));
            _ = Inheritance.call(self.logUtil.?, "putF", .{ Object.toString(Object.of(Inheritance.call(Inheritance.call(StringMaker.create(), "append", .{ String.literal("Added/Adding Score: ") }).?, "append", .{ highScoresAsString }))), self, String.literal("saveHighScore") });
            }
        }
        _ = Inheritance.call(self.highScoresHelper.?, "setHighScoresArray", .{ self.highScoresArray });
    }
    

    pub fn submit(self: *Self, myCanvas: ?*MyCanvas) void {
        _ = &self;
        const commandListener: ?*CommandListener = Inheritance.upcast(?*CommandListener, Inheritance.call(myCanvas.?, "getCustomCommandListener", .{  }));
        _ = Inheritance.call(commandListener.?, "commandAction", .{ HighScoreUtil.SUBMIT_TEXTBOX_COMMAND, myCanvas });
    }
};

