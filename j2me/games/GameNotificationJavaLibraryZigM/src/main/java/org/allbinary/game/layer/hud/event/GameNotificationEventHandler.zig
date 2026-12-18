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
// package org.allbinary.game.layer.hud.event

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const AllBinaryEventObject = @import("org/allbinary/logic/util/event/AllBinaryEventObject.zig").AllBinaryEventObject;
const EventListenerInterface = @import("org/allbinary/logic/util/event/EventListenerInterface.zig").EventListenerInterface;
const NullEventListener = @import("org/allbinary/logic/util/event/NullEventListener.zig").NullEventListener;
const BasicEventHandler = @import("org/allbinary/logic/util/event/handler/BasicEventHandler.zig").BasicEventHandler;
const BasicArrayList = @import("org/allbinary/util/BasicArrayList.zig").BasicArrayList;
const GameNotificationEvent = @import("org/allbinary/game/layer/hud/event/GameNotificationEvent.zig").GameNotificationEvent;
const GameNotificationListenerInterface = @import("org/allbinary/game/layer/hud/event/GameNotificationListenerInterface.zig").GameNotificationListenerInterface;
const Exception = @import("java/lang/Exception.zig").Exception;

pub const GameNotificationEventHandler = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.game.layer.hud.event.GameNotificationEventHandler";
    base: BasicEventHandler = undefined,
    enabled: bool = false,
    var instance: ?*GameNotificationEventHandler = null;

    // Static fields with runtime initializers: call staticInit once at startup
    pub fn staticInit() void {
        instance = GameNotificationEventHandler.create();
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

    fn initFields(this: *Self) void {
        this.enabled = true;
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
    

    pub fn removeAllListeners(self: *Self) void {
        // Java synchronized method
        const javaMonitor = Object.monitor(self).enter();
        defer javaMonitor.exit();
        var eventListenerInterface: ?*EventListenerInterface = Inheritance.upcast(?*EventListenerInterface, (jclinit_N65899: { Inheritance.clinit(NullEventListener); break :jclinit_N65899 Inheritance.Declaring(NullEventListener, "NULL_EVENT_LISTENER").NULL_EVENT_LISTENER; }));
        const list: ?*BasicArrayList = Inheritance.upcast(?*BasicArrayList, Inheritance.fieldPointer(self, "eventListenerInterfaceList").*);
        if (Inheritance.call(list.?, "size", .{  }) > 0) {
            eventListenerInterface = Inheritance.upcast(@TypeOf(eventListenerInterface), Inheritance.cast(?*EventListenerInterface, Inheritance.fieldPointer(list.?, "objectArray").*[@intCast(0)]));
        }
        _ = Inheritance.callSuper(&self.base, "removeAllListeners", .{  });
        if (!Object.same(eventListenerInterface, (jclinit_N66092: { Inheritance.clinit(NullEventListener); break :jclinit_N66092 Inheritance.Declaring(NullEventListener, "NULL_EVENT_LISTENER").NULL_EVENT_LISTENER; }))) {
            _ = Inheritance.call(self, "addListenerInterface", .{ eventListenerInterface });
        }
    }
    

    pub fn getInstance() ?*GameNotificationEventHandler {
        Self.jclinit();
        return Inheritance.upcast(?*GameNotificationEventHandler, Inheritance.upcast(?*GameNotificationEventHandler, GameNotificationEventHandler.instance));
    }
    

    // throws Exception
    pub fn process(self: *Self, eventObject: ?*AllBinaryEventObject, eventListenerInterface: ?*EventListenerInterface) void {
        if (!self.enabled) {
            return;
        }
        const gameNotificationListenerInterface: ?*GameNotificationListenerInterface = Inheritance.upcast(?*GameNotificationListenerInterface, Inheritance.cast(?*GameNotificationListenerInterface, eventListenerInterface));
        _ = Inheritance.call(gameNotificationListenerInterface.?, "onGameNotificationEvent", .{ Inheritance.cast(?*GameNotificationEvent, eventObject) });
    }
};

