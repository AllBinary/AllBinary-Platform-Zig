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
// package org.allbinary.game.input.motion.action

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const LogUtil = @import("org/allbinary/logic/communication/log/LogUtil.zig").LogUtil;
const StringMaker = @import("org/allbinary/logic/string/StringMaker.zig").StringMaker;
const CommonLabels = @import("org/allbinary/string/CommonLabels.zig").CommonLabels;
const BasicArrayList = @import("org/allbinary/util/BasicArrayList.zig").BasicArrayList;
const BasicArrayListD = @import("org/allbinary/util/BasicArrayListD.zig").BasicArrayListD;
const GameKeyCompleteMotionGestureInputEvent = @import("org/allbinary/game/input/motion/action/GameKeyCompleteMotionGestureInputEvent.zig").GameKeyCompleteMotionGestureInputEvent;

pub const GameKeyCompleteMotionGestureInputEventFactory = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.game.input.motion.action.GameKeyCompleteMotionGestureInputEventFactory";
    pub const java_virtual = true;
    jdynamic: ?Object = null,
    logUtil: ?*LogUtil = null,
    eventList: ?*BasicArrayList = null,
    var SINGLETON: ?*GameKeyCompleteMotionGestureInputEventFactory = null;

    // Static fields with runtime initializers: call staticInit once at startup
    pub fn staticInit() void {
        SINGLETON = GameKeyCompleteMotionGestureInputEventFactory.create();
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
        staticInit();
    }

    fn initFields(this: *Self) void {
        this.logUtil = Inheritance.upcast(?*LogUtil, LogUtil.getInstance());
        this.eventList = Inheritance.upcast(?*BasicArrayList, BasicArrayListD.create());
    }

    pub fn create() *Self {
        Self.jclinit();
        const this = allocator.create(Self) catch unreachable;
        this.* = .{};
        Inheritance.setDynamic(this);
        this.jinit();
        return this;
    }

    pub fn jinit(this: *Self) void {
        _ = &this;
        this.initFields();
    }
    

    pub fn getInstance() ?*GameKeyCompleteMotionGestureInputEventFactory {
        Self.jclinit();
        return Inheritance.upcast(?*GameKeyCompleteMotionGestureInputEventFactory, Inheritance.upcast(?*GameKeyCompleteMotionGestureInputEventFactory, GameKeyCompleteMotionGestureInputEventFactory.SINGLETON));
    }
    

    pub fn add(self: *Self, gameKeyCompleteMotionGestureInputEvent: ?*GameKeyCompleteMotionGestureInputEvent) void {
        _ = Inheritance.call(self.eventList.?, "add", .{ gameKeyCompleteMotionGestureInputEvent });
    }
    

    pub fn updateAll(self: *Self) void {
        _ = Inheritance.call(self.logUtil.?, "putF", .{ Object.toString(Object.of(Inheritance.call(Inheritance.call(StringMaker.create(), "append", .{ Inheritance.fieldPointer(CommonLabels.getInstance().?, "START_LABEL").* }).?, "appendint", .{ Inheritance.call(self.eventList.?, "size", .{  }) }))), self, String.literal("updateAll") });
        {
            var index: i32 = Inheritance.call(self.eventList.?, "size", .{  }) - 1;
            while (index >= 0) : (index -= 1) {
            const gameKeyCompleteMotionGestureInputEvent: ?*GameKeyCompleteMotionGestureInputEvent = Inheritance.upcast(?*GameKeyCompleteMotionGestureInputEvent, Inheritance.cast(?*GameKeyCompleteMotionGestureInputEvent, Inheritance.fieldPointer(self.eventList.?, "objectArray").*[@intCast(index)]));
            _ = Inheritance.call(gameKeyCompleteMotionGestureInputEvent.?, "update", .{  });
            }
        }
    }
};

