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
const AllBinaryLayer = @import("org/allbinary/layer/AllBinaryLayer.zig").AllBinaryLayer;
const AllBinaryLayerManager = @import("org/allbinary/layer/AllBinaryLayerManager.zig").AllBinaryLayerManager;
const SmallIntegerSingletonFactory = @import("org/allbinary/logic/math/SmallIntegerSingletonFactory.zig").SmallIntegerSingletonFactory;
const GameTickTimeDelayHelperFactory = @import("org/allbinary/time/GameTickTimeDelayHelperFactory.zig").GameTickTimeDelayHelperFactory;
const TimeDelayHelper = @import("org/allbinary/time/TimeDelayHelper.zig").TimeDelayHelper;
const TimeFiredInterface = @import("org/allbinary/game/ag/ai/scroller/TimeFiredInterface.zig").TimeFiredInterface;
const Integer = @import("java/lang/Integer.zig").Integer;
const Exception = @import("java/lang/Exception.zig").Exception;

pub const TimedFireAI = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.game.ag.ai.scroller.TimedFireAI";
    base: BasicAI = undefined,
    maxFireDelayTimeHelper: ?*TimeDelayHelper = null,
    delay: i32 = 0,
    pub var TIME: ?*Integer = null;

    // Static fields with runtime initializers: call staticInit once at startup
    pub fn staticInit() void {
        TIME = Inheritance.upcast(?*Integer, Inheritance.call(SmallIntegerSingletonFactory.getInstance().?, "getAt", .{ 1 }));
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
        this.maxFireDelayTimeHelper = Inheritance.callStatic(TimeDelayHelper, "create1", .{ 0 });
        
    }
    

    pub fn create3(delay: i32, ownerLayerInterface: ?*AllBinaryLayer, gameInput: ?*GameInput) *Self {
        Self.jclinit();
        const this = allocator.create(Self) catch unreachable;
        this.* = .{};
        Inheritance.setDynamic(this);
        this.jinit3(delay, ownerLayerInterface, gameInput);
        return this;
    }

    pub fn jinit3(this: *Self, delay: i32, ownerLayerInterface: ?*AllBinaryLayer, gameInput: ?*GameInput) void {
        _ = &this;
        Inheritance.construct(&this.base, "create2", .{ ownerLayerInterface, gameInput });
        this.initFields();
        this.delay = delay;
        Inheritance.bindOverrides(this);
    }
    

    // throws Exception
    pub fn processAI(self: *Self, allBinaryLayerManager: ?*AllBinaryLayerManager) void {
        _ = allBinaryLayerManager;
        const timeFiredInterface: ?*TimeFiredInterface = Inheritance.upcast(?*TimeFiredInterface, Inheritance.cast(?*TimeFiredInterface, Inheritance.call(self, "getOwnerLayerInterface", .{  })));
        if (Inheritance.call(self.maxFireDelayTimeHelper.?, "isTime", .{ Inheritance.fieldPointer(GameTickTimeDelayHelperFactory.getInstance().?, "startTime").* }) and Inheritance.arithmetic(.less, Inheritance.plus(Inheritance.call(timeFiredInterface.?, "getLastFireTime", .{  }), Inheritance.fieldPointer(self.maxFireDelayTimeHelper.?, "delay").*), Inheritance.call(self.maxFireDelayTimeHelper.?, "getStartTime", .{  }))) {
            _ = Inheritance.callSuper(&self.base, "processKeyAI", .{ (jclinit_N66306: { Inheritance.clinit(Canvas); break :jclinit_N66306 Inheritance.Declaring(Canvas, "KEY_NUM1").KEY_NUM1; }) });
            Inheritance.fieldPointer(self.maxFireDelayTimeHelper.?, "delay").* = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(self.maxFireDelayTimeHelper.?, "delay").*), self.delay);
        }
    }
};

