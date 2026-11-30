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
const CompleteMotionGestureInputEvent = @import("org/allbinary/game/input/CompleteMotionGestureInputEvent.zig").CompleteMotionGestureInputEvent;
const CompleteMotionGestureInputEventListener = @import("org/allbinary/game/input/CompleteMotionGestureInputEventListener.zig").CompleteMotionGestureInputEventListener;
const DownGameKeyEventHandler = @import("org/allbinary/game/input/event/DownGameKeyEventHandler.zig").DownGameKeyEventHandler;
const GameKeyEvent = @import("org/allbinary/game/input/event/GameKeyEvent.zig").GameKeyEvent;
const UpGameKeyEventHandler = @import("org/allbinary/game/input/event/UpGameKeyEventHandler.zig").UpGameKeyEventHandler;
const ForcedLogUtil = @import("org/allbinary/logic/communication/log/ForcedLogUtil.zig").ForcedLogUtil;
const LogUtil = @import("org/allbinary/logic/communication/log/LogUtil.zig").LogUtil;
const AllBinaryEventObject = @import("org/allbinary/logic/util/event/AllBinaryEventObject.zig").AllBinaryEventObject;
const EventStrings = @import("org/allbinary/logic/util/event/EventStrings.zig").EventStrings;
const CommonStrings = @import("org/allbinary/string/CommonStrings.zig").CommonStrings;
const GameKeyCompleteMotionGestureInputEvent = @import("org/allbinary/game/input/motion/action/GameKeyCompleteMotionGestureInputEvent.zig").GameKeyCompleteMotionGestureInputEvent;
const Exception = @import("java/lang/Exception.zig").Exception;

pub const GameKeyFromMotionGestureEventListener = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.game.input.motion.action.GameKeyFromMotionGestureEventListener";
    base: CompleteMotionGestureInputEventListener = undefined,
    logUtil: ?*LogUtil = null,
    previousGameKeyEvent: ?*GameKeyEvent = null,

    fn initFields(this: *Self) void {
        this.logUtil = Inheritance.upcast(?*LogUtil, LogUtil.getInstance());
        this.previousGameKeyEvent = Inheritance.upcast(?*GameKeyEvent, (jclinit_N65999: { Inheritance.clinit(GameKeyEvent); break :jclinit_N65999 Inheritance.Declaring(GameKeyEvent, "NONE").NONE; }));
    }

    pub fn create() *Self {
        const this = allocator.create(Self) catch unreachable;
        this.* = .{};
        Inheritance.setDynamic(this);
        this.jinit();
        return this;
    }

    pub fn jinit(this: *Self) void {
        _ = &this;
        Inheritance.construct(&this.base, "create", .{});
        this.initFields();
        Inheritance.bindOverrides(this);
    }
    

    pub fn onEvent(self: *Self, eventObject: ?*AllBinaryEventObject) void {
        _ = eventObject;
        _ = Inheritance.callStatic(ForcedLogUtil, "log", .{ Inheritance.fieldPointer(EventStrings.getInstance().?, "PERFORMANCE_MESSAGE").*, self });
    }
    

    pub fn onCompleteMotionGestureInputEvent(self: *Self, completeMotionGestureInputEvent: ?*CompleteMotionGestureInputEvent) void {
        { // try
            const gameKeyCompleteMotionGestureInputEvent: ?*GameKeyCompleteMotionGestureInputEvent = Inheritance.upcast(?*GameKeyCompleteMotionGestureInputEvent, Inheritance.cast(?*GameKeyCompleteMotionGestureInputEvent, completeMotionGestureInputEvent));
            const gameKeyEvent: ?*GameKeyEvent = Inheritance.upcast(?*GameKeyEvent, Inheritance.receiver(gameKeyCompleteMotionGestureInputEvent.?, "getGameKeyEvent").getGameKeyEvent());
            if (!Object.same(gameKeyEvent, self.previousGameKeyEvent)) {
                if (!Object.same(self.previousGameKeyEvent, (jclinit_N66296: { Inheritance.clinit(GameKeyEvent); break :jclinit_N66296 Inheritance.Declaring(GameKeyEvent, "NONE").NONE; }))) {
                    _ = Inheritance.call(UpGameKeyEventHandler.getInstance().?, "fireEvent", .{ self.previousGameKeyEvent });
                }
                self.previousGameKeyEvent = gameKeyEvent;
                if (!Object.isNull(gameKeyEvent) and !Object.same(gameKeyEvent, (jclinit_N66438: { Inheritance.clinit(GameKeyEvent); break :jclinit_N66438 Inheritance.Declaring(GameKeyEvent, "NONE").NONE; }))) {
                    _ = Inheritance.call(DownGameKeyEventHandler.getInstance().?, "fireEvent", .{ gameKeyEvent });
                }
            }
        }
        // catch (Exception e):
//             const commonStrings: ?*CommonStrings = Inheritance.upcast(?*CommonStrings, CommonStrings.getInstance()); _ = commonStrings;
//             _ = Inheritance.call(self.logUtil.?, "put", .{ Inheritance.fieldPointer(commonStrings.?, "EXCEPTION").*, self, String.literal("onCompleteMotionGestureInputEvent"), e });
    }
};

