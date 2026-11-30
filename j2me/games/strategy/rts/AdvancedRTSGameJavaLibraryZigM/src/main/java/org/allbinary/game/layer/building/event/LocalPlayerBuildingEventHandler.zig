// 
// AllBinary Open License Version 1 
// Copyright (c) 2002 AllBinary 
//  
// By agreeing to this license you and any business entity you represent are 
// legally bound to the AllBinary Open License Version 1 legal agreement. 
//  
// You may obtain the AllBinary Open License Version 1 legal agreement from 
// AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
//  
// Created By: Travis Berthelot  
// Generated Code Do Not Modify
// package org.allbinary.game.layer.building.event

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const RTSLayerEvent = @import("org/allbinary/game/layer/RTSLayerEvent.zig").RTSLayerEvent;
const AllBinaryEventObject = @import("org/allbinary/logic/util/event/AllBinaryEventObject.zig").AllBinaryEventObject;
const EventListenerInterface = @import("org/allbinary/logic/util/event/EventListenerInterface.zig").EventListenerInterface;
const BasicEventHandler = @import("org/allbinary/logic/util/event/handler/BasicEventHandler.zig").BasicEventHandler;
const BuildingEventListenerInterface = @import("org/allbinary/game/layer/building/event/BuildingEventListenerInterface.zig").BuildingEventListenerInterface;
const Exception = @import("java/lang/Exception.zig").Exception;

pub const LocalPlayerBuildingEventHandler = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.game.layer.building.event.LocalPlayerBuildingEventHandler";
    base: BasicEventHandler = undefined,
    var eventHandler: ?*LocalPlayerBuildingEventHandler = null;

    // Static fields with runtime initializers: call staticInit once at startup
    pub fn staticInit() void {
        eventHandler = LocalPlayerBuildingEventHandler.create();
    }

    var jclinit_done: bool = false;
    pub fn jclinit() void {
        if (jclinit_done) return;
        jclinit_done = true;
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
    

    pub fn getInstance() ?*LocalPlayerBuildingEventHandler {
        Self.jclinit();
        return Inheritance.upcast(?*LocalPlayerBuildingEventHandler, Inheritance.upcast(?*LocalPlayerBuildingEventHandler, LocalPlayerBuildingEventHandler.eventHandler));
    }
    

    // throws Exception
    pub fn process(self: *Self, eventObject: ?*AllBinaryEventObject, eventListenerInterface: ?*EventListenerInterface) void {
        _ = &self;
        const buildingEventListenerInterface: ?*BuildingEventListenerInterface = Inheritance.upcast(?*BuildingEventListenerInterface, (Inheritance.cast(?*BuildingEventListenerInterface, eventListenerInterface)));
        _ = Inheritance.call(buildingEventListenerInterface.?, "onBuildingEvent", .{ Inheritance.cast(?*RTSLayerEvent, eventObject) });
    }
};

