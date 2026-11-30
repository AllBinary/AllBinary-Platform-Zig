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
// package org.allbinary.game.ag.ai

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const Canvas = @import("javax/microedition/lcdui/Canvas.zig").Canvas;
const ArtificialIntelligenceInterface = @import("org/allbinary/ai/ArtificialIntelligenceInterface.zig").ArtificialIntelligenceInterface;
const Direction = @import("org/allbinary/direction/Direction.zig").Direction;
const DirectionFactory = @import("org/allbinary/direction/DirectionFactory.zig").DirectionFactory;
const DirectionalCompositeInterface = @import("org/allbinary/direction/DirectionalCompositeInterface.zig").DirectionalCompositeInterface;
const DirectionalInterface = @import("org/allbinary/direction/DirectionalInterface.zig").DirectionalInterface;
const BasicAI = @import("org/allbinary/game/ai/BasicAI.zig").BasicAI;
const DestroyedEvent = @import("org/allbinary/game/combat/destroy/event/DestroyedEvent.zig").DestroyedEvent;
const DestroyedEventHandler = @import("org/allbinary/game/combat/destroy/event/DestroyedEventHandler.zig").DestroyedEventHandler;
const DestroyedEventListenerInterface = @import("org/allbinary/game/combat/destroy/event/DestroyedEventListenerInterface.zig").DestroyedEventListenerInterface;
const Group = @import("org/allbinary/game/identification/Group.zig").Group;
const GameInput = @import("org/allbinary/game/input/GameInput.zig").GameInput;
const BasicVelocityProperties = @import("org/allbinary/game/physics/velocity/BasicVelocityProperties.zig").BasicVelocityProperties;
const VelocityInterfaceCompositeInterface = @import("org/allbinary/game/physics/velocity/VelocityInterfaceCompositeInterface.zig").VelocityInterfaceCompositeInterface;
const TrackingEvent = @import("org/allbinary/game/tracking/TrackingEvent.zig").TrackingEvent;
const TrackingEventHandler = @import("org/allbinary/game/tracking/TrackingEventHandler.zig").TrackingEventHandler;
const TrackingEventListenerInterface = @import("org/allbinary/game/tracking/TrackingEventListenerInterface.zig").TrackingEventListenerInterface;
const AllBinaryLayer = @import("org/allbinary/layer/AllBinaryLayer.zig").AllBinaryLayer;
const AllBinaryLayerManager = @import("org/allbinary/layer/AllBinaryLayerManager.zig").AllBinaryLayerManager;
const ForcedLogUtil = @import("org/allbinary/logic/communication/log/ForcedLogUtil.zig").ForcedLogUtil;
const MathUtil = @import("org/allbinary/logic/math/MathUtil.zig").MathUtil;
const StringMaker = @import("org/allbinary/logic/string/StringMaker.zig").StringMaker;
const StringUtil = @import("org/allbinary/logic/string/StringUtil.zig").StringUtil;
const AllBinaryEventObject = @import("org/allbinary/logic/util/event/AllBinaryEventObject.zig").AllBinaryEventObject;
const EventStrings = @import("org/allbinary/logic/util/event/EventStrings.zig").EventStrings;
const Visitor = @import("org/allbinary/logic/util/visitor/Visitor.zig").Visitor;
const GameTickTimeDelayHelper = @import("org/allbinary/time/GameTickTimeDelayHelper.zig").GameTickTimeDelayHelper;
const GameTickTimeDelayHelperFactory = @import("org/allbinary/time/GameTickTimeDelayHelperFactory.zig").GameTickTimeDelayHelperFactory;
const TimeDelayHelper = @import("org/allbinary/time/TimeDelayHelper.zig").TimeDelayHelper;
const BasicArrayList = @import("org/allbinary/util/BasicArrayList.zig").BasicArrayList;
const BasicArrayListD = @import("org/allbinary/util/BasicArrayListD.zig").BasicArrayListD;
const Exception = @import("java/lang/Exception.zig").Exception;

pub const DiveAndDirectionalTrackingAI = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.game.ag.ai.DiveAndDirectionalTrackingAI";
    pub const java_interfaces = .{ TrackingEventListenerInterface, DestroyedEventListenerInterface };
    base: BasicAI = undefined,
    mathUtil: ?*MathUtil = null,
    directionFactory: ?*DirectionFactory = null,
    gameTickTimeDelayHelper: ?*GameTickTimeDelayHelper = null,
    timeDelayHelper: ?*TimeDelayHelper = null,
    list: ?*BasicArrayList = null,
    directionalInterface: ?*DirectionalInterface = null,
    velocityInterface: ?*BasicVelocityProperties = null,
    directionToKeyMap: []i32 = &.{},
    initialDropped: bool = false,
    diveP: bool = false,
    directionOfTarget: ?*Direction = null,
    MIN_DISTANCE: i32 = 0,
    lastTrackingLayerInterface: ?*AllBinaryLayer = null,
    artificialIntelligenceInterface: ?*ArtificialIntelligenceInterface = null,
    aiVistor: ?*Visitor = null,
    lastDirection: ?*Direction = null,
    // Implements TrackingEventListenerInterface
    // Implements DestroyedEventListenerInterface

    fn initFields(this: *Self) void {
        this.mathUtil = Inheritance.upcast(?*MathUtil, MathUtil.getInstance());
        this.directionFactory = Inheritance.upcast(?*DirectionFactory, DirectionFactory.getInstance());
        this.gameTickTimeDelayHelper = Inheritance.upcast(?*GameTickTimeDelayHelper, GameTickTimeDelayHelperFactory.getInstance());
        this.timeDelayHelper = Inheritance.callStatic(TimeDelayHelper, "create1", .{ 500 });
        this.list = Inheritance.upcast(?*BasicArrayList, BasicArrayListD.create());
        
        
        this.directionToKeyMap = (allocator.dupe(i32, &[_]i32{ (jclinit_N66892: { Inheritance.clinit(Canvas); break :jclinit_N66892 Inheritance.Declaring(Canvas, "LEFT").LEFT; }), (jclinit_N66908: { Inheritance.clinit(Canvas); break :jclinit_N66908 Inheritance.Declaring(Canvas, "DOWN").DOWN; }), (jclinit_N66924: { Inheritance.clinit(Canvas); break :jclinit_N66924 Inheritance.Declaring(Canvas, "UP").UP; }), (jclinit_N66940: { Inheritance.clinit(Canvas); break :jclinit_N66940 Inheritance.Declaring(Canvas, "RIGHT").RIGHT; }) }) catch unreachable);
        this.initialDropped = false;
        this.diveP = false;
        this.directionOfTarget = Inheritance.upcast(?*Direction, Inheritance.callStatic(Direction, "getInstance", .{ 0 }));
        this.MIN_DISTANCE = 40;
        this.lastTrackingLayerInterface = Inheritance.upcast(?*AllBinaryLayer, (jclinit_N67132: { Inheritance.clinit(AllBinaryLayer); break :jclinit_N67132 Inheritance.Declaring(AllBinaryLayer, "NULL_ALLBINARY_LAYER").NULL_ALLBINARY_LAYER; }));
        
        
        this.lastDirection = Inheritance.upcast(?*Direction, Inheritance.fieldPointer(DirectionFactory.getInstance().?, "NO_DIRECTION").*);
    }
    

    pub fn create4(ownerLayerInterface: ?*AllBinaryLayer, artificialIntelligenceInterface: ?*ArtificialIntelligenceInterface, gameInput: ?*GameInput, visitor: ?*Visitor) *Self {
        const this = allocator.create(Self) catch unreachable;
        this.* = .{};
        Inheritance.setDynamic(this);
        this.jinit4(ownerLayerInterface, artificialIntelligenceInterface, gameInput, visitor);
        return this;
    }

    pub fn jinit4(this: *Self, ownerLayerInterface: ?*AllBinaryLayer, artificialIntelligenceInterface: ?*ArtificialIntelligenceInterface, gameInput: ?*GameInput, visitor: ?*Visitor) void {
        _ = &this;
        Inheritance.construct(&this.base, "create2", .{ ownerLayerInterface, gameInput });
        this.initFields();
        this.aiVistor = visitor;
        this.artificialIntelligenceInterface = artificialIntelligenceInterface;
        const directionalCompositeInterface: ?*DirectionalCompositeInterface = Inheritance.upcast(?*DirectionalCompositeInterface, Inheritance.cast(?*DirectionalCompositeInterface, Inheritance.call(this, "getOwnerLayerInterface", .{  })));
        this.directionalInterface = Inheritance.upcast(@TypeOf(this.directionalInterface), Inheritance.call(directionalCompositeInterface.?, "getDirectionalInterface", .{  }));
        const velocityInterfaceCompositeInterface: ?*VelocityInterfaceCompositeInterface = Inheritance.upcast(?*VelocityInterfaceCompositeInterface, Inheritance.cast(?*VelocityInterfaceCompositeInterface, Inheritance.call(this, "getOwnerLayerInterface", .{  })));
        this.velocityInterface = Inheritance.upcast(@TypeOf(this.velocityInterface), Inheritance.call(velocityInterfaceCompositeInterface.?, "getVelocityProperties", .{  }));
        _ = Inheritance.call(DestroyedEventHandler.getInstance().?, "addListenerInterface", .{ this });
        _ = Inheritance.call(this, "init", .{  });
        Inheritance.bindOverrides(this);
    }
    

    // throws Exception
    pub fn processAI(self: *Self, allBinaryLayerManager: ?*AllBinaryLayerManager) void {
        if (Inheritance.call(self, "isBeyondTarget", .{  })) {
            _ = Inheritance.call(self, "init", .{  });
            _ = Inheritance.call(self.velocityInterface.?, "zero", .{  });
        }
        if (!self.diveP) {
            _ = Inheritance.call(self, "target", .{ allBinaryLayerManager });
        } else {
            _ = Inheritance.call(self, "dive", .{  });
            _ = Inheritance.call(self, "attack", .{  });
        }
        _ = Inheritance.call(self.list.?, "clear", .{  });
    }
    

    pub fn init(self: *Self) void {
        self.diveP = false;
        self.directionOfTarget = Inheritance.upcast(@TypeOf(self.directionOfTarget), Inheritance.fieldPointer(DirectionFactory.getInstance().?, "NOT_BORDERED_WITH").*);
        _ = Inheritance.call(TrackingEventHandler.getInstance().?, "addListenerInterface", .{ self });
    }
    

    // throws Exception
    pub fn target(self: *Self, allBinaryLayerManager: ?*AllBinaryLayerManager) void {
        if (Inheritance.call(self.list.?, "size", .{  }) == 0) {
            return;
        }
        const lastTrackingEvent: ?*TrackingEvent = Inheritance.upcast(?*TrackingEvent, Inheritance.cast(?*TrackingEvent, Inheritance.call(self.list.?, "removeAt", .{ 0 })));
        self.lastTrackingLayerInterface = Inheritance.upcast(@TypeOf(self.lastTrackingLayerInterface), Inheritance.call(lastTrackingEvent.?, "getLayerInterface", .{  }));
        const layerInterface: ?*AllBinaryLayer = self.lastTrackingLayerInterface;
        const ownerLayerInterface: ?*AllBinaryLayer = Inheritance.upcast(?*AllBinaryLayer, Inheritance.call(self, "getOwnerLayerInterface", .{  }));
        const groupArray: []?*Group = Inheritance.call(layerInterface.?, "getGroupInterface", .{  });
        const ownerGroupArray: []?*Group = Inheritance.call(ownerLayerInterface.?, "getGroupInterface", .{  });
        if (Object.same(groupArray, ownerGroupArray)) {
            return;
        }
        const x: i32 = Inheritance.call(self.lastTrackingLayerInterface.?, "getXP", .{  });
        const y: i32 = Inheritance.call(self.lastTrackingLayerInterface.?, "getYP", .{  });
        const yDistance: i32 = Inheritance.arithmetic(.subtract, Inheritance.arithmetic(.subtract, Inheritance.call(ownerLayerInterface.?, "getYP", .{  }), y), Inheritance.call(ownerLayerInterface.?, "getHeight", .{  }));
        const xDistance: i32 = Inheritance.arithmetic(.subtract, Inheritance.arithmetic(.subtract, Inheritance.call(ownerLayerInterface.?, "getXP", .{  }), x), Inheritance.call(ownerLayerInterface.?, "getWidth", .{  }));
        const directionFactory: ?*DirectionFactory = Inheritance.upcast(?*DirectionFactory, DirectionFactory.getInstance());
        if (Inheritance.arithmetic(.greater, Inheritance.call(self.mathUtil.?, "abs", .{ yDistance }), Inheritance.call(self.mathUtil.?, "abs", .{ xDistance }))) {
            if (yDistance > self.MIN_DISTANCE) {
                self.directionOfTarget = Inheritance.upcast(@TypeOf(self.directionOfTarget), Inheritance.fieldPointer(directionFactory.?, "UP").*);
            } else if (yDistance < -self.MIN_DISTANCE) {
                self.directionOfTarget = Inheritance.upcast(@TypeOf(self.directionOfTarget), Inheritance.fieldPointer(directionFactory.?, "DOWN").*);
            }
        } else {
            if (xDistance > self.MIN_DISTANCE) {
                self.directionOfTarget = Inheritance.upcast(@TypeOf(self.directionOfTarget), Inheritance.fieldPointer(directionFactory.?, "LEFT").*);
            } else if (xDistance < -self.MIN_DISTANCE) {
                self.directionOfTarget = Inheritance.upcast(@TypeOf(self.directionOfTarget), Inheritance.fieldPointer(directionFactory.?, "RIGHT").*);
            }
        }
        if (!self.initialDropped and !Object.same(self.directionOfTarget, Inheritance.fieldPointer(directionFactory.?, "NOT_BORDERED_WITH").*)) {
            _ = Inheritance.call(self, "drop", .{  });
        }
        if (self.initialDropped) {
            if (Object.same(self.directionOfTarget, Inheritance.fieldPointer(directionFactory.?, "UP").*) or Object.same(self.directionOfTarget, Inheritance.fieldPointer(directionFactory.?, "DOWN").*)) {
                _ = Inheritance.call(self, "verticalTargeting", .{ x });
            } else if (Object.same(self.directionOfTarget, Inheritance.fieldPointer(directionFactory.?, "LEFT").*) or Object.same(self.directionOfTarget, Inheritance.fieldPointer(directionFactory.?, "RIGHT").*)) {
                _ = Inheritance.call(self, "horizontalTargeting", .{ y });
            } else {
                _ = Inheritance.call(self.artificialIntelligenceInterface.?, "processAI", .{ allBinaryLayerManager });
            }
        }
    }
    

    // throws Exception
    pub fn verticalTargeting(self: *Self, x: i32) void {
        const ownerLayerInterface: ?*AllBinaryLayer = Inheritance.upcast(?*AllBinaryLayer, Inheritance.call(self, "getOwnerLayerInterface", .{  }));
        if (Inheritance.arithmetic(.less, Inheritance.call(ownerLayerInterface.?, "getXP", .{  }), x)) {
            _ = Inheritance.call(self, "moveRight", .{  });
        }
        if (Inheritance.arithmetic(.greater, Inheritance.call(ownerLayerInterface.?, "getXP", .{  }), x)) {
            _ = Inheritance.call(self, "moveLeft", .{  });
        }
        if (Inheritance.arithmetic(.greater, Inheritance.call(ownerLayerInterface.?, "getXP", .{  }), x - 3) and Inheritance.arithmetic(.less, Inheritance.call(ownerLayerInterface.?, "getXP", .{  }), x + 3)) {
            _ = Inheritance.call(self, "setDive", .{  });
        }
    }
    

    // throws Exception
    pub fn horizontalTargeting(self: *Self, y: i32) void {
        const ownerLayerInterface: ?*AllBinaryLayer = Inheritance.upcast(?*AllBinaryLayer, Inheritance.call(self, "getOwnerLayerInterface", .{  }));
        if (Inheritance.arithmetic(.less, Inheritance.call(ownerLayerInterface.?, "getYP", .{  }), y)) {
            _ = Inheritance.call(self, "moveDown", .{  });
        }
        if (Inheritance.arithmetic(.greater, Inheritance.call(ownerLayerInterface.?, "getYP", .{  }), y)) {
            _ = Inheritance.call(self, "moveUp", .{  });
        }
        if (Inheritance.arithmetic(.greater, Inheritance.call(ownerLayerInterface.?, "getYP", .{  }), y - 3) and Inheritance.arithmetic(.less, Inheritance.call(ownerLayerInterface.?, "getYP", .{  }), y + 3)) {
            _ = Inheritance.call(self, "setDive", .{  });
        }
    }
    

    pub fn setDive(self: *Self) void {
        self.diveP = true;
        _ = Inheritance.call(self.velocityInterface.?, "zero", .{  });
        _ = Inheritance.call(TrackingEventHandler.getInstance().?, "removeListener", .{ self });
    }
    

    // throws Exception
    pub fn moveRight(self: *Self) void {
        _ = Inheritance.call(self, "setLastDirection", .{ Inheritance.fieldPointer(self.directionFactory.?, "RIGHT").* });
        _ = Inheritance.call(self.directionalInterface.?, "setFrameByDirection", .{ self.lastDirection });
        _ = Inheritance.call(self.aiVistor.?, "visit", .{ self });
    }
    

    // throws Exception
    pub fn moveLeft(self: *Self) void {
        _ = Inheritance.call(self, "setLastDirection", .{ Inheritance.fieldPointer(self.directionFactory.?, "LEFT").* });
        _ = Inheritance.call(self.directionalInterface.?, "setFrameByDirection", .{ self.lastDirection });
        _ = Inheritance.call(self.aiVistor.?, "visit", .{ self });
    }
    

    // throws Exception
    pub fn moveDown(self: *Self) void {
        _ = Inheritance.call(self, "setLastDirection", .{ Inheritance.fieldPointer(self.directionFactory.?, "DOWN").* });
        _ = Inheritance.call(self.directionalInterface.?, "setFrameByDirection", .{ self.lastDirection });
        _ = Inheritance.call(self.aiVistor.?, "visit", .{ self });
    }
    

    // throws Exception
    pub fn moveUp(self: *Self) void {
        _ = Inheritance.call(self, "setLastDirection", .{ Inheritance.fieldPointer(self.directionFactory.?, "UP").* });
        _ = Inheritance.call(self.directionalInterface.?, "setFrameByDirection", .{ self.lastDirection });
        _ = Inheritance.call(self.aiVistor.?, "visit", .{ self });
    }
    

    // throws Exception
    pub fn dive(self: *Self) void {
        _ = Inheritance.call(self.directionalInterface.?, "setFrameByDirection", .{ self.directionOfTarget });
        _ = Inheritance.call(self.aiVistor.?, "visit", .{ self });
    }
    

    // throws Exception
    pub fn attack(self: *Self) void {
        _ = Inheritance.callSuper(&self.base, "processKeyAI", .{ (jclinit_N70918: { Inheritance.clinit(Canvas); break :jclinit_N70918 Inheritance.Declaring(Canvas, "KEY_NUM1").KEY_NUM1; }) });
    }
    

    // throws Exception
    pub fn drop(self: *Self) void {
        if (Inheritance.call(self.timeDelayHelper.?, "isTime", .{ Inheritance.fieldPointer(self.gameTickTimeDelayHelper.?, "startTime").* })) {
            self.initialDropped = true;
            _ = Inheritance.call(self.aiVistor.?, "visit", .{ self });
        }
    }
    

    pub fn isBeyondTarget(self: *Self) bool {
        if (Object.same(self.directionOfTarget, Inheritance.fieldPointer(self.directionFactory.?, "DOWN").*)) {
            if (Inheritance.arithmetic(.greater, Inheritance.call(Inheritance.call(self, "getOwnerLayerInterface", .{  }).?, "getYP", .{  }), Inheritance.call(self.lastTrackingLayerInterface.?, "getYP", .{  }) + self.MIN_DISTANCE)) {
                return true;
            } else {
                return false;
            }
        } else if (Object.same(self.directionOfTarget, Inheritance.fieldPointer(self.directionFactory.?, "UP").*)) {
            if (Inheritance.arithmetic(.less, Inheritance.call(Inheritance.call(self, "getOwnerLayerInterface", .{  }).?, "getYP", .{  }), Inheritance.call(self.lastTrackingLayerInterface.?, "getYP", .{  }) + self.MIN_DISTANCE)) {
                return true;
            } else {
                return false;
            }
        } else if (Object.same(self.directionOfTarget, Inheritance.fieldPointer(self.directionFactory.?, "RIGHT").*)) {
            if (Inheritance.arithmetic(.greater, Inheritance.call(Inheritance.call(self, "getOwnerLayerInterface", .{  }).?, "getXP", .{  }), Inheritance.call(self.lastTrackingLayerInterface.?, "getXP", .{  }) + self.MIN_DISTANCE)) {
                return true;
            } else {
                return false;
            }
        } else if (Object.same(self.directionOfTarget, Inheritance.fieldPointer(self.directionFactory.?, "LEFT").*)) {
            if (Inheritance.arithmetic(.less, Inheritance.call(Inheritance.call(self, "getOwnerLayerInterface", .{  }).?, "getXP", .{  }), Inheritance.call(self.lastTrackingLayerInterface.?, "getXP", .{  }) + self.MIN_DISTANCE)) {
                return true;
            } else {
                return false;
            }
        } else {
            return false;
        }
    }
    

    pub fn onEvent(self: *Self, eventObject: ?*AllBinaryEventObject) void {
        _ = eventObject;
        _ = Inheritance.callStatic(ForcedLogUtil, "log", .{ Inheritance.fieldPointer(EventStrings.getInstance().?, "PERFORMANCE_MESSAGE").*, self });
    }
    

    pub fn onMovement(self: *Self, trackingEvent: ?*TrackingEvent) void {
        _ = Inheritance.call(self.list.?, "add", .{ trackingEvent });
    }
    

    pub fn onDestroyed(self: *Self, destroyedEvent: ?*DestroyedEvent) void {
        if (Object.same(Inheritance.call(self, "getOwnerLayerInterface", .{  }), Inheritance.call(destroyedEvent.?, "getLayerInterface", .{  }))) {
            _ = Inheritance.call(TrackingEventHandler.getInstance().?, "removeListener", .{ self });
            _ = Inheritance.call(DestroyedEventHandler.getInstance().?, "removeListener", .{ self });
        }
    }
    

    pub fn setLastDirection(self: *Self, lastDirection: ?*Direction) void {
        self.lastDirection = lastDirection;
        const value: i32 = Inheritance.call(Inheritance.call(self, "getLastDirection", .{  }).?, "getValue", .{  });
        if (value < 4) {
            _ = Inheritance.callSuper(&self.base, "setLastKey", .{ self.directionToKeyMap[@intCast(value)] });
        }
    }
    

    pub fn setLastKey(self: *Self, lastKey: i32) void {
        _ = Inheritance.callSuper(&self.base, "setLastKey", .{ lastKey });
        if (Object.same(Inheritance.call(self, "getLastKey", .{  }), (jclinit_N72310: { Inheritance.clinit(Canvas); break :jclinit_N72310 Inheritance.Declaring(Canvas, "LEFT").LEFT; }))) {
            self.lastDirection = Inheritance.upcast(@TypeOf(self.lastDirection), Inheritance.fieldPointer(DirectionFactory.getInstance().?, "LEFT").*);
        } else if (Object.same(Inheritance.call(self, "getLastKey", .{  }), (jclinit_N72345: { Inheritance.clinit(Canvas); break :jclinit_N72345 Inheritance.Declaring(Canvas, "DOWN").DOWN; }))) {
            self.lastDirection = Inheritance.upcast(@TypeOf(self.lastDirection), Inheritance.fieldPointer(DirectionFactory.getInstance().?, "DOWN").*);
        } else if (Object.same(Inheritance.call(self, "getLastKey", .{  }), (jclinit_N72380: { Inheritance.clinit(Canvas); break :jclinit_N72380 Inheritance.Declaring(Canvas, "UP").UP; }))) {
            self.lastDirection = Inheritance.upcast(@TypeOf(self.lastDirection), Inheritance.fieldPointer(DirectionFactory.getInstance().?, "UP").*);
        } else if (Object.same(Inheritance.call(self, "getLastKey", .{  }), (jclinit_N72415: { Inheritance.clinit(Canvas); break :jclinit_N72415 Inheritance.Declaring(Canvas, "RIGHT").RIGHT; }))) {
            self.lastDirection = Inheritance.upcast(@TypeOf(self.lastDirection), Inheritance.fieldPointer(DirectionFactory.getInstance().?, "RIGHT").*);
        }
    }
    

    pub fn getLastDirection(self: *Self) ?*Direction {
        return Inheritance.upcast(?*Direction, self.lastDirection);
    }
    

    pub fn toString(self: *Self) ?*String {
        const stringBuffer: ?*StringMaker = StringMaker.create();
        _ = Inheritance.call(stringBuffer.?, "append", .{ String.valueOf(&self.base) });
        _ = Inheritance.call(stringBuffer.?, "append", .{ String.literal(" LastDirection: ") });
        _ = Inheritance.call(stringBuffer.?, "append", .{ Inheritance.call(StringUtil.getInstance().?, "toString", .{ Inheritance.call(self, "getLastDirection", .{  }) }) });
        return Inheritance.upcast(?*String, Object.toString(Object.of(stringBuffer)));
    }
};

