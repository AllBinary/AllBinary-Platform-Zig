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
const Graphics = @import("javax/microedition/lcdui/Graphics.zig").Graphics;
const RTSFormInput = @import("org/allbinary/game/input/form/RTSFormInput.zig").RTSFormInput;
const MultiSelectPaintable = @import("org/allbinary/game/layer/MultiSelectPaintable.zig").MultiSelectPaintable;
const RTSGameStrings = @import("org/allbinary/game/layer/RTSGameStrings.zig").RTSGameStrings;
const RTSLayer = @import("org/allbinary/game/layer/RTSLayer.zig").RTSLayer;
const RTSLayerInfoPaintable = @import("org/allbinary/game/layer/RTSLayerInfoPaintable.zig").RTSLayerInfoPaintable;
const RTSPlayerLayerInterface = @import("org/allbinary/game/layer/RTSPlayerLayerInterface.zig").RTSPlayerLayerInterface;
const GameStateFactory = @import("org/allbinary/game/state/GameStateFactory.zig").GameStateFactory;
const EndLevelNoBuildingSelectedTouchButtonsBuilder = @import("org/allbinary/input/motion/button/EndLevelNoBuildingSelectedTouchButtonsBuilder.zig").EndLevelNoBuildingSelectedTouchButtonsBuilder;
const EndLevelTouchButtonsBuilder = @import("org/allbinary/input/motion/button/EndLevelTouchButtonsBuilder.zig").EndLevelTouchButtonsBuilder;
const NoBuildingSelectedTouchButtonsBuilder = @import("org/allbinary/input/motion/button/NoBuildingSelectedTouchButtonsBuilder.zig").NoBuildingSelectedTouchButtonsBuilder;
const RTSTouchButtonsBuilder = @import("org/allbinary/input/motion/button/RTSTouchButtonsBuilder.zig").RTSTouchButtonsBuilder;
const SelectBuildingSound = @import("org/allbinary/media/audio/SelectBuildingSound.zig").SelectBuildingSound;
const BasicArrayList = @import("org/allbinary/util/BasicArrayList.zig").BasicArrayList;
const CommonSeps = @import("org/allbinary/string/CommonSeps.zig").CommonSeps;
const StringMaker = @import("org/allbinary/logic/string/StringMaker.zig").StringMaker;
const LogUtil = @import("org/allbinary/logic/communication/log/LogUtil.zig").LogUtil;
const BooleanFactory = @import("org/allbinary/logic/java/bool/BooleanFactory.zig").BooleanFactory;
const AllBinaryGameCanvas = @import("org/allbinary/game/displayable/canvas/AllBinaryGameCanvas.zig").AllBinaryGameCanvas;
const AllBinaryGameLayerManager = @import("org/allbinary/game/layer/AllBinaryGameLayerManager.zig").AllBinaryGameLayerManager;
const GameNotificationEvent = @import("org/allbinary/game/layer/hud/event/GameNotificationEvent.zig").GameNotificationEvent;
const GameNotificationEventHandler = @import("org/allbinary/game/layer/hud/event/GameNotificationEventHandler.zig").GameNotificationEventHandler;
const CollidableDestroyableDamageableLayer = @import("org/allbinary/game/layer/special/CollidableDestroyableDamageableLayer.zig").CollidableDestroyableDamageableLayer;
const GPoint = @import("org/allbinary/graphics/GPoint.zig").GPoint;
const PointFactory = @import("org/allbinary/graphics/PointFactory.zig").PointFactory;
const BasicColorFactory = @import("org/allbinary/graphics/color/BasicColorFactory.zig").BasicColorFactory;
const ScrollSelectionForm = @import("org/allbinary/graphics/form/ScrollSelectionForm.zig").ScrollSelectionForm;
const ABCustomItem = @import("org/allbinary/graphics/form/item/ABCustomItem.zig").ABCustomItem;
const NullInitUpdatePaintable = @import("org/allbinary/graphics/paint/NullInitUpdatePaintable.zig").NullInitUpdatePaintable;
const TouchButtonsBuilderFactory = @import("org/allbinary/input/motion/button/TouchButtonsBuilderFactory.zig").TouchButtonsBuilderFactory;
const MotionGestureInput = @import("org/allbinary/input/motion/gesture/MotionGestureInput.zig").MotionGestureInput;
const TouchMotionGestureFactory = @import("org/allbinary/input/motion/gesture/TouchMotionGestureFactory.zig").TouchMotionGestureFactory;
const BaseMotionGestureEventListener = @import("org/allbinary/input/motion/gesture/observer/BaseMotionGestureEventListener.zig").BaseMotionGestureEventListener;
const BasicMotionGesturesHandler = @import("org/allbinary/input/motion/gesture/observer/BasicMotionGesturesHandler.zig").BasicMotionGesturesHandler;
const MotionGestureEvent = @import("org/allbinary/input/motion/gesture/observer/MotionGestureEvent.zig").MotionGestureEvent;
const AllBinaryLayerManager = @import("org/allbinary/layer/AllBinaryLayerManager.zig").AllBinaryLayerManager;
const SmallIntegerSingletonFactory = @import("org/allbinary/logic/math/SmallIntegerSingletonFactory.zig").SmallIntegerSingletonFactory;
const CommonLabels = @import("org/allbinary/string/CommonLabels.zig").CommonLabels;
const StringUtil = @import("org/allbinary/logic/string/StringUtil.zig").StringUtil;
const RectangleCollisionUtil = @import("org/allbinary/math/RectangleCollisionUtil.zig").RectangleCollisionUtil;
const ErrorSound = @import("org/allbinary/media/audio/ErrorSound.zig").ErrorSound;
const BasicGeographicMap = @import("org/allbinary/media/graphics/geography/map/BasicGeographicMap.zig").BasicGeographicMap;
const GeographicMapCellPosition = @import("org/allbinary/media/graphics/geography/map/GeographicMapCellPosition.zig").GeographicMapCellPosition;
const GeographicMapCompositeInterface = @import("org/allbinary/media/graphics/geography/map/GeographicMapCompositeInterface.zig").GeographicMapCompositeInterface;
const ViewPositionBase = @import("org/allbinary/view/ViewPositionBase.zig").ViewPositionBase;
const LayerPositionFinderInterface = @import("org/allbinary/game/input/LayerPositionFinderInterface.zig").LayerPositionFinderInterface;
const RTSPlayerGameInput = @import("org/allbinary/game/input/RTSPlayerGameInput.zig").RTSPlayerGameInput;
const SelectRTSLayerVisitorFactoryInterface = @import("org/allbinary/game/input/SelectRTSLayerVisitorFactoryInterface.zig").SelectRTSLayerVisitorFactoryInterface;
const Exception = @import("java/lang/Exception.zig").Exception;

pub const HumanRTSPlayerGameInput = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.game.input.HumanRTSPlayerGameInput";
    pub const java_interfaces = .{ BaseMotionGestureEventListener };
    base: RTSPlayerGameInput = undefined,
    isDragging: bool = false,
    gameStateFactory: ?*GameStateFactory = null,
    rectangleCollisionUtil: ?*RectangleCollisionUtil = null,
    touchMotionGestureFactory: ?*TouchMotionGestureFactory = null,
    PRESSED: ?*MotionGestureInput = null,
    RELEASED: ?*MotionGestureInput = null,
    touchButtonsBuilderFactory: ?*TouchButtonsBuilderFactory = null,
    notYoursGameNotificationEvent: ?*GameNotificationEvent = null,
    selectedRtsLayer: ?*CollidableDestroyableDamageableLayer = null,
    startPoint: ?*GPoint = null,
    endPoint: ?*GPoint = null,
    POSSIBLE: ?*String = null,
    AT: ?*String = null,
    METHOD: ?*String = null,
    ADDING: ?*String = null,
    SPACE: ?*String = null,
    multiSelectPaintable: ?*MultiSelectPaintable = null,
    // Implements BaseMotionGestureEventListener

    fn initFields(this: *Self) void {
        this.isDragging = false;
        this.gameStateFactory = Inheritance.upcast(?*GameStateFactory, GameStateFactory.getInstance());
        this.rectangleCollisionUtil = Inheritance.upcast(?*RectangleCollisionUtil, RectangleCollisionUtil.getInstance());
        this.touchMotionGestureFactory = Inheritance.upcast(?*TouchMotionGestureFactory, TouchMotionGestureFactory.getInstance());
        this.PRESSED = Inheritance.upcast(?*MotionGestureInput, Inheritance.fieldPointer(this.touchMotionGestureFactory.?, "PRESSED").*);
        this.RELEASED = Inheritance.upcast(?*MotionGestureInput, Inheritance.fieldPointer(this.touchMotionGestureFactory.?, "RELEASED").*);
        
        
        this.selectedRtsLayer = Inheritance.upcast(?*CollidableDestroyableDamageableLayer, CollidableDestroyableDamageableLayer.getNullInstance());
        this.startPoint = Inheritance.upcast(?*GPoint, Inheritance.fieldPointer(PointFactory.getInstance().?, "ZERO_ZERO").*);
        this.endPoint = Inheritance.upcast(?*GPoint, Inheritance.fieldPointer(PointFactory.getInstance().?, "ZERO_ZERO").*);
        this.POSSIBLE = String.literal("Possible: ");
        this.AT = String.literal("At: ");
        this.METHOD = String.literal("makeSelection");
        this.ADDING = String.literal("Adding: ");
        this.SPACE = Inheritance.upcast(?*String, CommonSeps.getInstance().?.SPACE);
        this.multiSelectPaintable = MultiSelectPaintable.create();
    }
    

    pub fn create8(gameCanvas: ?*AllBinaryGameCanvas, inputList: ?*BasicArrayList, playerInputId: i32, towerInfoPaintable: ?*RTSLayerInfoPaintable, rtsPlayerLayerInterface: ?*RTSPlayerLayerInterface, layerPositionFinderInterface: ?*LayerPositionFinderInterface, selectRTSLayerVisitorFactoryInterface: ?*SelectRTSLayerVisitorFactoryInterface, touchButtonsBuilderFactory: ?*TouchButtonsBuilderFactory) *Self {
        const this = allocator.create(Self) catch unreachable;
        this.* = .{};
        Inheritance.setDynamic(this);
        this.jinit8(gameCanvas, inputList, playerInputId, towerInfoPaintable, rtsPlayerLayerInterface, layerPositionFinderInterface, selectRTSLayerVisitorFactoryInterface, touchButtonsBuilderFactory);
        return this;
    }

    pub fn jinit8(this: *Self, gameCanvas: ?*AllBinaryGameCanvas, inputList: ?*BasicArrayList, playerInputId: i32, towerInfoPaintable: ?*RTSLayerInfoPaintable, rtsPlayerLayerInterface: ?*RTSPlayerLayerInterface, layerPositionFinderInterface: ?*LayerPositionFinderInterface, selectRTSLayerVisitorFactoryInterface: ?*SelectRTSLayerVisitorFactoryInterface, touchButtonsBuilderFactory: ?*TouchButtonsBuilderFactory) void {
        _ = &this;
        Inheritance.construct(&this.base, "create7", .{ gameCanvas, inputList, playerInputId, towerInfoPaintable, rtsPlayerLayerInterface, layerPositionFinderInterface, selectRTSLayerVisitorFactoryInterface });
        this.initFields();
        this.touchButtonsBuilderFactory = touchButtonsBuilderFactory;
        const basicColorFactory: ?*BasicColorFactory = Inheritance.upcast(?*BasicColorFactory, BasicColorFactory.getInstance());
        this.notYoursGameNotificationEvent = Inheritance.callStatic(GameNotificationEvent, "create5", .{ this, Inheritance.fieldPointer(RTSGameStrings.getInstance().?, "NOT_YOURS").*, Inheritance.call(SmallIntegerSingletonFactory.getInstance().?, "getAt", .{ 2 }), Inheritance.fieldPointer(basicColorFactory.?, "PINK").*, Inheritance.fieldPointer(BooleanFactory.getInstance().?, "FALSE").* });
        _ = Inheritance.call(BasicMotionGesturesHandler.getInstance().?, "addListenerInterface", .{ this });
        Inheritance.bindOverrides(this);
    }
    

    // throws Exception
    pub fn setAllBinaryGameLayerManager(self: *Self, allBinaryGameLayerManager: ?*AllBinaryGameLayerManager) void {
        const geographicMapCompositeInterface: ?*GeographicMapCompositeInterface = Inheritance.upcast(?*GeographicMapCompositeInterface, Inheritance.cast(?*GeographicMapCompositeInterface, allBinaryGameLayerManager));
        const geographicMapInterface: ?*BasicGeographicMap = Inheritance.upcast(?*BasicGeographicMap, Inheritance.call(geographicMapCompositeInterface.?, "getGeographicMapInterface", .{  })[@intCast(0)]);
        _ = Inheritance.call(self.notYoursGameNotificationEvent.?, "setBasicColorP", .{ Inheritance.call(geographicMapInterface.?, "getForegroundBasicColor", .{  }) });
    }
    

    // throws Exception
    pub fn processDraggingMotionInput(self: *Self, layerManager: ?*AllBinaryLayerManager) bool {
        const motionGestureEvent: ?*MotionGestureEvent = Inheritance.upcast(?*MotionGestureEvent, Inheritance.cast(?*MotionGestureEvent, Inheritance.call(Inheritance.call(self, "getMotionGestureInputList", .{  }).?, "get", .{ Inheritance.call(Inheritance.call(self, "getMotionGestureInputList", .{  }).?, "size", .{  }) - 1 })));
        const motionGestureInput: ?*MotionGestureInput = Inheritance.upcast(?*MotionGestureInput, Inheritance.call(motionGestureEvent.?, "getMotionGesture", .{  }));
        const rtsFormInput: ?*RTSFormInput = Inheritance.upcast(?*RTSFormInput, Inheritance.call(self, "getSelectedRtsFormInput", .{  }));
        if (Object.same(motionGestureInput, self.PRESSED)) {
            const point: ?*GPoint = Inheritance.upcast(?*GPoint, Inheritance.call(motionGestureEvent.?, "getCurrentPoint", .{  }));
            if (Inheritance.call(Inheritance.call(Inheritance.call(self, "getRtsPlayerLayerInterface", .{  }).?, "getCurrentScrollSelectionForm", .{  }).?, "isInForm", .{ point })) {
                self.isDragging = Inheritance.call(rtsFormInput.?, "processSticky", .{ Inheritance.call(self, "getSelectedRtsLayer", .{  }), Inheritance.call(self, "getRtsPlayerLayerInterface", .{  }), layerManager, point });
            }
        } else if (Object.same(motionGestureInput, self.RELEASED)) {
            const point: ?*GPoint = Inheritance.upcast(?*GPoint, Inheritance.call(motionGestureEvent.?, "getCurrentPoint", .{  }));
            if (Inheritance.call(Inheritance.call(Inheritance.call(self, "getRtsPlayerLayerInterface", .{  }).?, "getCurrentScrollSelectionForm", .{  }).?, "isInForm", .{ point })) {
                _ = Inheritance.call(rtsFormInput.?, "processAtPoint", .{ Inheritance.call(self, "getSelectedRtsLayer", .{  }), Inheritance.call(self, "getRtsPlayerLayerInterface", .{  }), layerManager, point });
            } else if (Inheritance.call(rtsFormInput.?, "isStickyItemSelected", .{  })) {
                const previousRtsFormInput: ?*RTSFormInput = rtsFormInput;
                _ = Inheritance.call(self, "select", .{ motionGestureEvent });
                _ = Inheritance.call(Inheritance.call(self, "getSelectedBuildingPlayerGameInput", .{  }).?, "selectAllPreselected", .{  });
                _ = Inheritance.call(previousRtsFormInput.?, "processAtPoint", .{ Inheritance.call(self, "getSelectedRtsLayer", .{  }), Inheritance.call(self, "getRtsPlayerLayerInterface", .{  }), layerManager, point });
                _ = Inheritance.call(Inheritance.call(self, "getSelectedBuildingPlayerGameInput", .{  }).?, "deselectAllPreselected", .{  });
            } else {
                _ = Inheritance.call(self, "select", .{ motionGestureEvent });
            }
            _ = Inheritance.call(rtsFormInput.?, "setStickyItemSelected", .{ false });
            _ = Inheritance.call(rtsFormInput.?, "setSelectedStickyItem", .{ ABCustomItem.getNullInstance() });
            _ = Inheritance.call(rtsFormInput.?, "setSelectedStickyItemIndex", .{ -1 });
            return true;
        }
        return false;
    }
    

    pub fn makeSelection(self: *Self) void {
        const rtsLayerList: ?*BasicArrayList = Inheritance.upcast(?*BasicArrayList, Inheritance.fieldPointer(Inheritance.call(Inheritance.call(self, "getRtsPlayerLayerInterface", .{  }).?, "getPlayerOwnedRTSLayers", .{  }).?, "rtsLayerList").*);
        var rectX1: i32 = Inheritance.call(self.startPoint.?, "getX", .{  });
        var rectY1: i32 = Inheritance.call(self.startPoint.?, "getY", .{  });
        var rectX2: i32 = Inheritance.call(self.endPoint.?, "getX", .{  });
        var rectY2: i32 = Inheritance.call(self.endPoint.?, "getY", .{  });
        if (rectX1 > rectX2) {
            rectX2 = rectX1;
            rectX1 = Inheritance.call(self.endPoint.?, "getX", .{  });
        }
        if (rectY1 > rectY2) {
            rectY2 = rectY1;
            rectY1 = Inheritance.call(self.endPoint.?, "getY", .{  });
        }
        const stringBuffer: ?*StringMaker = StringMaker.create();
        _ = Inheritance.call(stringBuffer.?, "append", .{ self.AT });
        _ = Inheritance.call(stringBuffer.?, "appendint", .{ rectX1 });
        _ = Inheritance.call(stringBuffer.?, "append", .{ self.SPACE });
        _ = Inheritance.call(stringBuffer.?, "appendint", .{ rectY1 });
        _ = Inheritance.call(stringBuffer.?, "append", .{ self.SPACE });
        _ = Inheritance.call(stringBuffer.?, "appendint", .{ rectX2 });
        _ = Inheritance.call(stringBuffer.?, "append", .{ self.SPACE });
        _ = Inheritance.call(stringBuffer.?, "appendint", .{ rectY2 });
        _ = Inheritance.call(Inheritance.fieldPointer(self, "logUtil").*.?, "putF", .{ Object.toString(Object.of(stringBuffer)), self, self.METHOD });
        var rtsLayer: ?*RTSLayer = null;
        {
            var index: i32 = Inheritance.call(rtsLayerList.?, "size", .{  }) - 1;
            while (index >= 0) : (index -= 1) {
            rtsLayer = Inheritance.upcast(@TypeOf(rtsLayer), Inheritance.cast(?*RTSLayer, Inheritance.call(rtsLayerList.?, "get", .{ index })));
            _ = Inheritance.call(stringBuffer.?, "delete", .{ 0, Inheritance.call(stringBuffer.?, "length", .{  }) });
            const viewPosition: ?*ViewPositionBase = Inheritance.upcast(?*ViewPositionBase, Inheritance.call(rtsLayer.?, "getViewPosition", .{  }));
            _ = Inheritance.call(stringBuffer.?, "append", .{ self.POSSIBLE });
            _ = Inheritance.call(stringBuffer.?, "append", .{ Inheritance.call(rtsLayer.?, "getName", .{  }) });
            _ = Inheritance.call(stringBuffer.?, "append", .{ self.SPACE });
            _ = Inheritance.call(stringBuffer.?, "append", .{ self.AT });
            _ = Inheritance.call(stringBuffer.?, "appendint", .{ Inheritance.number(i32, (Inheritance.plus(Inheritance.call(viewPosition.?, "getX", .{  }), Inheritance.call(rtsLayer.?, "getHalfWidth", .{  })))) });
            _ = Inheritance.call(stringBuffer.?, "append", .{ self.SPACE });
            _ = Inheritance.call(stringBuffer.?, "appendint", .{ Inheritance.number(i32, (Inheritance.plus(Inheritance.call(viewPosition.?, "getY", .{  }), Inheritance.call(rtsLayer.?, "getHalfHeight", .{  })))) });
            _ = Inheritance.call(Inheritance.fieldPointer(self, "logUtil").*.?, "putF", .{ Object.toString(Object.of(stringBuffer)), self, self.METHOD });
            if (Inheritance.call(self.rectangleCollisionUtil.?, "isInside", .{ rectX1, rectY1, rectX2, rectY2, Inheritance.plus(Inheritance.call(viewPosition.?, "getX", .{  }), Inheritance.call(rtsLayer.?, "getHalfWidth", .{  })), Inheritance.plus(Inheritance.call(viewPosition.?, "getY", .{  }), Inheritance.call(rtsLayer.?, "getHalfHeight", .{  })) })) {
                _ = Inheritance.call(Inheritance.fieldPointer(self, "logUtil").*.?, "putF", .{ Object.toString(Object.of(Inheritance.call(Inheritance.call(StringMaker.create(), "append", .{ self.ADDING }).?, "append", .{ Inheritance.call(rtsLayer.?, "getName", .{  }) }))), self, self.METHOD });
                _ = Inheritance.call(rtsLayer.?, "select", .{  });
                _ = Inheritance.call(Inheritance.call(self, "getSelectedBuildingPlayerGameInput", .{  }).?, "addSelectedRTSLayer", .{ rtsLayer });
            }
            }
        }
        const gameLayer: ?*CollidableDestroyableDamageableLayer = Inheritance.upcast(?*CollidableDestroyableDamageableLayer, Inheritance.call(Inheritance.call(self, "getSelectedBuildingPlayerGameInput", .{  }).?, "getLastSelectedRtsLayer", .{  }));
        if (!Object.same(gameLayer, CollidableDestroyableDamageableLayer.getNullInstance())) {
            const lastRTSLayer: ?*RTSLayer = Inheritance.upcast(?*RTSLayer, Inheritance.cast(?*RTSLayer, gameLayer));
            if (!Object.same(Inheritance.call(lastRTSLayer.?, "getScrollSelectionForm", .{  }), ScrollSelectionForm.getNullScrollSelectionForm())) {
                _ = Inheritance.call(self, "updateForm", .{ Inheritance.call(lastRTSLayer.?, "getScrollSelectionForm", .{  }), Inheritance.call(lastRTSLayer.?, "getRTSFormInput", .{  }) });
                _ = Inheritance.call(self, "setSelectedRtsLayer", .{ lastRTSLayer });
            }
        }
        _ = Inheritance.call(self, "updatePaintable", .{  });
    }
    

    // throws Exception
    pub fn processSelectionBoxMotionInput(self: *Self, layerManager: ?*AllBinaryLayerManager) void {
        _ = layerManager;
        {
            var index: i32 = Inheritance.call(Inheritance.call(self, "getMotionGestureInputList", .{  }).?, "size", .{  }) - 1;
            while (index >= 0) : (index -= 1) {
            const motionGestureEvent: ?*MotionGestureEvent = Inheritance.upcast(?*MotionGestureEvent, Inheritance.cast(?*MotionGestureEvent, Inheritance.call(Inheritance.call(self, "getMotionGestureInputList", .{  }).?, "get", .{ index })));
            const motionGestureInput: ?*MotionGestureInput = Inheritance.upcast(?*MotionGestureInput, Inheritance.call(motionGestureEvent.?, "getMotionGesture", .{  }));
            const point: ?*GPoint = Inheritance.upcast(?*GPoint, Inheritance.call(motionGestureEvent.?, "getCurrentPoint", .{  }));
            if (Object.same(motionGestureInput, Inheritance.fieldPointer(self.touchMotionGestureFactory.?, "PRESSED").*)) {
                self.startPoint = point;
                self.endPoint = point;
            } else if (Object.same(motionGestureInput, Inheritance.fieldPointer(self.touchMotionGestureFactory.?, "RELEASED").*)) {
                self.endPoint = point;
                _ = Inheritance.call(self, "makeSelection", .{  });
                self.startPoint = Inheritance.upcast(@TypeOf(self.startPoint), Inheritance.fieldPointer(PointFactory.getInstance().?, "ZERO_ZERO").*);
                self.endPoint = Inheritance.upcast(@TypeOf(self.endPoint), Inheritance.fieldPointer(PointFactory.getInstance().?, "ZERO_ZERO").*);
            } else {
                self.endPoint = point;
            }
            }
        }
    }
    

    // throws Exception
    pub fn processMotionInput(self: *Self, layerManager: ?*AllBinaryLayerManager) void {
        if (Inheritance.call(Inheritance.call(self, "getMotionGestureInputList", .{  }).?, "size", .{  }) > 0) {
            const endDrag: bool = Inheritance.call(self, "processDraggingMotionInput", .{ layerManager });
            if (!self.isDragging) {
                _ = Inheritance.call(self, "processSelectionBoxMotionInput", .{ layerManager });
            }
            if (endDrag) {
                self.isDragging = false;
            }
        }
        _ = Inheritance.call(Inheritance.call(self, "getMotionGestureInputList", .{  }).?, "clear", .{  });
    }
    

    pub fn setSelectedRtsFormInput(self: *Self, selectedRtsFormInput: ?*RTSFormInput) void {
        const logUtil: ?*LogUtil = Inheritance.upcast(?*LogUtil, LogUtil.getInstance()); _ = logUtil;
        _ = Inheritance.call(Inheritance.fieldPointer(self, "logUtil").*.?, "putF", .{ Object.toString(Object.of(Inheritance.call(Inheritance.call(StringMaker.create(), "append", .{ Inheritance.fieldPointer(CommonLabels.getInstance().?, "START").* }).?, "append", .{ Inheritance.call(StringUtil.getInstance().?, "toString", .{ selectedRtsFormInput }) }))), self, String.literal("setSelectedRtsFormInput") });
        _ = Inheritance.callSuper(&self.base, "setSelectedRtsFormInput", .{ selectedRtsFormInput });
        _ = Inheritance.call(self, "setSelectedRtsLayer", .{ CollidableDestroyableDamageableLayer.getNullInstance() });
    }
    

    pub fn updateFormForLayer(self: *Self, rtsLayer: ?*RTSLayer) void {
        const scrollSelectionForm: ?*ScrollSelectionForm = Inheritance.upcast(?*ScrollSelectionForm, Inheritance.call(rtsLayer.?, "getScrollSelectionForm", .{  }));
        if (!Object.same(scrollSelectionForm, ScrollSelectionForm.getNullScrollSelectionForm()) and Object.same(Inheritance.call(Inheritance.call(self, "getRtsPlayerLayerInterface", .{  }).?, "getGroupInterface", .{  })[@intCast(0)], Inheritance.call(rtsLayer.?, "getGroupInterface", .{  })[@intCast(0)])) {
            _ = Inheritance.call(self, "updateForm", .{ scrollSelectionForm, Inheritance.call(rtsLayer.?, "getRTSFormInput", .{  }) });
            _ = Inheritance.call(Inheritance.call(self, "getSelectedBuildingPlayerGameInput", .{  }).?, "setSelectedRTSLayer", .{ CollidableDestroyableDamageableLayer.getNullInstance() });
            _ = Inheritance.call(self, "setSelectedRtsLayer", .{ rtsLayer });
        } else {
            _ = Inheritance.call(Inheritance.call(self, "getRtsPlayerLayerInterface", .{  }).?, "setCurrentScrollSelectionForm", .{ Inheritance.call(Inheritance.call(self, "getRtsPlayerLayerInterface", .{  }).?, "getBuildingScrollSelectionForm", .{  }) });
            _ = Inheritance.call(self, "setSelectedRtsFormInput", .{ Inheritance.call(Inheritance.call(self, "getRtsPlayerLayerInterface", .{  }).?, "getRTSFormInput", .{  }) });
            _ = Inheritance.call(Inheritance.call(self, "getSelectedBuildingPlayerGameInput", .{  }).?, "setSelectedRTSLayer", .{ CollidableDestroyableDamageableLayer.getNullInstance() });
        }
    }
    

    pub fn updateForm(self: *Self, scrollSelectionForm: ?*ScrollSelectionForm, rtfFormInput: ?*RTSFormInput) void {
        _ = Inheritance.call(Inheritance.call(self, "getRtsPlayerLayerInterface", .{  }).?, "setCurrentScrollSelectionForm", .{ scrollSelectionForm });
        _ = Inheritance.call(self, "setSelectedRtsFormInput", .{ rtfFormInput });
    }
    

    // throws Exception
    pub fn setSelectedRTSLayer(self: *Self, rtSLayer: ?*CollidableDestroyableDamageableLayer, geographicMapCellPosition: ?*GeographicMapCellPosition) void {
        if (!Object.same(rtSLayer, CollidableDestroyableDamageableLayer.getNullInstance()) and !Object.same(Inheritance.call(Inheritance.call(self, "getRtsPlayerLayerInterface", .{  }).?, "getGroupInterface", .{  })[@intCast(0)], Inheritance.call(rtSLayer.?, "getGroupInterface", .{  })[@intCast(0)])) {
            _ = Inheritance.call(Inheritance.call(self, "getRtsPlayerLayerInterface", .{  }).?, "add", .{ ErrorSound.getInstance() });
            _ = Inheritance.call(GameNotificationEventHandler.getInstance().?, "fireEvent", .{ self.notYoursGameNotificationEvent });
            return;
        }
        const gameCanvas: ?*AllBinaryGameCanvas = Inheritance.upcast(?*AllBinaryGameCanvas, Inheritance.call(self, "getGameCanvas", .{  }));
        if (!Object.same(rtSLayer, CollidableDestroyableDamageableLayer.getNullInstance())) {
            _ = Inheritance.call(Inheritance.call(self, "getRtsPlayerLayerInterface", .{  }).?, "add", .{ SelectBuildingSound.getInstance() });
            const rtsLayer: ?*RTSLayer = Inheritance.upcast(?*RTSLayer, Inheritance.cast(?*RTSLayer, rtSLayer));
            _ = Inheritance.call(rtsLayer.?, "select", .{  });
            _ = Inheritance.call(self, "updateFormForLayer", .{ rtsLayer });
            if (Object.same(Inheritance.call(gameCanvas.?, "getGameState", .{  }), Inheritance.fieldPointer(self.gameStateFactory.?, "PLAYING_GAME_STATE").*)) {
                if (Inheritance.call(rtsLayer.?, "isSelfUpgradeable", .{  })) {
                    _ = Inheritance.call(gameCanvas.?, "updateCurrentTouchInputFactory", .{ RTSTouchButtonsBuilder.create() });
                } else {
                    _ = Inheritance.call(gameCanvas.?, "updateCurrentTouchInputFactory", .{ NoBuildingSelectedTouchButtonsBuilder.create() });
                }
            } else {
                const endLevelTouchButtonsBuilder: ?*EndLevelTouchButtonsBuilder = EndLevelTouchButtonsBuilder.create();
                if (!Object.isNull(self.touchButtonsBuilderFactory)) {
                    _ = Inheritance.call(endLevelTouchButtonsBuilder.?, "add", .{ Inheritance.call(self.touchButtonsBuilderFactory.?, "getInstance", .{  }) });
                }
                _ = Inheritance.call(gameCanvas.?, "updateCurrentTouchInputFactory", .{ endLevelTouchButtonsBuilder });
            }
        } else {
            _ = Inheritance.call(Inheritance.fieldPointer(self, "logUtil").*.?, "putF", .{ String.literal("Set Player Default Form"), self, String.literal("setSelectedRTSLayer") });
            _ = Inheritance.call(Inheritance.call(self, "getRtsPlayerLayerInterface", .{  }).?, "setCurrentScrollSelectionForm", .{ Inheritance.call(Inheritance.call(self, "getRtsPlayerLayerInterface", .{  }).?, "getBuildingScrollSelectionForm", .{  }) });
            _ = Inheritance.call(self, "setSelectedRtsFormInput", .{ Inheritance.call(Inheritance.call(self, "getRtsPlayerLayerInterface", .{  }).?, "getRTSFormInput", .{  }) });
            _ = Inheritance.call(Inheritance.call(self, "getSelectedBuildingPlayerGameInput", .{  }).?, "setSelectedRTSLayer", .{ CollidableDestroyableDamageableLayer.getNullInstance() });
            if (Object.same(Inheritance.call(gameCanvas.?, "getGameState", .{  }), Inheritance.fieldPointer(self.gameStateFactory.?, "PLAYING_GAME_STATE").*)) {
                _ = Inheritance.call(gameCanvas.?, "updateCurrentTouchInputFactory", .{ NoBuildingSelectedTouchButtonsBuilder.create() });
            } else {
                const endLevelNoBuildingSelectedTouchButtonsBuilder: ?*EndLevelNoBuildingSelectedTouchButtonsBuilder = EndLevelNoBuildingSelectedTouchButtonsBuilder.create();
                if (!Object.isNull(self.touchButtonsBuilderFactory)) {
                    _ = Inheritance.call(endLevelNoBuildingSelectedTouchButtonsBuilder.?, "add", .{ Inheritance.call(self.touchButtonsBuilderFactory.?, "getInstance", .{  }) });
                }
                _ = Inheritance.call(gameCanvas.?, "updateCurrentTouchInputFactory", .{ endLevelNoBuildingSelectedTouchButtonsBuilder });
            }
        }
        _ = Inheritance.call(Inheritance.call(self, "getSelectedRtsFormInput", .{  }).?, "setSelectedGeographicCellPosition", .{ geographicMapCellPosition });
        _ = Inheritance.call(Inheritance.call(self, "getSelectedBuildingPlayerGameInput", .{  }).?, "setSelectedRTSLayer", .{ rtSLayer });
        _ = Inheritance.call(self, "updatePaintable", .{  });
    }
    

    pub fn updatePaintable(self: *Self) void {
        const list: ?*BasicArrayList = Inheritance.upcast(?*BasicArrayList, Inheritance.call(Inheritance.call(self, "getSelectedBuildingPlayerGameInput", .{  }).?, "getSelectedBasicArrayList", .{  }));
        if (Inheritance.call(list.?, "size", .{  }) > 1) {
            const geographicMapCompositeInterface: ?*GeographicMapCompositeInterface = Inheritance.upcast(?*GeographicMapCompositeInterface, Inheritance.cast(?*GeographicMapCompositeInterface, Inheritance.call(self, "getGameCanvas", .{  })));
            const geographicMapInterface: ?*BasicGeographicMap = Inheritance.upcast(?*BasicGeographicMap, Inheritance.call(geographicMapCompositeInterface.?, "getGeographicMapInterface", .{  })[@intCast(0)]);
            _ = Inheritance.call(self.multiSelectPaintable.?, "setBasicColorP", .{ Inheritance.call(geographicMapInterface.?, "getForegroundBasicColor", .{  }) });
            _ = Inheritance.call(self.multiSelectPaintable.?, "update", .{ list });
            _ = Inheritance.call(Inheritance.call(self, "getRTSLayerInfoPaintable", .{  }).?, "updateRTSLayerInfoSelection", .{ self.multiSelectPaintable });
        } else if (Inheritance.call(list.?, "size", .{  }) == 1) {
            const rtsLayer: ?*RTSLayer = Inheritance.upcast(?*RTSLayer, Inheritance.cast(?*RTSLayer, Inheritance.call(list.?, "get", .{ 0 })));
            _ = Inheritance.call(Inheritance.call(self, "getRTSLayerInfoPaintable", .{  }).?, "updateRTSLayerInfoSelection", .{ Inheritance.call(rtsLayer.?, "createHudPaintable", .{  }) });
        } else {
            _ = Inheritance.call(Inheritance.call(self, "getRTSLayerInfoPaintable", .{  }).?, "updateRTSLayerInfoInit", .{ NullInitUpdatePaintable.getInstance() });
        }
    }
    

    pub fn paint(self: *Self, graphics: ?*Graphics) void {
        _ = Inheritance.callSuper(&self.base, "paint", .{ graphics });
        if (!Object.same(self.startPoint, Inheritance.fieldPointer(PointFactory.getInstance().?, "ZERO_ZERO").*) and !Object.same(self.endPoint, Inheritance.fieldPointer(PointFactory.getInstance().?, "ZERO_ZERO").*)) {
            _ = Inheritance.call(graphics.?, "setColor", .{ Inheritance.call(Inheritance.fieldPointer(BasicColorFactory.getInstance().?, "RED").*.?, "intValue", .{  }) });
            var rectX1: i32 = Inheritance.call(self.startPoint.?, "getX", .{  });
            var rectY1: i32 = Inheritance.call(self.startPoint.?, "getY", .{  });
            var rectX2: i32 = Inheritance.call(self.endPoint.?, "getX", .{  });
            var rectY2: i32 = Inheritance.call(self.endPoint.?, "getY", .{  });
            if (rectX1 > rectX2) {
                rectX2 = rectX1;
                rectX1 = Inheritance.call(self.endPoint.?, "getX", .{  });
            }
            if (rectY1 > rectY2) {
                rectY2 = rectY1;
                rectY1 = Inheritance.call(self.endPoint.?, "getY", .{  });
            }
            _ = Inheritance.call(graphics.?, "drawRect", .{ rectX1, rectY1, rectX2 - rectX1, rectY2 - rectY1 });
        }
    }
    

    pub fn onMotionGestureEvent(self: *Self, motionGestureEvent: ?*MotionGestureEvent) void {
        _ = Inheritance.call(Inheritance.call(self, "getMotionGestureInputList", .{  }).?, "add", .{ motionGestureEvent });
    }
    

    pub fn onScrolledMotionGestureEvent(self: *Self, motionGestureEvent: ?*MotionGestureEvent) void {
        _ = motionGestureEvent;
        _ = &self;
    }
    

    pub fn getSelectedRtsLayer(self: *Self) ?*CollidableDestroyableDamageableLayer {
        return Inheritance.upcast(?*CollidableDestroyableDamageableLayer, self.selectedRtsLayer);
    }
    

    pub fn setSelectedRtsLayer(self: *Self, selectedRtsLayer: ?*CollidableDestroyableDamageableLayer) void {
        self.selectedRtsLayer = selectedRtsLayer;
    }
};

