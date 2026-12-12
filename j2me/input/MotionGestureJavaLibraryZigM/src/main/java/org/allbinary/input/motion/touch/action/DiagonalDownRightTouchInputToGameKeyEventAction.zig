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
// package org.allbinary.input.motion.touch.action

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const PlatformInputMappingFactory = @import("org/allbinary/game/input/PlatformInputMappingFactory.zig").PlatformInputMappingFactory;
const GameKeyCompleteMotionGestureInputEvent = @import("org/allbinary/game/input/motion/action/GameKeyCompleteMotionGestureInputEvent.zig").GameKeyCompleteMotionGestureInputEvent;
const TouchMotionGestureFactory = @import("org/allbinary/input/motion/gesture/TouchMotionGestureFactory.zig").TouchMotionGestureFactory;
const NullUtil = @import("org/allbinary/logic/NullUtil.zig").NullUtil;

pub const DiagonalDownRightTouchInputToGameKeyEventAction = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.input.motion.touch.action.DiagonalDownRightTouchInputToGameKeyEventAction";
    base: GameKeyCompleteMotionGestureInputEvent = undefined,
    var instance: ?Object = null;

    // Static fields with runtime initializers: call staticInit once at startup
    pub fn staticInit() void {
        instance = Inheritance.upcast(?Object, Inheritance.fieldPointer(NullUtil.getInstance().?, "NULL_OBJECT").*);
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
        Inheritance.clinit(GameKeyCompleteMotionGestureInputEvent);
        staticInit();
    }
    

    pub fn getInstance() ?*GameKeyCompleteMotionGestureInputEvent {
        Self.jclinit();
        if (Object.same(DiagonalDownRightTouchInputToGameKeyEventAction.instance, Inheritance.fieldPointer(NullUtil.getInstance().?, "NULL_OBJECT").*)) {
            DiagonalDownRightTouchInputToGameKeyEventAction.instance = Inheritance.upcast(@TypeOf(DiagonalDownRightTouchInputToGameKeyEventAction.instance), DiagonalDownRightTouchInputToGameKeyEventAction.create());
        }
        return Inheritance.upcast(?*GameKeyCompleteMotionGestureInputEvent, Inheritance.upcast(?*GameKeyCompleteMotionGestureInputEvent, Inheritance.cast(?*GameKeyCompleteMotionGestureInputEvent, DiagonalDownRightTouchInputToGameKeyEventAction.instance)));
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
        Inheritance.construct(&this.base, "create3", .{ String.literal("Diagonal Down Right Action"), Inheritance.fieldPointer(TouchMotionGestureFactory.getInstance().?, "DIAGONAL_DOWN_RIGHT").*, Inheritance.receiverOf(Inheritance.receiverOf(PlatformInputMappingFactory.getInstance().?, "getPersistentInputMappingInstance").getPersistentInputMappingInstance().?, "getInputMapping").getInputMapping() });
        Inheritance.bindOverrides(this);
    }
};

