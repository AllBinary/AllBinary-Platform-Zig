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
// package org.allbinary.game.input

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const Canvas = @import("javax/microedition/lcdui/Canvas.zig").Canvas;
const BasicArrayList = @import("org/allbinary/util/BasicArrayList.zig").BasicArrayList;
const LockedFeatureNotificationUtil = @import("org/allbinary/logic/system/security/licensing/LockedFeatureNotificationUtil.zig").LockedFeatureNotificationUtil;
const LockedUtil = @import("org/allbinary/logic/system/security/licensing/LockedUtil.zig").LockedUtil;
const Processor = @import("org/allbinary/canvas/Processor.zig").Processor;
const AllBinaryGameCanvas = @import("org/allbinary/game/displayable/canvas/AllBinaryGameCanvas.zig").AllBinaryGameCanvas;
const PreGameSelectorPaintable = @import("org/allbinary/game/displayable/canvas/PreGameSelectorPaintable.zig").PreGameSelectorPaintable;
const GameKeyEventHandler = @import("org/allbinary/game/input/event/GameKeyEventHandler.zig").GameKeyEventHandler;
const GameKeyEventUtil = @import("org/allbinary/game/input/event/GameKeyEventUtil.zig").GameKeyEventUtil;
const AllBinaryLayerManager = @import("org/allbinary/layer/AllBinaryLayerManager.zig").AllBinaryLayerManager;
const LogUtil = @import("org/allbinary/logic/communication/log/LogUtil.zig").LogUtil;
const CommonStrings = @import("org/allbinary/string/CommonStrings.zig").CommonStrings;
const SecondaryPlayerQueueFactory = @import("org/allbinary/media/audio/SecondaryPlayerQueueFactory.zig").SecondaryPlayerQueueFactory;
const SelectSound = @import("org/allbinary/media/audio/SelectSound.zig").SelectSound;
const MultiLevelRaceTrackGeographicMapInterfaceFactoryInterface = @import("org/allbinary/media/graphics/geography/map/racetrack/MultiLevelRaceTrackGeographicMapInterfaceFactoryInterface.zig").MultiLevelRaceTrackGeographicMapInterfaceFactoryInterface;
const ABRunnable = @import("org/allbinary/thread/ABRunnable.zig").ABRunnable;
const ThreadObjectUtil = @import("org/allbinary/thread/ThreadObjectUtil.zig").ThreadObjectUtil;
const TimeDelayHelper = @import("org/allbinary/time/TimeDelayHelper.zig").TimeDelayHelper;
const GameInputProcessorComposite = @import("org/allbinary/game/input/GameInputProcessorComposite.zig").GameInputProcessorComposite;
const GameInputProcessorInterface = @import("org/allbinary/game/input/GameInputProcessorInterface.zig").GameInputProcessorInterface;
const PlayerGameInput = @import("org/allbinary/game/input/PlayerGameInput.zig").PlayerGameInput;
const PlayerGameInputCompositeInterface = @import("org/allbinary/game/input/PlayerGameInputCompositeInterface.zig").PlayerGameInputCompositeInterface;
const Exception = @import("java/lang/Exception.zig").Exception;

pub const MapSelectionGameInputProcessor = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.game.input.MapSelectionGameInputProcessor";
    pub const java_interfaces = .{ GameInputProcessorInterface, PlayerGameInputCompositeInterface };
    base: Processor = undefined,
    logUtil: ?*LogUtil = null,
    gameCanvas: ?*AllBinaryGameCanvas = null,
    raceTrackGeographicMapInterfaceFactoryInterface: ?*MultiLevelRaceTrackGeographicMapInterfaceFactoryInterface = null,
    preGameSelectorPaintable: ?*PreGameSelectorPaintable = null,
    inputTimeHelper: ?*TimeDelayHelper = null,
    playerGameInput: ?*PlayerGameInput = null,
    lockedIndex: i32 = 0,
    abRunnable: ?*ABRunnable = null,
    // Implements GameInputProcessorInterface
    // Implements PlayerGameInputCompositeInterface

    fn initFields(this: *Self) void {
        this.logUtil = Inheritance.upcast(?*LogUtil, LogUtil.getInstance());
        
        
        
        this.inputTimeHelper = Inheritance.callStatic(TimeDelayHelper, "create1", .{ 650 });
        
        
        this.abRunnable = Inheritance.upcast(?*ABRunnable, Inheritance.withOuter(Inheritance.callStatic(MapSelectionRunnable, "create1", .{ this }), this));
    }
    

    pub fn create4(gameCanvas: ?*AllBinaryGameCanvas, raceTrackGeographicMapInterfaceFactoryInterface: ?*MultiLevelRaceTrackGeographicMapInterfaceFactoryInterface, mapSelectorPaintable: ?*PreGameSelectorPaintable, lockedIndex: i32) *Self {
        const this = allocator.create(Self) catch unreachable;
        this.* = .{};
        Inheritance.setDynamic(this);
        this.jinit4(gameCanvas, raceTrackGeographicMapInterfaceFactoryInterface, mapSelectorPaintable, lockedIndex);
        return this;
    }

    pub fn jinit4(this: *Self, gameCanvas: ?*AllBinaryGameCanvas, raceTrackGeographicMapInterfaceFactoryInterface: ?*MultiLevelRaceTrackGeographicMapInterfaceFactoryInterface, mapSelectorPaintable: ?*PreGameSelectorPaintable, lockedIndex: i32) void {
        _ = &this;
        Inheritance.construct(&this.base, "create", .{});
        this.initFields();
        this.gameCanvas = gameCanvas;
        this.raceTrackGeographicMapInterfaceFactoryInterface = raceTrackGeographicMapInterfaceFactoryInterface;
        this.preGameSelectorPaintable = mapSelectorPaintable;
        this.playerGameInput = Inheritance.upcast(@TypeOf(this.playerGameInput), Inheritance.callStatic(GameInputProcessorComposite, "create2", .{ String.literal("Map Selection"), this }));
        this.lockedIndex = lockedIndex;
        Inheritance.bindOverrides(this);
    }
    

    // throws Exception
    pub fn process(self: *Self) void {
        _ = Inheritance.receiverOf(self.getPlayerGameInput().?, "update").update();
    }
    

    // throws Exception
    pub fn onInput(self: *Self, list: ?*BasicArrayList) void {
        const size: i32 = list.?.size();
        {
            var index: i32 = 0;
            while (index < size) : (index += 1) {
            const anyType: ?Object = Inheritance.upcast(?Object, Inheritance.call(list.?, "get", .{ index }));
            const key: i32 = Inheritance.callStatic(GameKeyEventUtil, "getKey", .{ anyType });
            if (key == (jclinit_N67773: { Inheritance.clinit(Canvas); break :jclinit_N67773 Inheritance.Declaring(Canvas, "LEFT").LEFT; }) or key == (jclinit_N67802: { Inheritance.clinit(Canvas); break :jclinit_N67802 Inheritance.Declaring(Canvas, "RIGHT").RIGHT; }) or key == (jclinit_N67832: { Inheritance.clinit(Canvas); break :jclinit_N67832 Inheritance.Declaring(Canvas, "UP").UP; }) or key == (jclinit_N67862: { Inheritance.clinit(Canvas); break :jclinit_N67862 Inheritance.Declaring(Canvas, "DOWN").DOWN; })) {
                if (self.inputTimeHelper.?.isTimeTNT()) {
                    _ = Inheritance.call(SecondaryPlayerQueueFactory.getInstance().?, "add", .{ SelectSound.getInstance() });
                    _ = Inheritance.call(Inheritance.receiver(self.preGameSelectorPaintable.?, "getPreGameSelectionForm").getPreGameSelectionForm().?, "processInputKey", .{ key });
                    break;
                }
            } else if (key == (jclinit_N67895: { Inheritance.clinit(Canvas); break :jclinit_N67895 Inheritance.Declaring(Canvas, "KEY_NUM0").KEY_NUM0; })) {
                const selectedIndex: i32 = Inheritance.receiverOf(Inheritance.receiver(self.preGameSelectorPaintable.?, "getPreGameSelectionForm").getPreGameSelectionForm().?, "getSelectedIndex").getSelectedIndex();
                if (selectedIndex < self.lockedIndex or !Inheritance.receiverOf(LockedUtil.getInstance().?, "isLocked").isLocked()) {
                    if (!self.abRunnable.?.isRunning()) {
                        _ = Inheritance.call(self.abRunnable.?, "setRunning", .{ true });
                        _ = Inheritance.call(ThreadObjectUtil.getInstance().?, "processThread", .{ self.abRunnable });
                    }
                    break;
                } else {
                    _ = Inheritance.receiverOf(LockedFeatureNotificationUtil.getInstance().?, "fire").fire();
                }
            }
            _ = list.?.clear();
            }
        }
    }
    

    // throws Exception
    pub fn processInput(self: *Self, layerManager: ?*AllBinaryLayerManager) void {
        _ = layerManager;
        _ = &self;
    }
    

    pub fn initInputProcessors(self: *Self) void {
        _ = &self;
    }
    

    pub fn getName(self: *Self) ?*String {
        return Inheritance.upcast(?*String, Object.toString(Object.of(self)));
    }
    

    pub fn getPlayerGameInput(self: *Self) ?*PlayerGameInput {
        return Inheritance.upcast(?*PlayerGameInput, self.playerGameInput);
    }
    pub const MapSelectionRunnable = struct {
        const Self1 = @This();
        pub const java_name = "org.allbinary.game.input.MapSelectionRunnable";
        base: ABRunnable = undefined,
        jouter: ?*Self = null,
        inputProcessor: ?*MapSelectionGameInputProcessor = null,

    fn initFields(this: *Self1) void {
        _ = this;
            
    }
        

        pub fn create1(inputProcessor: ?*MapSelectionGameInputProcessor) *Self1 {
            const this = allocator.create(Self1) catch unreachable;
            this.* = .{};
            Inheritance.setDynamic(this);
            this.jinit1(inputProcessor);
            return this;
        }

        pub fn jinit1(this: *Self1, inputProcessor: ?*MapSelectionGameInputProcessor) void {
            _ = &this;
        Inheritance.construct(&this.base, "create", .{});
            this.initFields();
            this.inputProcessor = inputProcessor;
            Inheritance.bindOverrides(this);
        }
        

        pub fn run(self: *Self1) void {
            { // try
                _ = Inheritance.call(self, "setRunning", .{ true });
                _ = Inheritance.call(SecondaryPlayerQueueFactory.getInstance().?, "add", .{ SelectSound.getInstance() });
                const track: i32 = Inheritance.receiverOf(Inheritance.receiverOf(self.inputProcessor.?.preGameSelectorPaintable.?, "getPreGameSelectionForm").getPreGameSelectionForm().?, "getSelectedIndex").getSelectedIndex() + 1;
                const wave: i32 = Inheritance.call(self.inputProcessor.?.raceTrackGeographicMapInterfaceFactoryInterface.?, "getFirstWaveWithTrack", .{ track });
                _ = Inheritance.call(Inheritance.receiverOf(Inheritance.receiverOf(self.inputProcessor.?.gameCanvas.?, "getLayerManager").getLayerManager().?, "getGameInfo").getGameInfo().?, "setCurrentLevel", .{ wave });
                _ = Inheritance.call(self.inputProcessor.?.gameCanvas.?, "buildGameInit", .{ false });
                _ = Inheritance.call(GameKeyEventHandler.getInstance().?, "removeListener", .{ Inheritance.receiver(self.inputProcessor.?, "getPlayerGameInput").getPlayerGameInput() });
                _ = Inheritance.call(self, "setRunning", .{ false });
            }
            // catch (Exception e):
//                 _ = Inheritance.call(self, "setRunning", .{ false });
//                 const logUtil: ?*LogUtil = Inheritance.upcast(?*LogUtil, LogUtil.getInstance()); _ = logUtil;
//                 const commonStrings: ?*CommonStrings = Inheritance.upcast(?*CommonStrings, CommonStrings.getInstance()); _ = commonStrings;
//                 _ = Inheritance.call(logUtil.?, "put", .{ Inheritance.fieldPointer(commonStrings.?, "EXCEPTION").*, self, Inheritance.fieldPointer(commonStrings.?, "RUN").*, e });
        }
    };
};

