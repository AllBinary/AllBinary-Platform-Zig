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
const Graphics = @import("javax/microedition/lcdui/Graphics.zig").Graphics;
const GameInfo = @import("org/allbinary/game/GameInfo.zig").GameInfo;
const GameCommandsFactory = @import("org/allbinary/game/commands/GameCommandsFactory.zig").GameCommandsFactory;
const GameCommandCanvas = @import("org/allbinary/game/displayable/canvas/GameCommandCanvas.zig").GameCommandCanvas;
const AllBinaryGameLayerManager = @import("org/allbinary/game/layer/AllBinaryGameLayerManager.zig").AllBinaryGameLayerManager;
const ColorFillBasePaintable = @import("org/allbinary/game/paint/ColorFillBasePaintable.zig").ColorFillBasePaintable;
const ColorFillPaintableFactory = @import("org/allbinary/game/paint/ColorFillPaintableFactory.zig").ColorFillPaintableFactory;
const HighScoreCommandsFactory = @import("org/allbinary/game/score/HighScoreCommandsFactory.zig").HighScoreCommandsFactory;
const HighScores = @import("org/allbinary/game/score/HighScores.zig").HighScores;
const HighScoresCanvasInputProcessor = @import("org/allbinary/game/score/HighScoresCanvasInputProcessor.zig").HighScoresCanvasInputProcessor;
const HighScoresCanvasInputProcessorFactoryInterface = @import("org/allbinary/game/score/HighScoresCanvasInputProcessorFactoryInterface.zig").HighScoresCanvasInputProcessorFactoryInterface;
const HighScoresFactoryInterface = @import("org/allbinary/game/score/HighScoresFactoryInterface.zig").HighScoresFactoryInterface;
const HighScoresHelperBase = @import("org/allbinary/game/score/HighScoresHelperBase.zig").HighScoresHelperBase;
const HighScoresPaintable = @import("org/allbinary/game/score/HighScoresPaintable.zig").HighScoresPaintable;
const HighScoresResultsListener = @import("org/allbinary/game/score/HighScoresResultsListener.zig").HighScoresResultsListener;
const NoHighScoresFactory = @import("org/allbinary/game/score/NoHighScoresFactory.zig").NoHighScoresFactory;
const NullHighScoresSingletonFactory = @import("org/allbinary/game/score/NullHighScoresSingletonFactory.zig").NullHighScoresSingletonFactory;
const BasicColorFactory = @import("org/allbinary/graphics/color/BasicColorFactory.zig").BasicColorFactory;
const NullPaintable = @import("org/allbinary/graphics/paint/NullPaintable.zig").NullPaintable;
const Paintable = @import("org/allbinary/graphics/paint/Paintable.zig").Paintable;
const SimpleTextPaintable = @import("org/allbinary/graphics/paint/SimpleTextPaintable.zig").SimpleTextPaintable;
const LogUtil = @import("org/allbinary/logic/communication/log/LogUtil.zig").LogUtil;
const StringMaker = @import("org/allbinary/logic/string/StringMaker.zig").StringMaker;
const CommonStrings = @import("org/allbinary/string/CommonStrings.zig").CommonStrings;
const SecondaryThreadPool = @import("org/allbinary/thread/SecondaryThreadPool.zig").SecondaryThreadPool;
const HighScoreRunnable = @import("org/allbinary/game/score/displayable/HighScoreRunnable.zig").HighScoreRunnable;
const Exception = @import("java/lang/Exception.zig").Exception;

pub const HighScoresCanvas = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.game.score.displayable.HighScoresCanvas";
    pub const java_interfaces = .{ HighScoresResultsListener };
    base: GameCommandCanvas = undefined,
    paintable: ?*Paintable = null,
    highScoreCommandsFactory: ?*HighScoreCommandsFactory = null,
    waitPaintable: ?*SimpleTextPaintable = null,
    highScoresPaintable: ?*HighScoresPaintable = null,
    highScoresFactoryInterface: ?*HighScoresFactoryInterface = null,
    colorFillPaintable: ?*ColorFillBasePaintable = null,
    highScoresHelper: ?*HighScoresHelperBase = null,
    gameInfo: ?*GameInfo = null,
    highScoresCanvasInputProcessor: ?*HighScoresCanvasInputProcessor = null,
    currentCommand: ?*Command = null,
    hasPainted: bool = false,
    // Implements HighScoresResultsListener
    pub const NAME: ?*String = String.literal("HighScoresCanvas");

    fn initFields(this: *Self) void {
        this.paintable = Inheritance.upcast(?*Paintable, NullPaintable.getInstance());
        this.highScoreCommandsFactory = Inheritance.upcast(?*HighScoreCommandsFactory, HighScoreCommandsFactory.getInstance());
        this.waitPaintable = Inheritance.callStatic(SimpleTextPaintable, "create2", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(this, "commonStrings").*.?, "PLEASE_WAIT_FOR_SERVER").*, Inheritance.fieldPointer(BasicColorFactory.getInstance().?, "WHITE").* });
        
        
        
        this.highScoresHelper = HighScoresHelperBase.create();
        
        
        this.currentCommand = Inheritance.upcast(?*Command, Inheritance.fieldPointer(this.highScoreCommandsFactory.?, "HIGH_SCORE_COMMANDS").*[@intCast(0)]);
        this.hasPainted = false;
    }
    

    pub fn create6(commandListener: ?*CommandListener, allBinaryGameLayerManager: ?*AllBinaryGameLayerManager, gameInfo: ?*GameInfo, paintable: ?*HighScoresPaintable, highScoresFactoryInterface: ?*HighScoresFactoryInterface, highScoresCanvasInputProcessorFactoryInterface: ?*HighScoresCanvasInputProcessorFactoryInterface) *Self {
        const this = allocator.create(Self) catch unreachable;
        this.* = .{};
        Inheritance.setDynamic(this);
        this.jinit6(commandListener, allBinaryGameLayerManager, gameInfo, paintable, highScoresFactoryInterface, highScoresCanvasInputProcessorFactoryInterface);
        return this;
    }

    pub fn jinit6(this: *Self, commandListener: ?*CommandListener, allBinaryGameLayerManager: ?*AllBinaryGameLayerManager, gameInfo: ?*GameInfo, paintable: ?*HighScoresPaintable, highScoresFactoryInterface: ?*HighScoresFactoryInterface, highScoresCanvasInputProcessorFactoryInterface: ?*HighScoresCanvasInputProcessorFactoryInterface) void {
        _ = &this;
        Inheritance.construct(&this.base, "create4", .{ commandListener, HighScoresCanvas.NAME, Inheritance.call(allBinaryGameLayerManager.?, "getBackgroundBasicColor", .{  }), Inheritance.call(allBinaryGameLayerManager.?, "getForegroundBasicColor", .{  }) });
        this.initFields();
        _ = Inheritance.call(Inheritance.fieldPointer(this, "logUtil").*.?, "putF", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(this, "commonStrings").*.?, "START").*, this, Inheritance.fieldPointer(Inheritance.fieldPointer(this, "commonStrings").*.?, "CONSTRUCTOR").* });
        this.highScoresPaintable = paintable;
        this.highScoresFactoryInterface = highScoresFactoryInterface;
        this.highScoresCanvasInputProcessor = Inheritance.upcast(@TypeOf(this.highScoresCanvasInputProcessor), Inheritance.call(highScoresCanvasInputProcessorFactoryInterface.?, "getInstance", .{ this }));
        this.gameInfo = gameInfo;
        _ = Inheritance.call(this.waitPaintable.?, "setBasicColorP", .{ Inheritance.call(allBinaryGameLayerManager.?, "getForegroundBasicColor", .{  }) });
        _ = Inheritance.call(Inheritance.call(this, "getHighScoresPaintable", .{  }).?, "setBasicColorP", .{ Inheritance.call(allBinaryGameLayerManager.?, "getForegroundBasicColor", .{  }) });
        this.colorFillPaintable = Inheritance.upcast(@TypeOf(this.colorFillPaintable), Inheritance.call(ColorFillPaintableFactory.getInstance().?, "getInstance", .{ Inheritance.call(allBinaryGameLayerManager.?, "getBackgroundBasicColor", .{  }), false }));
        if (@as(i32, @intCast(Inheritance.call(this.highScoresHelper.?, "getHighScoresArray", .{  }).len)) == @as(i32, @intCast(Inheritance.fieldPointer(NoHighScoresFactory.getInstance().?, "NO_HIGH_SCORES").*.len))) {
            _ = Inheritance.call(this, "setPaintable", .{ this.waitPaintable });
        } else {
            _ = Inheritance.call(Inheritance.fieldPointer(this, "logUtil").*.?, "putF", .{ String.literal("Show HighScores that are already loaded"), this, Inheritance.fieldPointer(Inheritance.fieldPointer(this, "commonStrings").*.?, "CONSTRUCTOR").* });
            _ = Inheritance.call(this, "updateCommand", .{ this.currentCommand });
            _ = Inheritance.call(this, "setPaintable", .{ Inheritance.call(this, "getHighScoresPaintable", .{  }) });
        }
        _ = Inheritance.call(SecondaryThreadPool.getInstance().?, "runTask", .{ Inheritance.callStatic(HighScoreRunnable, "create1", .{ this }) });
        Inheritance.bindOverrides(this);
    }
    

    pub fn initCommands(self: *Self, cmdListener: ?*CommandListener) void {
        _ = Inheritance.call(self, "removeAllCommands", .{  });
        _ = Inheritance.call(self, "addCommand", .{ Inheritance.fieldPointer(GameCommandsFactory.getInstance().?, "CLOSE_AND_SHOW_GAME_CANVAS").* });
        _ = Inheritance.call(self, "setCommandListener", .{ cmdListener });
    }
    

    pub fn open(self: *Self) void {
        _ = Inheritance.callSuper(&self.base, "open", .{  });
        _ = Inheritance.call(self.highScoresCanvasInputProcessor.?, "open", .{  });
    }
    

    // throws Exception
    pub fn close(self: *Self) void {
        _ = Inheritance.callSuper(&self.base, "close", .{  });
        _ = Inheritance.call(self.highScoresCanvasInputProcessor.?, "close", .{  });
    }
    

    pub fn paint(self: *Self, graphics: ?*Graphics) void {
        _ = Inheritance.call(self.colorFillPaintable.?, "paint", .{ graphics });
        _ = Inheritance.call(self.paintable.?, "paint", .{ graphics });
        if (!Object.same(self.waitPaintable, self.paintable)) {
            _ = Inheritance.call(self.highScoresCanvasInputProcessor.?, "paint", .{ graphics });
        }
        _ = Inheritance.callSuper(&self.base, "paint", .{ graphics });
        self.hasPainted = true;
    }
    

    pub fn executeUpdate(self: *Self) void {
        { // try
            _ = Inheritance.call(self.highScoresFactoryInterface.?, "fetchHighScores", .{ Inheritance.call(self, "getGameInfo", .{  }), self });
        }
        // catch (Exception e):
//             _ = Inheritance.call(Inheritance.fieldPointer(self, "logUtil").*.?, "put", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "EXCEPTION").*, self, Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "UPDATE").*, e });
    }
    

    pub fn getHighScoresPaintable(self: *Self) ?*HighScoresPaintable {
        return Inheritance.upcast(?*HighScoresPaintable, self.highScoresPaintable);
    }
    

    pub fn setHighScoresArray(self: *Self, highScoresArray: []?*HighScores) void {
        { // try
            if (!Object.isNull(highScoresArray)) {
                _ = Inheritance.call(Inheritance.fieldPointer(self, "logUtil").*.?, "putF", .{ Object.toString(Object.of(Inheritance.call(Inheritance.call(StringMaker.create(), "append", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "START").* }).?, "appendint", .{ @as(i32, @intCast(highScoresArray.len)) }))), self, String.literal("setHighScoresArray") });
            } else {
                _ = Inheritance.call(Inheritance.fieldPointer(self, "logUtil").*.?, "putF", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "START").*, self, String.literal("setHighScoresArray") });
            }
            _ = Inheritance.call(self.highScoresHelper.?, "setHighScoresArray", .{ highScoresArray });
            _ = Inheritance.call(self, "updateCommand", .{ self.currentCommand });
            _ = Inheritance.call(self, "setPaintable", .{ Inheritance.call(self, "getHighScoresPaintable", .{  }) });
        }
        // catch (Exception e):
//             _ = Inheritance.call(Inheritance.fieldPointer(self, "logUtil").*.?, "put", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "EXCEPTION").*, self, Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "UPDATE").*, e });
    }
    

    // throws Exception
    pub fn updateCommand(self: *Self, command: ?*Command) void {
        _ = Inheritance.call(Inheritance.fieldPointer(self, "logUtil").*.?, "putF", .{ Object.toString(Object.of(Inheritance.call(Inheritance.call(StringMaker.create(), "append", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "START").* }).?, "append", .{ Inheritance.call(Inheritance.fieldPointer(self, "stringUtil").*.?, "toString", .{ command }) }))), self, Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "UPDATE").* });
        const gameCommandsFactory: ?*GameCommandsFactory = Inheritance.upcast(?*GameCommandsFactory, GameCommandsFactory.getInstance());
        if (Inheritance.call(self.highScoreCommandsFactory.?, "isHighScoreCommand", .{ command })) {
            const index: i32 = Inheritance.call(self.highScoreCommandsFactory.?, "getIndex", .{ command });
            var nextIndex: i32 = index + 1;
            const highScoresArray: []?*HighScores = Inheritance.call(self.highScoresHelper.?, "getHighScoresArray", .{  });
            if (nextIndex >= @as(i32, @intCast(highScoresArray.len))) {
                nextIndex = 0;
            }
            if (@as(i32, @intCast(highScoresArray.len)) > 0) {
                _ = Inheritance.call(Inheritance.call(self, "getHighScoresPaintable", .{  }).?, "setHighScores", .{ highScoresArray[@intCast(index)] });
            } else {
                _ = Inheritance.call(Inheritance.call(self, "getHighScoresPaintable", .{  }).?, "setHighScores", .{ NullHighScoresSingletonFactory.getInstance() });
            }
            if (index != nextIndex) {
                _ = Inheritance.call(self, "removeAllCommands", .{  });
                _ = Inheritance.call(self, "addCommand", .{ Inheritance.fieldPointer(gameCommandsFactory.?, "CLOSE_AND_SHOW_GAME_CANVAS").* });
                _ = Inheritance.call(self, "addCommand", .{ Inheritance.fieldPointer(self.highScoreCommandsFactory.?, "HIGH_SCORE_COMMANDS").*[@intCast(nextIndex)] });
            }
        }
        self.currentCommand = command;
        _ = Inheritance.call(self, "close", .{  });
        _ = Inheritance.callSuper(&self.base, "initMenu", .{  });
        _ = Inheritance.call(self, "open", .{  });
        _ = Inheritance.call(Inheritance.fieldPointer(self, "repaintBehavior").*.?, "onChangeRepaint", .{ self });
    }
    

    pub fn getGameInfo(self: *Self) ?*GameInfo {
        return Inheritance.upcast(?*GameInfo, self.gameInfo);
    }
    

    pub fn setPaintable(self: *Self, paintable: ?*Paintable) void {
        self.paintable = paintable;
        _ = Inheritance.call(Inheritance.fieldPointer(self, "repaintBehavior").*.?, "onChangeRepaint", .{ self });
    }
};

