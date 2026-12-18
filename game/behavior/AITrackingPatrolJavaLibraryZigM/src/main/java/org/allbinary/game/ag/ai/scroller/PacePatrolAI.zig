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
// package org.allbinary.game.ag.ai.scroller

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const Canvas = @import("javax/microedition/lcdui/Canvas.zig").Canvas;
const Direction = @import("org/allbinary/direction/Direction.zig").Direction;
const DirectionCompositeInterface = @import("org/allbinary/direction/DirectionCompositeInterface.zig").DirectionCompositeInterface;
const DirectionFactory = @import("org/allbinary/direction/DirectionFactory.zig").DirectionFactory;
const GameInput = @import("org/allbinary/game/input/GameInput.zig").GameInput;
const TrackingEvent = @import("org/allbinary/game/tracking/TrackingEvent.zig").TrackingEvent;
const TrackingEventHandler = @import("org/allbinary/game/tracking/TrackingEventHandler.zig").TrackingEventHandler;
const TrackingEventListenerInterface = @import("org/allbinary/game/tracking/TrackingEventListenerInterface.zig").TrackingEventListenerInterface;
const AllBinaryLayer = @import("org/allbinary/layer/AllBinaryLayer.zig").AllBinaryLayer;
const AllBinaryLayerManager = @import("org/allbinary/layer/AllBinaryLayerManager.zig").AllBinaryLayerManager;
const LayerInterface = @import("org/allbinary/layer/LayerInterface.zig").LayerInterface;
const ForcedLogUtil = @import("org/allbinary/logic/communication/log/ForcedLogUtil.zig").ForcedLogUtil;
const AllBinaryEventObject = @import("org/allbinary/logic/util/event/AllBinaryEventObject.zig").AllBinaryEventObject;
const EventStrings = @import("org/allbinary/logic/util/event/EventStrings.zig").EventStrings;
const ABHashtable = @import("org/allbinary/util/ABHashtable.zig").ABHashtable;
const BasicArrayList = @import("org/allbinary/util/BasicArrayList.zig").BasicArrayList;
const BasicArrayListD = @import("org/allbinary/util/BasicArrayListD.zig").BasicArrayListD;
const BasePatrolAI = @import("org/allbinary/game/ag/ai/scroller/BasePatrolAI.zig").BasePatrolAI;
const Exception = @import("java/lang/Exception.zig").Exception;

pub const PacePatrolAI = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.game.ag.ai.scroller.PacePatrolAI";
    pub const java_interfaces = .{ TrackingEventListenerInterface };
    base: BasePatrolAI = undefined,
    trackingList: ?*BasicArrayList = null,
    firingDistance: i32 = 0,
    isFollowLimitedByTerrain: bool = false,
    // Implements TrackingEventListenerInterface

    fn initFields(this: *Self) void {
        
        this.firingDistance = 0;
        this.isFollowLimitedByTerrain = false;
    }
    

    pub fn create3(hashtable: ?*ABHashtable, ownerLayerInterface: ?*AllBinaryLayer, gameInput: ?*GameInput) *Self {
        const this = allocator.create(Self) catch unreachable;
        this.* = .{};
        Inheritance.setDynamic(this);
        this.jinit3(hashtable, ownerLayerInterface, gameInput);
        return this;
    }

    pub fn jinit3(this: *Self, hashtable: ?*ABHashtable, ownerLayerInterface: ?*AllBinaryLayer, gameInput: ?*GameInput) void {
        _ = &this;
        Inheritance.construct(&this.base, "create3", .{ hashtable, ownerLayerInterface, gameInput });
        this.initFields();
        _ = Inheritance.call(TrackingEventHandler.getInstance().?, "addListenerInterface", .{ this });
        this.trackingList = Inheritance.upcast(@TypeOf(this.trackingList), BasicArrayListD.create());
        Inheritance.bindOverrides(this);
    }
    

    // throws Exception
    pub fn processAI(self: *Self, allBinaryLayerManager: ?*AllBinaryLayerManager) void {
        _ = allBinaryLayerManager;
        _ = Inheritance.call(self, "update", .{  });
        const direction: ?*Direction = Inheritance.upcast(?*Direction, Inheritance.call(self, "setFiringDirectionForTargetIfInRange", .{  }));
        const directionFactory: ?*DirectionFactory = Inheritance.upcast(?*DirectionFactory, DirectionFactory.getInstance());
        if (Object.same(direction, Inheritance.fieldPointer(directionFactory.?, "LEFT").*)) {
            if (!Object.same(Inheritance.fieldPointer(self, "lastKeyDirection").*, Inheritance.fieldPointer(self, "keyDirection").*) or !self.isFollowLimitedByTerrain) {
                _ = Inheritance.callSuper(&self.base, "processKeyAI", .{ (jclinit_N66918: { Inheritance.clinit(Canvas); break :jclinit_N66918 Inheritance.Declaring(Canvas, "LEFT").LEFT; }) });
            }
            Inheritance.fieldPointer(self, "keyDirection").* = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(self, "keyDirection").*), (jclinit_N66959: { Inheritance.clinit(Canvas); break :jclinit_N66959 Inheritance.Declaring(Canvas, "LEFT").LEFT; }));
            Inheritance.fieldPointer(self, "lastKeyDirection").* = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(self, "lastKeyDirection").*), Inheritance.fieldPointer(self, "keyDirection").*);
            Inheritance.fieldPointer(self, "xTotalDistance").* = 0;
            _ = Inheritance.callSuper(&self.base, "processKeyAI", .{ (jclinit_N67041: { Inheritance.clinit(Canvas); break :jclinit_N67041 Inheritance.Declaring(Canvas, "KEY_NUM1").KEY_NUM1; }) });
        } else if (Object.same(direction, Inheritance.fieldPointer(directionFactory.?, "RIGHT").*)) {
            if (!Object.same(Inheritance.fieldPointer(self, "lastKeyDirection").*, Inheritance.fieldPointer(self, "keyDirection").*) or !self.isFollowLimitedByTerrain) {
                _ = Inheritance.callSuper(&self.base, "processKeyAI", .{ (jclinit_N66700: { Inheritance.clinit(Canvas); break :jclinit_N66700 Inheritance.Declaring(Canvas, "RIGHT").RIGHT; }) });
            }
            Inheritance.fieldPointer(self, "keyDirection").* = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(self, "keyDirection").*), (jclinit_N66741: { Inheritance.clinit(Canvas); break :jclinit_N66741 Inheritance.Declaring(Canvas, "RIGHT").RIGHT; }));
            Inheritance.fieldPointer(self, "lastKeyDirection").* = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(self, "lastKeyDirection").*), Inheritance.fieldPointer(self, "keyDirection").*);
            Inheritance.fieldPointer(self, "xTotalDistance").* = 0;
            _ = Inheritance.callSuper(&self.base, "processKeyAI", .{ (jclinit_N66823: { Inheritance.clinit(Canvas); break :jclinit_N66823 Inheritance.Declaring(Canvas, "KEY_NUM1").KEY_NUM1; }) });
        } else {
            _ = Inheritance.callSuper(&self.base, "processKeyAI", .{ Inheritance.fieldPointer(self, "keyDirection").* });
        }
    }
    

    pub fn setFiringDirectionForTargetIfInRange(self: *Self) ?*Direction {
        const directionFactory: ?*DirectionFactory = Inheritance.upcast(?*DirectionFactory, DirectionFactory.getInstance());
        const ownerLayerInterface: ?*AllBinaryLayer = Inheritance.upcast(?*AllBinaryLayer, Inheritance.call(self, "getOwnerLayerInterface", .{  }));
        var direction: ?*Direction = Inheritance.upcast(?*Direction, Inheritance.fieldPointer(directionFactory.?, "NOT_BORDERED_WITH").*);
        var lastTrackingEvent: ?*TrackingEvent = null;
        var lastTrackingLayerInterface: ?*LayerInterface = null;
        var directionCompositeInterface: ?*DirectionCompositeInterface = null;
        const size: i32 = Inheritance.call(self.trackingList.?, "size", .{  });
        {
            var index: i32 = 0;
            while (index < size) : (index += 1) {
            lastTrackingEvent = Inheritance.upcast(@TypeOf(lastTrackingEvent), Inheritance.cast(?*TrackingEvent, Inheritance.call(self.trackingList.?, "get", .{ 0 })));
            lastTrackingLayerInterface = Inheritance.upcast(@TypeOf(lastTrackingLayerInterface), Inheritance.call(lastTrackingEvent.?, "getLayerInterface", .{  }));
            const x: i32 = Inheritance.call(lastTrackingLayerInterface.?, "getXP", .{  });
            const y: i32 = Inheritance.call(lastTrackingLayerInterface.?, "getYP", .{  });
            const yDistance: i32 = Inheritance.arithmetic(.subtract, Inheritance.arithmetic(.subtract, Inheritance.call(ownerLayerInterface.?, "getYP", .{  }), y), Inheritance.call(ownerLayerInterface.?, "getHeight", .{  }));
            const xDistance: i32 = Inheritance.arithmetic(.subtract, Inheritance.arithmetic(.subtract, Inheritance.call(ownerLayerInterface.?, "getXP", .{  }), x), Inheritance.call(ownerLayerInterface.?, "getWidth", .{  }));
            const absXDistance: i32 = Inheritance.abs(xDistance);
            const absYDistance: i32 = Inheritance.abs(yDistance);
            if (absYDistance <= 100) {
                if (absXDistance < @divTrunc(Inheritance.call(self, "getFiringDistance", .{  }), 2)) {
                    directionCompositeInterface = Inheritance.upcast(@TypeOf(directionCompositeInterface), Inheritance.cast(?*DirectionCompositeInterface, Inheritance.call(self, "getOwnerLayerInterface", .{  })));
                    if (xDistance < 0 and Object.same(Inheritance.call(directionCompositeInterface.?, "getDirection", .{  }), Inheritance.fieldPointer(directionFactory.?, "RIGHT").*)) {
                        direction = Inheritance.upcast(@TypeOf(direction), Inheritance.fieldPointer(directionFactory.?, "RIGHT").*);
                    } else if (xDistance > 0 and Object.same(Inheritance.call(directionCompositeInterface.?, "getDirection", .{  }), Inheritance.fieldPointer(directionFactory.?, "LEFT").*)) {
                        direction = Inheritance.upcast(@TypeOf(direction), Inheritance.fieldPointer(directionFactory.?, "LEFT").*);
                    }
                }
            }
            }
        }
        return Inheritance.upcast(?*Direction, direction);
    }
    

    pub fn disable(self: *Self) void {
        _ = &self;
    }
    

    pub fn onEvent(self: *Self, eventObject: ?*AllBinaryEventObject) void {
        _ = eventObject;
        _ = Inheritance.callStatic(ForcedLogUtil, "log", .{ Inheritance.fieldPointer(EventStrings.getInstance().?, "PERFORMANCE_MESSAGE").*, self });
    }
    

    pub fn onMovement(self: *Self, trackingEvent: ?*TrackingEvent) void {
        _ = Inheritance.call(self.trackingList.?, "clear", .{  });
        _ = Inheritance.call(self.trackingList.?, "add", .{ trackingEvent });
    }
    

    pub fn getFiringDistance(self: *Self) i32 {
        return self.firingDistance;
    }
    

    pub fn setFiringDistance(self: *Self, firingDistance: i32) void {
        self.firingDistance = firingDistance;
    }
};

