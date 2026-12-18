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
const BasicAI = @import("org/allbinary/game/ai/BasicAI.zig").BasicAI;
const GameInput = @import("org/allbinary/game/input/GameInput.zig").GameInput;
const BasicVelocityProperties = @import("org/allbinary/game/physics/velocity/BasicVelocityProperties.zig").BasicVelocityProperties;
const VelocityInterfaceCompositeInterface = @import("org/allbinary/game/physics/velocity/VelocityInterfaceCompositeInterface.zig").VelocityInterfaceCompositeInterface;
const AllBinaryLayer = @import("org/allbinary/layer/AllBinaryLayer.zig").AllBinaryLayer;
const MathUtil = @import("org/allbinary/logic/math/MathUtil.zig").MathUtil;
const SmallIntegerSingletonFactory = @import("org/allbinary/logic/math/SmallIntegerSingletonFactory.zig").SmallIntegerSingletonFactory;
const ABHashtable = @import("org/allbinary/util/ABHashtable.zig").ABHashtable;
const Integer = @import("java/lang/Integer.zig").Integer;
const Exception = @import("java/lang/Exception.zig").Exception;

pub const BasePatrolAI = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.game.ag.ai.scroller.BasePatrolAI";
    base: BasicAI = undefined,
    maxDistance: ?*Integer = null,
    currentDistance: i32 = 0,
    xTotalDistance: i32 = 0,
    lastKeyDirection: i32 = 0,
    keyDirection: i32 = 0,
    pub var MAX_DISTANCE: ?*Integer = null;
    pub var DIRECTION_ARRAY: ?*Integer = null;
    pub var FIRING_DISTANCE: ?*Integer = null;
    pub var SPEED: ?*Integer = null;

    // Static fields with runtime initializers: call staticInit once at startup
    pub fn staticInit() void {
        MAX_DISTANCE = Inheritance.upcast(?*Integer, Inheritance.call(SmallIntegerSingletonFactory.getInstance().?, "getAt", .{ 2 }));
        DIRECTION_ARRAY = Inheritance.upcast(?*Integer, Inheritance.call(SmallIntegerSingletonFactory.getInstance().?, "getAt", .{ 3 }));
        FIRING_DISTANCE = Inheritance.upcast(?*Integer, Inheritance.call(SmallIntegerSingletonFactory.getInstance().?, "getAt", .{ 4 }));
        SPEED = Inheritance.upcast(?*Integer, Inheritance.call(SmallIntegerSingletonFactory.getInstance().?, "getAt", .{ 5 }));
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
        Inheritance.clinit(BasicAI);
        staticInit();
    }

    fn initFields(this: *Self) void {
        
        
        this.xTotalDistance = 0;
        this.lastKeyDirection = (jclinit_N66246: { Inheritance.clinit(Canvas); break :jclinit_N66246 Inheritance.Declaring(Canvas, "RIGHT").RIGHT; });
        this.keyDirection = (jclinit_N66288: { Inheritance.clinit(Canvas); break :jclinit_N66288 Inheritance.Declaring(Canvas, "RIGHT").RIGHT; });
    }
    

    pub fn create3(hashtable: ?*ABHashtable, ownerLayerInterface: ?*AllBinaryLayer, gameInput: ?*GameInput) *Self {
        Self.jclinit();
        const this = allocator.create(Self) catch unreachable;
        this.* = .{};
        Inheritance.setDynamic(this);
        this.jinit3(hashtable, ownerLayerInterface, gameInput);
        return this;
    }

    pub fn jinit3(this: *Self, hashtable: ?*ABHashtable, ownerLayerInterface: ?*AllBinaryLayer, gameInput: ?*GameInput) void {
        _ = &this;
        Inheritance.construct(&this.base, "create2", .{ ownerLayerInterface, gameInput });
        this.initFields();
        this.maxDistance = Inheritance.upcast(@TypeOf(this.maxDistance), Inheritance.cast(?*Integer, Inheritance.call(hashtable.?, "get", .{ BasePatrolAI.MAX_DISTANCE })));
        this.currentDistance = Inheritance.call(this.maxDistance.?, "intValue", .{  });
        Inheritance.bindOverrides(this);
    }
    

    pub fn update(self: *Self) void {
        _ = Inheritance.call(self, "updateTotalDistance", .{  });
        _ = Inheritance.call(self, "changeDirectionIfReachedPacingAreaMax", .{  });
    }
    

    pub fn updateTotalDistance(self: *Self) void {
        const velocityInterfaceCompositeInterface: ?*VelocityInterfaceCompositeInterface = Inheritance.upcast(?*VelocityInterfaceCompositeInterface, Inheritance.cast(?*VelocityInterfaceCompositeInterface, Inheritance.call(self, "getOwnerLayerInterface", .{  })));
        const velocityProperties: ?*BasicVelocityProperties = Inheritance.upcast(?*BasicVelocityProperties, Inheritance.call(velocityInterfaceCompositeInterface.?, "getVelocityProperties", .{  }));
        self.xTotalDistance += Inheritance.call(Inheritance.call(velocityProperties.?, "getVelocityXBasicDecimalP", .{  }).?, "getScaled", .{  });
    }
    

    pub fn changeDirectionIfReachedPacingAreaMax(self: *Self) void {
        const mathUtil: ?*MathUtil = Inheritance.upcast(?*MathUtil, MathUtil.getInstance());
        const totalDistance: i32 = Inheritance.call(mathUtil.?, "abs", .{ self.xTotalDistance });
        if (totalDistance > self.currentDistance) {
            _ = Inheritance.call(self, "nextDirection", .{  });
        }
    }
    

    pub fn nextDirection(self: *Self) void {
        if (self.lastKeyDirection == (jclinit_N67018: { Inheritance.clinit(Canvas); break :jclinit_N67018 Inheritance.Declaring(Canvas, "LEFT").LEFT; })) {
            self.keyDirection = (jclinit_N67192: { Inheritance.clinit(Canvas); break :jclinit_N67192 Inheritance.Declaring(Canvas, "RIGHT").RIGHT; });
            self.lastKeyDirection = self.keyDirection;
            self.xTotalDistance = 0;
        } else if (self.lastKeyDirection == (jclinit_N67053: { Inheritance.clinit(Canvas); break :jclinit_N67053 Inheritance.Declaring(Canvas, "RIGHT").RIGHT; })) {
            self.keyDirection = (jclinit_N67093: { Inheritance.clinit(Canvas); break :jclinit_N67093 Inheritance.Declaring(Canvas, "LEFT").LEFT; });
            self.lastKeyDirection = self.keyDirection;
            self.xTotalDistance = 0;
        }
    }
    

    pub fn disable(self: *Self) void {
        _ = &self;
    }
};

