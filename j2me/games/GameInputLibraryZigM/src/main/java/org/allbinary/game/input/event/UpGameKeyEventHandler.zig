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
// package org.allbinary.game.input.event

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const LocalPlayerInputIdFactory = @import("org/allbinary/game/input/LocalPlayerInputIdFactory.zig").LocalPlayerInputIdFactory;
const EventListenerInterface = @import("org/allbinary/logic/util/event/EventListenerInterface.zig").EventListenerInterface;
const UpGameKeyEventHandlerBase = @import("org/allbinary/game/input/event/UpGameKeyEventHandlerBase.zig").UpGameKeyEventHandlerBase;

pub const UpGameKeyEventHandler = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.game.input.event.UpGameKeyEventHandler";
    base: UpGameKeyEventHandlerBase = undefined,
    playerInputIdFactory: ?*LocalPlayerInputIdFactory = null,
    var instance: ?*UpGameKeyEventHandler = null;
    var instanceArray: []?*UpGameKeyEventHandlerBase = &.{};

    // Static fields with runtime initializers: call staticInit once at startup
    pub fn staticInit() void {
        instance = UpGameKeyEventHandler.create();
        instanceArray = (allocator.dupe(?*UpGameKeyEventHandlerBase, &[_]?*UpGameKeyEventHandlerBase{ Inheritance.upcast(?*UpGameKeyEventHandlerBase, UpGameKeyEventHandlerBase.create()), Inheritance.upcast(?*UpGameKeyEventHandlerBase, UpGameKeyEventHandlerBase.create()), Inheritance.upcast(?*UpGameKeyEventHandlerBase, UpGameKeyEventHandlerBase.create()), Inheritance.upcast(?*UpGameKeyEventHandlerBase, UpGameKeyEventHandlerBase.create()), Inheritance.upcast(?*UpGameKeyEventHandlerBase, UpGameKeyEventHandlerBase.create()), Inheritance.upcast(?*UpGameKeyEventHandlerBase, UpGameKeyEventHandlerBase.create()) }) catch unreachable);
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
        Inheritance.clinit(UpGameKeyEventHandlerBase);
        staticInit();
    }

    fn initFields(this: *Self) void {
        this.playerInputIdFactory = Inheritance.upcast(?*LocalPlayerInputIdFactory, LocalPlayerInputIdFactory.getInstance());
    }
    

    pub fn getInstance() ?*UpGameKeyEventHandler {
        Self.jclinit();
        return Inheritance.upcast(?*UpGameKeyEventHandler, Inheritance.upcast(?*UpGameKeyEventHandler, UpGameKeyEventHandler.instance));
    }
    

    pub fn getInstanceForDevice(self: *Self, deviceId: i32) ?*UpGameKeyEventHandlerBase {
        const playerInputId: i32 = Inheritance.call(self.playerInputIdFactory.?, "getPlayerForDevice", .{ deviceId });
        return Inheritance.upcast(?*UpGameKeyEventHandlerBase, UpGameKeyEventHandler.instanceArray[@intCast(playerInputId)]);
    }
    

    pub fn getInstanceForPlayer(self: *Self, playerInputId: i32) ?*UpGameKeyEventHandlerBase {
        _ = &self;
        return Inheritance.upcast(?*UpGameKeyEventHandlerBase, UpGameKeyEventHandler.instanceArray[@intCast(playerInputId)]);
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
        _ = Inheritance.callSuper(&self.base, "removeAllListeners", .{  });
        {
            var index: i32 = @as(i32, @intCast(UpGameKeyEventHandler.instanceArray.len)) - 1;
            while (index >= 0) : (index -= 1) {
            _ = Inheritance.call(UpGameKeyEventHandler.instanceArray[@intCast(index)].?, "removeAllListeners", .{  });
            }
        }
    }
    

    pub fn removeListenerSingleThreaded(self: *Self, eventListenerInterface: ?*EventListenerInterface) void {
        _ = Inheritance.callSuper(&self.base, "removeListenerSingleThreaded", .{ eventListenerInterface });
        {
            var index: i32 = @as(i32, @intCast(UpGameKeyEventHandler.instanceArray.len)) - 1;
            while (index >= 0) : (index -= 1) {
            _ = Inheritance.call(UpGameKeyEventHandler.instanceArray[@intCast(index)].?, "removeListenerSingleThreaded", .{ eventListenerInterface });
            }
        }
    }
    

    pub fn removeListener(self: *Self, eventListenerInterface: ?*EventListenerInterface) void {
        _ = Inheritance.callSuper(&self.base, "removeListener", .{ eventListenerInterface });
        {
            var index: i32 = @as(i32, @intCast(UpGameKeyEventHandler.instanceArray.len)) - 1;
            while (index >= 0) : (index -= 1) {
            _ = Inheritance.call(UpGameKeyEventHandler.instanceArray[@intCast(index)].?, "removeListener", .{ eventListenerInterface });
            }
        }
    }
};

