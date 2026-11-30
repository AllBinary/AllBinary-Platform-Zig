//
// AllBinary Open License Version 1
// Copyright (c) 2009 AllBinary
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
// package org.allbinary.android.input.motion.api1

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
// const MotionEvent = @import("android/view/MotionEvent.zig").MotionEvent;
const BaseGameInputMotionEventProcessor = @import("org/allbinary/android/input/motion/BaseGameInputMotionEventProcessor.zig").BaseGameInputMotionEventProcessor;
const AllMotionRecognizer = @import("org/allbinary/input/motion/AllMotionRecognizer.zig").AllMotionRecognizer;
const MotionRecognizer = @import("org/allbinary/input/motion/MotionRecognizer.zig").MotionRecognizer;
const NullUtil = @import("org/allbinary/logic/NullUtil.zig").NullUtil;
const LogUtil = @import("org/allbinary/logic/communication/log/LogUtil.zig").LogUtil;
const Exception = @import("java/lang/Exception.zig").Exception;

pub const GameInputMotionEventProcessorAPI1 = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.android.input.motion.api1.GameInputMotionEventProcessorAPI1";
    base: BaseGameInputMotionEventProcessor = undefined,
    logUtil: ?*LogUtil = null,
    motionRecognizer: ?*MotionRecognizer = null,
    var instance: ?Object = null;

    // Static fields with runtime initializers: call staticInit once at startup
    pub fn staticInit() void {
        instance = Inheritance.upcast(?Object, Inheritance.fieldPointer(NullUtil.getInstance().?, "NULL_OBJECT").*);
    }

    var jclinit_done: bool = false;
    pub fn jclinit() void {
        if (jclinit_done) return;
        jclinit_done = true;
        Inheritance.clinit(BaseGameInputMotionEventProcessor);
        staticInit();
    }

    fn initFields(this: *Self) void {
        this.logUtil = Inheritance.upcast(?*LogUtil, LogUtil.getInstance());
        this.motionRecognizer = Inheritance.upcast(?*MotionRecognizer, AllMotionRecognizer.create());
    }
    

    pub fn getInstance() ?*GameInputMotionEventProcessorAPI1 {
        Self.jclinit();
        if (Object.same(GameInputMotionEventProcessorAPI1.instance, Inheritance.fieldPointer(NullUtil.getInstance().?, "NULL_OBJECT").*)) {
            GameInputMotionEventProcessorAPI1.instance = Inheritance.upcast(@TypeOf(GameInputMotionEventProcessorAPI1.instance), GameInputMotionEventProcessorAPI1.create());
        }
        return Inheritance.upcast(?*GameInputMotionEventProcessorAPI1, Inheritance.upcast(?*GameInputMotionEventProcessorAPI1, Inheritance.cast(?*GameInputMotionEventProcessorAPI1, GameInputMotionEventProcessorAPI1.instance)));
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
        Inheritance.construct(&this.base, "create", .{});
        this.initFields();
        Inheritance.bindOverrides(this);
    }
    

    pub fn process(self: *Self, motionEvent: ?*MotionEvent) void {
        { // try
            const x: i32 = Inheritance.number(i32, motionEvent.?.getX());
            const y: i32 = Inheritance.number(i32, motionEvent.?.getY());
            const action: i32 = motionEvent.?.getAction();
            if (action == (jclinit_N66282: { Inheritance.clinit(MotionEvent); break :jclinit_N66282 Inheritance.Declaring(MotionEvent, "ACTION_DOWN").ACTION_DOWN; })) {
                _ = Inheritance.call(self.motionRecognizer.?, "processStartMotionEvent", .{ x, y, motionEvent.?.getDeviceId(), 0 });
            } else if (action == (jclinit_N66318: { Inheritance.clinit(MotionEvent); break :jclinit_N66318 Inheritance.Declaring(MotionEvent, "ACTION_UP").ACTION_UP; }) or action == (jclinit_N66347: { Inheritance.clinit(MotionEvent); break :jclinit_N66347 Inheritance.Declaring(MotionEvent, "ACTION_CANCEL").ACTION_CANCEL; })) {
                _ = Inheritance.call(self.motionRecognizer.?, "processEndMotionEvent", .{ x, y, motionEvent.?.getDeviceId(), 0 });
            } else if (action == (jclinit_N66380: { Inheritance.clinit(MotionEvent); break :jclinit_N66380 Inheritance.Declaring(MotionEvent, "ACTION_MOVE").ACTION_MOVE; })) {
                _ = Inheritance.call(self.motionRecognizer.?, "processDraggedMotionEvent", .{ x, y, motionEvent.?.getDeviceId(), 0 });
            }
        }
        // catch (Exception e):
//             _ = Inheritance.call(self.logUtil.?, "put", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "EXCEPTION").*, self, Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "PROCESS").*, e });
    }
};

