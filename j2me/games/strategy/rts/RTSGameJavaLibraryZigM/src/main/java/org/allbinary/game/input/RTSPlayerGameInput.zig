// 
// AllBinary Open License Version 1 
// Copyright (c) 2003 AllBinary 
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
const Graphics = @import("javax/microedition/lcdui/Graphics.zig").Graphics;
const RTSFormInput = @import("org/allbinary/game/input/form/RTSFormInput.zig").RTSFormInput;
const RTSLayer = @import("org/allbinary/game/layer/RTSLayer.zig").RTSLayer;
const RTSLayerInfoPaintable = @import("org/allbinary/game/layer/RTSLayerInfoPaintable.zig").RTSLayerInfoPaintable;
const RTSPlayerLayerInterface = @import("org/allbinary/game/layer/RTSPlayerLayerInterface.zig").RTSPlayerLayerInterface;
const BasicArrayList = @import("org/allbinary/util/BasicArrayList.zig").BasicArrayList;
const BasicArrayListD = @import("org/allbinary/util/BasicArrayListD.zig").BasicArrayListD;
const Features = @import("org/allbinary/game/configuration/feature/Features.zig").Features;
const InputFeatureFactory = @import("org/allbinary/game/configuration/feature/InputFeatureFactory.zig").InputFeatureFactory;
const AllBinaryGameCanvas = @import("org/allbinary/game/displayable/canvas/AllBinaryGameCanvas.zig").AllBinaryGameCanvas;
const GameKeyEvent = @import("org/allbinary/game/input/event/GameKeyEvent.zig").GameKeyEvent;
const NullRTSFormInputFactory = @import("org/allbinary/game/input/form/NullRTSFormInputFactory.zig").NullRTSFormInputFactory;
const AllBinaryGameLayerManager = @import("org/allbinary/game/layer/AllBinaryGameLayerManager.zig").AllBinaryGameLayerManager;
const AllBinaryTiledLayer = @import("org/allbinary/game/layer/AllBinaryTiledLayer.zig").AllBinaryTiledLayer;
const NullRTSLayer = @import("org/allbinary/game/layer/NullRTSLayer.zig").NullRTSLayer;
const CollidableDestroyableDamageableLayer = @import("org/allbinary/game/layer/special/CollidableDestroyableDamageableLayer.zig").CollidableDestroyableDamageableLayer;
const GPoint = @import("org/allbinary/graphics/GPoint.zig").GPoint;
const BasicColorFactory = @import("org/allbinary/graphics/color/BasicColorFactory.zig").BasicColorFactory;
const DisplayChangeEvent = @import("org/allbinary/graphics/displayable/event/DisplayChangeEvent.zig").DisplayChangeEvent;
const MotionGestureEvent = @import("org/allbinary/input/motion/gesture/observer/MotionGestureEvent.zig").MotionGestureEvent;
const AllBinaryLayer = @import("org/allbinary/layer/AllBinaryLayer.zig").AllBinaryLayer;
const AllBinaryLayerManager = @import("org/allbinary/layer/AllBinaryLayerManager.zig").AllBinaryLayerManager;
const StringMaker = @import("org/allbinary/logic/string/StringMaker.zig").StringMaker;
const StringUtil = @import("org/allbinary/logic/string/StringUtil.zig").StringUtil;
const SecondaryPlayerQueueFactory = @import("org/allbinary/media/audio/SecondaryPlayerQueueFactory.zig").SecondaryPlayerQueueFactory;
const SelectSound = @import("org/allbinary/media/audio/SelectSound.zig").SelectSound;
const BasicGeographicMap = @import("org/allbinary/media/graphics/geography/map/BasicGeographicMap.zig").BasicGeographicMap;
const GeographicMapCellPosition = @import("org/allbinary/media/graphics/geography/map/GeographicMapCellPosition.zig").GeographicMapCellPosition;
const GeographicMapCompositeInterface = @import("org/allbinary/media/graphics/geography/map/GeographicMapCompositeInterface.zig").GeographicMapCompositeInterface;
const SimpleGeographicMapCellPositionFactory = @import("org/allbinary/media/graphics/geography/map/SimpleGeographicMapCellPositionFactory.zig").SimpleGeographicMapCellPositionFactory;
const CommonLabels = @import("org/allbinary/string/CommonLabels.zig").CommonLabels;
const GameInputProcessor = @import("org/allbinary/game/input/GameInputProcessor.zig").GameInputProcessor;
const GameInputProcessorUtil = @import("org/allbinary/game/input/GameInputProcessorUtil.zig").GameInputProcessorUtil;
const InputFactory = @import("org/allbinary/game/input/InputFactory.zig").InputFactory;
const LayerPositionFinderInterface = @import("org/allbinary/game/input/LayerPositionFinderInterface.zig").LayerPositionFinderInterface;
const PlayerGameInput = @import("org/allbinary/game/input/PlayerGameInput.zig").PlayerGameInput;
const RTSPlayerFireGameInputProcessor = @import("org/allbinary/game/input/RTSPlayerFireGameInputProcessor.zig").RTSPlayerFireGameInputProcessor;
const RTSPlayerLeftGameInputProcessor = @import("org/allbinary/game/input/RTSPlayerLeftGameInputProcessor.zig").RTSPlayerLeftGameInputProcessor;
const RTSPlayerRightGameInputProcessor = @import("org/allbinary/game/input/RTSPlayerRightGameInputProcessor.zig").RTSPlayerRightGameInputProcessor;
const ScrollMapPlayerGameInput = @import("org/allbinary/game/input/ScrollMapPlayerGameInput.zig").ScrollMapPlayerGameInput;
const SelectRTSLayerVisitorFactoryInterface = @import("org/allbinary/game/input/SelectRTSLayerVisitorFactoryInterface.zig").SelectRTSLayerVisitorFactoryInterface;
const SelectedRTSLayersPlayerGameInput = @import("org/allbinary/game/input/SelectedRTSLayersPlayerGameInput.zig").SelectedRTSLayersPlayerGameInput;
const Exception = @import("java/lang/Exception.zig").Exception;

pub const RTSPlayerGameInput = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.game.input.RTSPlayerGameInput";
    base: PlayerGameInput = undefined,
    inputProcessorArray: []?*GameInputProcessor = &.{},
    removeInputProcessorArray: []?*GameInputProcessor = &.{},
    inputList: ?*BasicArrayList = null,
    isSingleKeyProcessing: bool = false,
    gameCanvas: ?*AllBinaryGameCanvas = null,
    motionGestureInputList: ?*BasicArrayList = null,
    scrollPlayerGameInput: ?*ScrollMapPlayerGameInput = null,
    selectedRTSLayerPlayerGameInput: ?*SelectedRTSLayersPlayerGameInput = null,
    towerInfoPaintable: ?*RTSLayerInfoPaintable = null,
    rtsPlayerLayerInterface: ?*RTSPlayerLayerInterface = null,
    layerPositionFinderInterface: ?*LayerPositionFinderInterface = null,
    selectedRtsFormInput: ?*RTSFormInput = null,

    fn initFields(this: *Self) void {
        this.inputProcessorArray = array_N66627: { const array_N66627_array = Inheritance.allocateArray(?*GameInputProcessor, @intCast(Inheritance.fieldPointer(InputFactory.getInstance().?, "MAX").*)) catch unreachable; @memset(array_N66627_array, null); break :array_N66627 array_N66627_array; };
        this.removeInputProcessorArray = array_N66709: { const array_N66709_array = Inheritance.allocateArray(?*GameInputProcessor, @intCast(Inheritance.fieldPointer(InputFactory.getInstance().?, "MAX").*)) catch unreachable; @memset(array_N66709_array, null); break :array_N66709 array_N66709_array; };
        
        this.isSingleKeyProcessing = Inheritance.call(Features.getInstance().?, "isFeature", .{ Inheritance.fieldPointer(InputFeatureFactory.getInstance().?, "SINGLE_KEY_REPEAT_PRESS").* }) or Inheritance.call(Features.getInstance().?, "isFeature", .{ Inheritance.fieldPointer(InputFeatureFactory.getInstance().?, "SINGLE_KEY_PRESS").* });
        
        this.motionGestureInputList = Inheritance.upcast(?*BasicArrayList, BasicArrayListD.create());
        
        
        
        
        
        this.selectedRtsFormInput = Inheritance.upcast(?*RTSFormInput, NullRTSFormInputFactory.getInstance());
    }
    

    pub fn create7(gameCanvas: ?*AllBinaryGameCanvas, inputList: ?*BasicArrayList, playerInputId: i32, towerInfoPaintable: ?*RTSLayerInfoPaintable, rtsPlayerLayerInterface: ?*RTSPlayerLayerInterface, layerPositionFinderInterface: ?*LayerPositionFinderInterface, selectRTSLayerVisitorFactoryInterface: ?*SelectRTSLayerVisitorFactoryInterface) *Self {
        const this = allocator.create(Self) catch unreachable;
        this.* = .{};
        Inheritance.setDynamic(this);
        this.jinit7(gameCanvas, inputList, playerInputId, towerInfoPaintable, rtsPlayerLayerInterface, layerPositionFinderInterface, selectRTSLayerVisitorFactoryInterface);
        return this;
    }

    pub fn jinit7(this: *Self, gameCanvas: ?*AllBinaryGameCanvas, inputList: ?*BasicArrayList, playerInputId: i32, towerInfoPaintable: ?*RTSLayerInfoPaintable, rtsPlayerLayerInterface: ?*RTSPlayerLayerInterface, layerPositionFinderInterface: ?*LayerPositionFinderInterface, selectRTSLayerVisitorFactoryInterface: ?*SelectRTSLayerVisitorFactoryInterface) void {
        _ = &this;
        Inheritance.construct(&this.base, "create3", .{ inputList, BasicArrayListD.create(), playerInputId });
        this.initFields();
        _ = Inheritance.call(this, "initInputProcessors", .{  });
        this.gameCanvas = gameCanvas;
        this.inputList = inputList;
        this.towerInfoPaintable = towerInfoPaintable;
        this.rtsPlayerLayerInterface = rtsPlayerLayerInterface;
        this.selectedRTSLayerPlayerGameInput = Inheritance.callStatic(SelectedRTSLayersPlayerGameInput, "create5", .{ Inheritance.call(this, "getRTSLayerInfoPaintable", .{  }), Inheritance.call(this, "getRtsPlayerLayerInterface", .{  }), this.inputList, playerInputId, selectRTSLayerVisitorFactoryInterface });
        if (!Object.same(this.rtsPlayerLayerInterface, (jclinit_N67512: { Inheritance.clinit(NullRTSLayer); break :jclinit_N67512 Inheritance.Declaring(NullRTSLayer, "NULL_RTS_LAYER").NULL_RTS_LAYER; }))) {
            _ = Inheritance.call(this, "setSelectedRtsFormInput", .{ Inheritance.call(this.rtsPlayerLayerInterface.?, "getRTSFormInput", .{  }) });
        }
        const geographicMapCompositeInterface: ?*GeographicMapCompositeInterface = Inheritance.upcast(?*GeographicMapCompositeInterface, Inheritance.cast(?*GeographicMapCompositeInterface, Inheritance.call(this.gameCanvas.?, "getLayerManager", .{  })));
        const geographicMapInterface: ?*BasicGeographicMap = Inheritance.upcast(?*BasicGeographicMap, Inheritance.call(geographicMapCompositeInterface.?, "getGeographicMapInterface", .{  })[@intCast(0)]);
        this.scrollPlayerGameInput = Inheritance.callStatic(ScrollMapPlayerGameInput, "create3", .{ geographicMapInterface, this.inputList, playerInputId });
        this.layerPositionFinderInterface = layerPositionFinderInterface;
        Inheritance.bindOverrides(this);
    }
    

    // throws Exception
    pub fn setAllBinaryGameLayerManager(self: *Self, allBinaryGameLayerManager: ?*AllBinaryGameLayerManager) void {
        _ = Inheritance.call(self.selectedRTSLayerPlayerGameInput.?, "setAllBinaryGameLayerManager", .{ allBinaryGameLayerManager });
        if (!Object.same(self.selectedRtsFormInput, NullRTSFormInputFactory.getInstance())) {
            _ = Inheritance.call(self.selectedRtsFormInput.?, "setAllBinaryGameLayerManager", .{ allBinaryGameLayerManager });
        }
    }
    

    pub fn onDisplayChangeEvent(self: *Self, displayChangeEvent: ?*DisplayChangeEvent) void {
        _ = displayChangeEvent;
        { // try
            _ = Inheritance.call(Inheritance.fieldPointer(self, "logUtil").*.?, "putF", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "START").*, self, String.literal("onDisplayChangeEvent") });
            _ = Inheritance.call(Inheritance.call(self, "getRTSLayerInfoPaintable", .{  }).?, "update", .{  });
        }
        // catch (Exception e):
//             _ = Inheritance.call(Inheritance.fieldPointer(self, "logUtil").*.?, "put", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "EXCEPTION").*, self, String.literal("onDisplayChangeEvent"), e });
    }
    

    // throws Exception
    pub fn left(self: *Self) void {
        _ = Inheritance.call(Inheritance.call(self.rtsPlayerLayerInterface.?, "getCurrentScrollSelectionForm", .{  }).?, "processInputKey", .{ (jclinit_N68411: { Inheritance.clinit(Canvas); break :jclinit_N68411 Inheritance.Declaring(Canvas, "LEFT").LEFT; }) });
    }
    

    // throws Exception
    pub fn right(self: *Self) void {
        _ = Inheritance.call(Inheritance.call(self.rtsPlayerLayerInterface.?, "getCurrentScrollSelectionForm", .{  }).?, "processInputKey", .{ (jclinit_N68497: { Inheritance.clinit(Canvas); break :jclinit_N68497 Inheritance.Declaring(Canvas, "RIGHT").RIGHT; }) });
    }
    

    pub fn initInputProcessors(self: *Self) void {
        self.inputProcessorArray[@intCast(Inheritance.Declaring(Canvas, "LEFT").LEFT)] = Inheritance.upcast(@TypeOf(self.inputProcessorArray[@intCast(Inheritance.Declaring(Canvas, "LEFT").LEFT)]), Inheritance.callStatic(RTSPlayerLeftGameInputProcessor, "create1", .{ self }));
        self.inputProcessorArray[@intCast(Inheritance.Declaring(Canvas, "KEY_NUM0").KEY_NUM0)] = Inheritance.upcast(@TypeOf(self.inputProcessorArray[@intCast(Inheritance.Declaring(Canvas, "KEY_NUM0").KEY_NUM0)]), self.inputProcessorArray[@intCast((jclinit_N68651: { Inheritance.clinit(Canvas); break :jclinit_N68651 Inheritance.Declaring(Canvas, "LEFT").LEFT; }))]);
        self.inputProcessorArray[@intCast(Inheritance.Declaring(Canvas, "RIGHT").RIGHT)] = Inheritance.upcast(@TypeOf(self.inputProcessorArray[@intCast(Inheritance.Declaring(Canvas, "RIGHT").RIGHT)]), Inheritance.callStatic(RTSPlayerRightGameInputProcessor, "create1", .{ self }));
        self.inputProcessorArray[@intCast(Inheritance.Declaring(Canvas, "KEY_POUND").KEY_POUND)] = Inheritance.upcast(@TypeOf(self.inputProcessorArray[@intCast(Inheritance.Declaring(Canvas, "KEY_POUND").KEY_POUND)]), self.inputProcessorArray[@intCast((jclinit_N68780: { Inheritance.clinit(Canvas); break :jclinit_N68780 Inheritance.Declaring(Canvas, "RIGHT").RIGHT; }))]);
        self.removeInputProcessorArray[@intCast(Inheritance.Declaring(Canvas, "KEY_NUM1").KEY_NUM1)] = Inheritance.upcast(@TypeOf(self.removeInputProcessorArray[@intCast(Inheritance.Declaring(Canvas, "KEY_NUM1").KEY_NUM1)]), Inheritance.callStatic(RTSPlayerFireGameInputProcessor, "create1", .{ self }));
        self.removeInputProcessorArray[@intCast(Inheritance.Declaring(Canvas, "KEY_NUM3").KEY_NUM3)] = Inheritance.upcast(@TypeOf(self.removeInputProcessorArray[@intCast(Inheritance.Declaring(Canvas, "KEY_NUM3").KEY_NUM3)]), self.removeInputProcessorArray[@intCast((jclinit_N68909: { Inheritance.clinit(Canvas); break :jclinit_N68909 Inheritance.Declaring(Canvas, "KEY_NUM1").KEY_NUM1; }))]);
        self.removeInputProcessorArray[@intCast(Inheritance.Declaring(Canvas, "KEY_NUM3").KEY_NUM3)] = Inheritance.upcast(@TypeOf(self.removeInputProcessorArray[@intCast(Inheritance.Declaring(Canvas, "KEY_NUM3").KEY_NUM3)]), self.removeInputProcessorArray[@intCast((jclinit_N68980: { Inheritance.clinit(Canvas); break :jclinit_N68980 Inheritance.Declaring(Canvas, "KEY_NUM1").KEY_NUM1; }))]);
        self.removeInputProcessorArray[@intCast(Inheritance.Declaring(Canvas, "LEFT").LEFT)] = Inheritance.upcast(@TypeOf(self.removeInputProcessorArray[@intCast(Inheritance.Declaring(Canvas, "LEFT").LEFT)]), self.removeInputProcessorArray[@intCast((jclinit_N69051: { Inheritance.clinit(Canvas); break :jclinit_N69051 Inheritance.Declaring(Canvas, "KEY_NUM1").KEY_NUM1; }))]);
        self.removeInputProcessorArray[@intCast(Inheritance.Declaring(Canvas, "RIGHT").RIGHT)] = Inheritance.upcast(@TypeOf(self.removeInputProcessorArray[@intCast(Inheritance.Declaring(Canvas, "RIGHT").RIGHT)]), self.removeInputProcessorArray[@intCast((jclinit_N69122: { Inheritance.clinit(Canvas); break :jclinit_N69122 Inheritance.Declaring(Canvas, "KEY_NUM1").KEY_NUM1; }))]);
        self.removeInputProcessorArray[@intCast(Inheritance.Declaring(Canvas, "KEY_NUM0").KEY_NUM0)] = Inheritance.upcast(@TypeOf(self.removeInputProcessorArray[@intCast(Inheritance.Declaring(Canvas, "KEY_NUM0").KEY_NUM0)]), self.removeInputProcessorArray[@intCast((jclinit_N69193: { Inheritance.clinit(Canvas); break :jclinit_N69193 Inheritance.Declaring(Canvas, "KEY_NUM1").KEY_NUM1; }))]);
        self.removeInputProcessorArray[@intCast(Inheritance.Declaring(Canvas, "KEY_POUND").KEY_POUND)] = Inheritance.upcast(@TypeOf(self.removeInputProcessorArray[@intCast(Inheritance.Declaring(Canvas, "KEY_POUND").KEY_POUND)]), self.removeInputProcessorArray[@intCast((jclinit_N69264: { Inheritance.clinit(Canvas); break :jclinit_N69264 Inheritance.Declaring(Canvas, "KEY_NUM1").KEY_NUM1; }))]);
        _ = Inheritance.callStatic(GameInputProcessorUtil, "init", .{ self.inputProcessorArray });
        _ = Inheritance.callStatic(GameInputProcessorUtil, "init", .{ self.removeInputProcessorArray });
    }
    

    // throws Exception
    pub fn processInput(self: *Self, layerManager: ?*AllBinaryLayerManager) void {
        { // try
            _ = Inheritance.call(self, "processMotionInput", .{ layerManager });
            const size: i32 = Inheritance.call(self.inputList.?, "size", .{  });
            var key: i32 = 0;
            {
                var index: i32 = 0;
                while (index < size) : (index += 1) {
                const gameKeyEvent: ?*GameKeyEvent = Inheritance.upcast(?*GameKeyEvent, Inheritance.cast(?*GameKeyEvent, Inheritance.call(self.inputList.?, "get", .{ index })));
                key = Inheritance.call(gameKeyEvent.?, "getKey", .{  });
                _ = Inheritance.call(Inheritance.call(self, "getScrollPlayerGameInput", .{  }).?, "processInputKey", .{ key });
                _ = Inheritance.call(Inheritance.call(self, "getSelectedBuildingPlayerGameInput", .{  }).?, "processInputKey", .{ key });
                _ = Inheritance.call(self.inputProcessorArray[@intCast(key)].?, "processEvent", .{ layerManager, gameKeyEvent });
                _ = Inheritance.call(self.removeInputProcessorArray[@intCast(key)].?, "processEvent", .{ layerManager, gameKeyEvent });
                }
            }
            if (Inheritance.call(self, "isIsSingleKeyProcessing", .{  })) {
                _ = Inheritance.call(self, "clear", .{  });
            } else {
                _ = Inheritance.call(self, "update", .{  });
            }
        }
        // catch (Exception e):
//             _ = Inheritance.call(Inheritance.fieldPointer(self, "logUtil").*.?, "put", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "EXCEPTION").*, self, Inheritance.fieldPointer(Inheritance.fieldPointer(self, "gameInputStrings").*.?, "PROCESS_INPUT").*, e });
    }
    

    // throws Exception
    pub fn processMotionInput(self: *Self, layerManager: ?*AllBinaryLayerManager) void {
        _ = layerManager;
        _ = &self;
    }
    

    // throws Exception
    pub fn select(self: *Self, motionGestureEvent: ?*MotionGestureEvent) void {
        const point: ?*GPoint = Inheritance.upcast(?*GPoint, Inheritance.call(motionGestureEvent.?, "getCurrentPoint", .{  }));
        const geographicMapCompositeInterface: ?*GeographicMapCompositeInterface = Inheritance.upcast(?*GeographicMapCompositeInterface, Inheritance.cast(?*GeographicMapCompositeInterface, Inheritance.call(self.gameCanvas.?, "getLayerManager", .{  })));
        const geographicMapInterface: ?*BasicGeographicMap = Inheritance.upcast(?*BasicGeographicMap, Inheritance.call(geographicMapCompositeInterface.?, "getGeographicMapInterface", .{  })[@intCast(0)]);
        const allBinaryTiledLayer: ?*AllBinaryTiledLayer = Inheritance.upcast(?*AllBinaryTiledLayer, Inheritance.call(geographicMapInterface.?, "getAllBinaryTiledLayer", .{  }));
        const x: i32 = Inheritance.plus(Inheritance.call(point.?, "getX", .{  }), Inheritance.call(allBinaryTiledLayer.?, "getXP", .{  }));
        const y: i32 = Inheritance.plus(Inheritance.call(point.?, "getY", .{  }), Inheritance.call(allBinaryTiledLayer.?, "getYP", .{  }));
        var geographicMapCellPosition: ?*GeographicMapCellPosition = Inheritance.upcast(?*GeographicMapCellPosition, Inheritance.call(geographicMapInterface.?, "getCellPositionAtXYNoThrow", .{ x, y }));
        if (!Object.same(geographicMapCellPosition, (jclinit_N70567: { Inheritance.clinit(SimpleGeographicMapCellPositionFactory); break :jclinit_N70567 Inheritance.Declaring(SimpleGeographicMapCellPositionFactory, "NULL_GEOGRAPHIC_MAP_CELL_POSITION").NULL_GEOGRAPHIC_MAP_CELL_POSITION; }))) {
            _ = Inheritance.call(SecondaryPlayerQueueFactory.getInstance().?, "add", .{ SelectSound.getInstance() });
            var layer: ?*AllBinaryLayer = Inheritance.upcast(?*AllBinaryLayer, Inheritance.call(self.layerPositionFinderInterface.?, "getLayerInterface", .{ geographicMapCellPosition }));
            if (Object.same(layer, (jclinit_N70941: { Inheritance.clinit(AllBinaryLayer); break :jclinit_N70941 Inheritance.Declaring(AllBinaryLayer, "NULL_ALLBINARY_LAYER").NULL_ALLBINARY_LAYER; }))) {
                layer = Inheritance.upcast(@TypeOf(layer), CollidableDestroyableDamageableLayer.getNullInstance());
            } else {
                geographicMapCellPosition = Inheritance.upcast(@TypeOf(geographicMapCellPosition), Inheritance.call(geographicMapInterface.?, "getCellPositionAtXY", .{ Inheritance.call(layer.?, "getXP", .{  }), Inheritance.call(layer.?, "getYP", .{  }) }));
            }
            const foundRTSLayer: ?*CollidableDestroyableDamageableLayer = Inheritance.upcast(?*CollidableDestroyableDamageableLayer, Inheritance.cast(?*CollidableDestroyableDamageableLayer, layer));
            _ = Inheritance.call(self, "setSelectedRTSLayer", .{ foundRTSLayer, geographicMapCellPosition });
        } else {
            const commonLabels: ?*CommonLabels = Inheritance.upcast(?*CommonLabels, CommonLabels.getInstance());
            _ = Inheritance.call(Inheritance.fieldPointer(self, "logUtil").*.?, "putF", .{ Object.toString(Object.of(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(StringMaker.create(), "append", .{ String.literal("Off Of Map -") }).?, "append", .{ Inheritance.fieldPointer(commonLabels.?, "WIDTH_LABEL").* }).?, "appendint", .{ Inheritance.number(i32, Inheritance.call(allBinaryTiledLayer.?, "getWidth", .{  })) }).?, "append", .{ Inheritance.fieldPointer(commonLabels.?, "HEIGHT_LABEL").* }).?, "appendint", .{ Inheritance.number(i32, Inheritance.call(allBinaryTiledLayer.?, "getHeight", .{  })) }))), self, String.literal("select") });
        }
    }
    

    // throws Exception
    pub fn setSelectedRTSLayer(self: *Self, rtsLayer: ?*CollidableDestroyableDamageableLayer, geographicMapCellPosition: ?*GeographicMapCellPosition) void {
        _ = geographicMapCellPosition;
        _ = Inheritance.call(Inheritance.call(self, "getSelectedBuildingPlayerGameInput", .{  }).?, "setSelectedRTSLayer", .{ rtsLayer });
    }
    

    pub fn paint(self: *Self, graphics: ?*Graphics) void {
        const geographicMapCellPosition: ?*GeographicMapCellPosition = Inheritance.upcast(?*GeographicMapCellPosition, Inheritance.call(Inheritance.call(self, "getSelectedRtsFormInput", .{  }).?, "getSelectedGeographicCellPosition", .{  }));
        const geographicMapCompositeInterface: ?*GeographicMapCompositeInterface = Inheritance.upcast(?*GeographicMapCompositeInterface, Inheritance.cast(?*GeographicMapCompositeInterface, Inheritance.call(self.gameCanvas.?, "getLayerManager", .{  })));
        const geographicMapInterface: ?*BasicGeographicMap = Inheritance.upcast(?*BasicGeographicMap, Inheritance.call(geographicMapCompositeInterface.?, "getGeographicMapInterface", .{  })[@intCast(0)]);
        const allBinaryTiledLayer: ?*AllBinaryTiledLayer = Inheritance.upcast(?*AllBinaryTiledLayer, Inheritance.call(geographicMapInterface.?, "getAllBinaryTiledLayer", .{  }));
        _ = Inheritance.call(graphics.?, "setColor", .{ Inheritance.call(Inheritance.fieldPointer(BasicColorFactory.getInstance().?, "GREEN").*.?, "intValue", .{  }) });
        const list: ?*BasicArrayList = Inheritance.upcast(?*BasicArrayList, Inheritance.call(Inheritance.call(self, "getSelectedBuildingPlayerGameInput", .{  }).?, "getPaintSelectedRTSLayersList", .{  }));
        var width: i32 = 0;
        var height: i32 = 0;
        if (Inheritance.call(list.?, "size", .{  }) > 0) {
            {
                var index: i32 = Inheritance.call(list.?, "size", .{  }) - 1;
                while (index >= 0) : (index -= 1) {
                const rtsLayer: ?*RTSLayer = Inheritance.upcast(?*RTSLayer, Inheritance.cast(?*RTSLayer, Inheritance.call(list.?, "get", .{ index })));
                width = Inheritance.call(rtsLayer.?, "getWidth", .{  });
                height = Inheritance.call(rtsLayer.?, "getHeight", .{  });
                _ = Inheritance.call(graphics.?, "drawRect", .{ Inheritance.arithmetic(.subtract, Inheritance.call(rtsLayer.?, "getXP", .{  }), Inheritance.call(allBinaryTiledLayer.?, "getXP", .{  })), Inheritance.arithmetic(.subtract, Inheritance.call(rtsLayer.?, "getYP", .{  }), Inheritance.call(allBinaryTiledLayer.?, "getYP", .{  })), width, height });
                }
            }
        } else if (!Object.same(geographicMapCellPosition, (jclinit_N71767: { Inheritance.clinit(SimpleGeographicMapCellPositionFactory); break :jclinit_N71767 Inheritance.Declaring(SimpleGeographicMapCellPositionFactory, "NULL_GEOGRAPHIC_MAP_CELL_POSITION").NULL_GEOGRAPHIC_MAP_CELL_POSITION; }))) {
            const point: ?*GPoint = Inheritance.upcast(?*GPoint, Inheritance.call(geographicMapCellPosition.?, "getPoint", .{  }));
            width = Inheritance.call(allBinaryTiledLayer.?, "getCellWidth", .{  });
            height = Inheritance.call(allBinaryTiledLayer.?, "getCellHeight", .{  });
            _ = Inheritance.call(graphics.?, "drawRect", .{ Inheritance.arithmetic(.subtract, Inheritance.call(point.?, "getX", .{  }), Inheritance.call(allBinaryTiledLayer.?, "getXP", .{  })), Inheritance.arithmetic(.subtract, Inheritance.call(point.?, "getY", .{  }), Inheritance.call(allBinaryTiledLayer.?, "getYP", .{  })), width, height });
        }
    }
    

    pub fn updatePaintable(self: *Self) void {
        _ = &self;
    }
    

    pub fn getSelectedBuildingPlayerGameInput(self: *Self) ?*SelectedRTSLayersPlayerGameInput {
        return Inheritance.upcast(?*SelectedRTSLayersPlayerGameInput, self.selectedRTSLayerPlayerGameInput);
    }
    

    pub fn getSelectedRtsFormInput(self: *Self) ?*RTSFormInput {
        return Inheritance.upcast(?*RTSFormInput, self.selectedRtsFormInput);
    }
    

    pub fn setSelectedRtsFormInput(self: *Self, selectedRtsFormInput: ?*RTSFormInput) void {
        _ = Inheritance.call(Inheritance.fieldPointer(self, "logUtil").*.?, "putF", .{ Object.toString(Object.of(Inheritance.call(Inheritance.call(StringMaker.create(), "append", .{ String.literal("RTSFormInput: ") }).?, "append", .{ Inheritance.call(StringUtil.getInstance().?, "toString", .{ selectedRtsFormInput }) }))), self, String.literal("setSelectedRtsFormInput") });
        self.selectedRtsFormInput = selectedRtsFormInput;
    }
    

    pub fn getRtsPlayerLayerInterface(self: *Self) ?*RTSPlayerLayerInterface {
        return Inheritance.upcast(?*RTSPlayerLayerInterface, self.rtsPlayerLayerInterface);
    }
    

    pub fn getRTSLayerInfoPaintable(self: *Self) ?*RTSLayerInfoPaintable {
        return Inheritance.upcast(?*RTSLayerInfoPaintable, self.towerInfoPaintable);
    }
    

    pub fn getMotionGestureInputList(self: *Self) ?*BasicArrayList {
        return Inheritance.upcast(?*BasicArrayList, self.motionGestureInputList);
    }
    

    pub fn getGameCanvas(self: *Self) ?*AllBinaryGameCanvas {
        return Inheritance.upcast(?*AllBinaryGameCanvas, self.gameCanvas);
    }
    

    pub fn isIsSingleKeyProcessing(self: *Self) bool {
        return self.isSingleKeyProcessing;
    }
    

    pub fn getScrollPlayerGameInput(self: *Self) ?*ScrollMapPlayerGameInput {
        return Inheritance.upcast(?*ScrollMapPlayerGameInput, self.scrollPlayerGameInput);
    }
};

