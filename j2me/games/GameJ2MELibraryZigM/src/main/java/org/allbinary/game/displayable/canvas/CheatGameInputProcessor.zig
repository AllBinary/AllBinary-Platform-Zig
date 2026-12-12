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
// package org.allbinary.game.displayable.canvas

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const GameKeyFactory = @import("org/allbinary/game/input/GameKeyFactory.zig").GameKeyFactory;
const PlayerGameInput = @import("org/allbinary/game/input/PlayerGameInput.zig").PlayerGameInput;
const GameKeyEvent = @import("org/allbinary/game/input/event/GameKeyEvent.zig").GameKeyEvent;
const GameKeyEventUtil = @import("org/allbinary/game/input/event/GameKeyEventUtil.zig").GameKeyEventUtil;
const AllBinaryGameLayerManager = @import("org/allbinary/game/layer/AllBinaryGameLayerManager.zig").AllBinaryGameLayerManager;
const SpecialGameInputFactory = @import("org/allbinary/game/layer/special/SpecialGameInputFactory.zig").SpecialGameInputFactory;
const SpecialGameInputInterface = @import("org/allbinary/game/layer/special/SpecialGameInputInterface.zig").SpecialGameInputInterface;
const StringMaker = @import("org/allbinary/logic/string/StringMaker.zig").StringMaker;
const BasicArrayList = @import("org/allbinary/util/BasicArrayList.zig").BasicArrayList;
const BasicArrayListD = @import("org/allbinary/util/BasicArrayListD.zig").BasicArrayListD;
const AllBinaryGameCanvas = @import("org/allbinary/game/displayable/canvas/AllBinaryGameCanvas.zig").AllBinaryGameCanvas;
const Exception = @import("java/lang/Exception.zig").Exception;

pub const CheatGameInputProcessor = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.game.displayable.canvas.CheatGameInputProcessor";
    base: PlayerGameInput = undefined,
    PROCESS_GAME: ?*String = null,
    gameCanvas: ?*AllBinaryGameCanvas = null,
    gameKeyFactory: ?*GameKeyFactory = null,
    pub var inputProcessor: ?*SpecialGameInputInterface = null;

    // Static fields with runtime initializers: call staticInit once at startup
    pub fn staticInit() void {
        inputProcessor = Inheritance.upcast(?*SpecialGameInputInterface, (jclinit_N66000: { Inheritance.clinit(SpecialGameInputFactory); break :jclinit_N66000 Inheritance.Declaring(SpecialGameInputFactory, "NO_SPECIAL_GAME_INPUT").NO_SPECIAL_GAME_INPUT; }));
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
        Inheritance.clinit(PlayerGameInput);
        staticInit();
    }

    fn initFields(this: *Self) void {
        this.PROCESS_GAME = String.literal("processGame");
        
        this.gameKeyFactory = Inheritance.upcast(?*GameKeyFactory, GameKeyFactory.getInstance());
    }
    

    pub fn create1(gameCanvas: ?*AllBinaryGameCanvas) *Self {
        Self.jclinit();
        const this = allocator.create(Self) catch unreachable;
        this.* = .{};
        Inheritance.setDynamic(this);
        this.jinit1(gameCanvas);
        return this;
    }

    pub fn jinit1(this: *Self, gameCanvas: ?*AllBinaryGameCanvas) void {
        _ = &this;
        Inheritance.construct(&this.base, "create3", .{ BasicArrayListD.create(), BasicArrayListD.create(), -1 });
        this.initFields();
        this.gameCanvas = gameCanvas;
        Inheritance.bindOverrides(this);
    }
    

    pub fn update(self: *Self) void {
        // Java synchronized method
        const javaMonitor = Object.monitor(self).enter();
        defer javaMonitor.exit();
        { // try
            const gameLayerManager: ?*AllBinaryGameLayerManager = Inheritance.upcast(?*AllBinaryGameLayerManager, Inheritance.receiver(self.gameCanvas.?, "getLayerManager").getLayerManager());
            const list: ?*BasicArrayList = Inheritance.upcast(?*BasicArrayList, Inheritance.receiver(self, "getGameKeyEventList").getGameKeyEventList());
            const size: i32 = list.?.size();
            {
                var index: i32 = 0;
                while (index < size) : (index += 1) {
                const anyType: ?Object = Inheritance.upcast(?Object, Inheritance.fieldPointer(list.?, "objectArray").*[@intCast(index)]);
                const key: i32 = Inheritance.callStatic(GameKeyEventUtil, "getKey", .{ anyType });
                if (key == Inheritance.receiverOf(Inheritance.fieldPointer(self.gameKeyFactory.?, "LEVEL_DOWN").*.?, "getId").getId()) {
                    _ = Inheritance.receiverOf(CheatGameInputProcessor.inputProcessor.?, "strafeLeft").strafeLeft();
                    break;
                } else if (key == Inheritance.receiverOf(Inheritance.fieldPointer(self.gameKeyFactory.?, "LEVEL_UP").*.?, "getId").getId()) {
                    _ = Inheritance.receiverOf(CheatGameInputProcessor.inputProcessor.?, "strafeRight").strafeRight();
                    break;
                }
                if (key == Inheritance.receiverOf(Inheritance.fieldPointer(self.gameKeyFactory.?, "LEFT").*.?, "getId").getId()) {
                    _ = Inheritance.receiverOf(CheatGameInputProcessor.inputProcessor.?, "left").left();
                    break;
                } else if (key == Inheritance.receiverOf(Inheritance.fieldPointer(self.gameKeyFactory.?, "RIGHT").*.?, "getId").getId()) {
                    _ = Inheritance.receiverOf(CheatGameInputProcessor.inputProcessor.?, "right").right();
                    break;
                } else if (key == Inheritance.receiverOf(Inheritance.fieldPointer(self.gameKeyFactory.?, "UP").*.?, "getId").getId()) {
                    _ = Inheritance.receiverOf(CheatGameInputProcessor.inputProcessor.?, "up").up();
                    break;
                } else if (key == Inheritance.receiverOf(Inheritance.fieldPointer(self.gameKeyFactory.?, "DOWN").*.?, "getId").getId()) {
                    _ = Inheritance.receiverOf(CheatGameInputProcessor.inputProcessor.?, "down").down();
                    break;
                } else if (key == Inheritance.receiverOf(Inheritance.fieldPointer(self.gameKeyFactory.?, "KEY_NUM1").*.?, "getId").getId()) {
                    _ = Inheritance.call(CheatGameInputProcessor.inputProcessor.?, "special1", .{ gameLayerManager, (jclinit_N67027: { Inheritance.clinit(GameKeyEvent); break :jclinit_N67027 Inheritance.Declaring(GameKeyEvent, "NONE").NONE; }) });
                    break;
                } else if (key == Inheritance.receiverOf(Inheritance.fieldPointer(self.gameKeyFactory.?, "KEY_NUM3").*.?, "getId").getId()) {
                    _ = Inheritance.call(CheatGameInputProcessor.inputProcessor.?, "special2", .{ gameLayerManager, (jclinit_N66952: { Inheritance.clinit(GameKeyEvent); break :jclinit_N66952 Inheritance.Declaring(GameKeyEvent, "NONE").NONE; }) });
                    break;
                }
                }
            }
            _ = list.?.clear();
        }
        // catch (Exception e):
//             _ = Inheritance.call(Inheritance.fieldPointer(self, "logUtil").*.?, "put", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "EXCEPTION").*, self, Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "UPDATE").*, e });
    }
};

