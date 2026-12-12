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
// package org.allbinary.game.midlet

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const AllBinaryEventObject = @import("org/allbinary/logic/util/event/AllBinaryEventObject.zig").AllBinaryEventObject;
const EventListenerInterface = @import("org/allbinary/logic/util/event/EventListenerInterface.zig").EventListenerInterface;
const BasicEventHandler = @import("org/allbinary/logic/util/event/handler/BasicEventHandler.zig").BasicEventHandler;
const DemoGameMidletEvent = @import("org/allbinary/game/midlet/DemoGameMidletEvent.zig").DemoGameMidletEvent;
const DemoGameMidletEventListener = @import("org/allbinary/game/midlet/DemoGameMidletEventListener.zig").DemoGameMidletEventListener;
const Exception = @import("java/lang/Exception.zig").Exception;

pub const DemoGameMidletEventHandler = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.game.midlet.DemoGameMidletEventHandler";
    base: BasicEventHandler = undefined,
    var gameKeyEventHandler: ?*DemoGameMidletEventHandler = null;

    // Static fields with runtime initializers: call staticInit once at startup
    pub fn staticInit() void {
        gameKeyEventHandler = DemoGameMidletEventHandler.create();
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
        Inheritance.clinit(BasicEventHandler);
        staticInit();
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
        Inheritance.bindOverrides(this);
    }
    

    pub fn getInstance() ?*DemoGameMidletEventHandler {
        Self.jclinit();
        return Inheritance.upcast(?*DemoGameMidletEventHandler, Inheritance.upcast(?*DemoGameMidletEventHandler, DemoGameMidletEventHandler.gameKeyEventHandler));
    }
    

    // throws Exception
    pub fn process(self: *Self, eventObject: ?*AllBinaryEventObject, eventListenerInterface: ?*EventListenerInterface) void {
        _ = &self;
        const demoGameMidletEventListener: ?*DemoGameMidletEventListener = Inheritance.upcast(?*DemoGameMidletEventListener, Inheritance.cast(?*DemoGameMidletEventListener, eventListenerInterface));
        _ = Inheritance.call(demoGameMidletEventListener.?, "onDemoGameMidletEvent", .{ Inheritance.cast(?*DemoGameMidletEvent, eventObject) });
    }
};

