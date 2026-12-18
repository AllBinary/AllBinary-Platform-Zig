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
const AllBinaryGameLayerManager = @import("org/allbinary/game/layer/AllBinaryGameLayerManager.zig").AllBinaryGameLayerManager;
const MyRandomFactory = @import("org/allbinary/game/rand/MyRandomFactory.zig").MyRandomFactory;
const DisplayInfoSingleton = @import("org/allbinary/graphics/displayable/DisplayInfoSingleton.zig").DisplayInfoSingleton;
const AllBinaryLayer = @import("org/allbinary/layer/AllBinaryLayer.zig").AllBinaryLayer;
const AllBinaryLayerManager = @import("org/allbinary/layer/AllBinaryLayerManager.zig").AllBinaryLayerManager;
const SmallIntegerSingletonFactory = @import("org/allbinary/logic/math/SmallIntegerSingletonFactory.zig").SmallIntegerSingletonFactory;
const PlayerQueue = @import("org/allbinary/media/audio/PlayerQueue.zig").PlayerQueue;
const SecondaryPlayerQueueFactory = @import("org/allbinary/media/audio/SecondaryPlayerQueueFactory.zig").SecondaryPlayerQueueFactory;
const Sound = @import("org/allbinary/media/audio/Sound.zig").Sound;
const TimeDelayHelper = @import("org/allbinary/time/TimeDelayHelper.zig").TimeDelayHelper;
const ABHashtable = @import("org/allbinary/util/ABHashtable.zig").ABHashtable;
const Integer = @import("java/lang/Integer.zig").Integer;
const Exception = @import("java/lang/Exception.zig").Exception;

pub const HorizontalScreenPatrolAI = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.game.ag.ai.scroller.HorizontalScreenPatrolAI";
    base: BasicAI = undefined,
    keyDirection: i32 = 0,
    displayInfoSingleton: ?*DisplayInfoSingleton = null,
    firingX: i32 = 0,
    firedIndex: i32 = 0,
    MAX_FIRE: i32 = 0,
    timeDelayHelper: ?*TimeDelayHelper = null,
    secondaryPlayerQueue: ?*PlayerQueue = null,
    sound: ?*Sound = null,
    pub var SOUND: ?*Integer = null;

    // Static fields with runtime initializers: call staticInit once at startup
    pub fn staticInit() void {
        SOUND = Inheritance.upcast(?*Integer, Inheritance.call(SmallIntegerSingletonFactory.getInstance().?, "getAt", .{ 433 }));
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
        this.keyDirection = (jclinit_N66018: { Inheritance.clinit(Canvas); break :jclinit_N66018 Inheritance.Declaring(Canvas, "LEFT").LEFT; });
        this.displayInfoSingleton = Inheritance.upcast(?*DisplayInfoSingleton, DisplayInfoSingleton.getInstance());
        this.firingX = Inheritance.call(this.displayInfoSingleton.?, "getLastHalfWidth", .{  });
        this.firedIndex = 0;
        this.MAX_FIRE = 28;
        this.timeDelayHelper = Inheritance.callStatic(TimeDelayHelper, "create1", .{ 240 });
        this.secondaryPlayerQueue = Inheritance.upcast(?*PlayerQueue, SecondaryPlayerQueueFactory.getInstance());
        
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
        this.sound = Inheritance.upcast(@TypeOf(this.sound), Inheritance.cast(?*Sound, Inheritance.call(hashtable.?, "get", .{ HorizontalScreenPatrolAI.SOUND })));
        if (Object.isNull(this.sound)) {
            std.debug.panic("java.lang.Exception: {s}", .{String.text(String.literal("No Sound Provided!!"))});
        }
        Inheritance.bindOverrides(this);
    }
    

    // throws Exception
    pub fn processAI(self: *Self, allBinaryLayerManager: ?*AllBinaryLayerManager) void {
        _ = Inheritance.callSuper(&self.base, "processKeyAI", .{ self.keyDirection });
        if (Inheritance.call(self.timeDelayHelper.?, "isTimeTNT", .{  })) {
            const layerInterface: ?*AllBinaryLayer = Inheritance.upcast(?*AllBinaryLayer, Inheritance.call(self, "getOwnerLayerInterface", .{  }));
            const currentOwnerLayerX: i32 = Inheritance.call(layerInterface.?, "getXP", .{  });
            if (Inheritance.arithmetic(.less, currentOwnerLayerX, -Inheritance.call(layerInterface.?, "getWidth", .{  }))) {
                const y: i32 = Inheritance.call(MyRandomFactory.getInstance().?, "getAbsoluteNextIntAllowZero", .{ 50 });
                _ = Inheritance.call(layerInterface.?, "setPosition", .{ Inheritance.plus(Inheritance.call(self.displayInfoSingleton.?, "getLastWidth", .{  }), Inheritance.call(layerInterface.?, "getWidth", .{  })) + 50, y, Inheritance.call(layerInterface.?, "getZP", .{  }) });
                self.firedIndex = 0;
                self.firingX = Inheritance.plus(Inheritance.call(self.displayInfoSingleton.?, "getLastHalfWidth", .{  }), Inheritance.call(MyRandomFactory.getInstance().?, "getNextInt", .{ Inheritance.call(self.displayInfoSingleton.?, "getLastHalfWidth", .{  }) }));
                _ = Inheritance.call(self.secondaryPlayerQueue.?, "add", .{ self.sound });
            }
            if (currentOwnerLayerX < self.firingX and Inheritance.arithmetic(.greater, currentOwnerLayerX, -Inheritance.call(layerInterface.?, "getWidth", .{  }))) {
                _ = Inheritance.callSuper(&self.base, "processKeyAI", .{ (jclinit_N67274: { Inheritance.clinit(Canvas); break :jclinit_N67274 Inheritance.Declaring(Canvas, "KEY_NUM1").KEY_NUM1; }) });
                const gameLayerManager: ?*AllBinaryGameLayerManager = Inheritance.upcast(?*AllBinaryGameLayerManager, Inheritance.cast(?*AllBinaryGameLayerManager, allBinaryLayerManager));
                var FIRE: i32 = (Inheritance.call(Inheritance.call(gameLayerManager.?, "getGameInfo", .{  }).?, "getCurrentLevel", .{  }) + 12) >> @intCast(2);
                if (FIRE > self.MAX_FIRE) {
                    FIRE = self.MAX_FIRE;
                }
                if (self.firedIndex > FIRE) {
                    self.firedIndex = 0;
                    self.firingX = @as(i32, std.math.minInt(i32));
                }
                self.firedIndex += 1;
            }
        }
    }
    

    pub fn nextDirection(self: *Self) void {
        _ = &self;
    }
};

