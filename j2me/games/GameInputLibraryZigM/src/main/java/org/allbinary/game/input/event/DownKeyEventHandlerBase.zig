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
const PlayerGameInput = @import("org/allbinary/game/input/PlayerGameInput.zig").PlayerGameInput;
const StringMaker = @import("org/allbinary/logic/string/StringMaker.zig").StringMaker;
const EventListenerInterface = @import("org/allbinary/logic/util/event/EventListenerInterface.zig").EventListenerInterface;
const EventStrings = @import("org/allbinary/logic/util/event/EventStrings.zig").EventStrings;
const BasicEventHandler = @import("org/allbinary/logic/util/event/handler/BasicEventHandler.zig").BasicEventHandler;
const BasicArrayList = @import("org/allbinary/util/BasicArrayList.zig").BasicArrayList;
const BasicArrayListD = @import("org/allbinary/util/BasicArrayListD.zig").BasicArrayListD;
const DownKeyEventListenerInterface = @import("org/allbinary/game/input/event/DownKeyEventListenerInterface.zig").DownKeyEventListenerInterface;
const GameKeyEvent = @import("org/allbinary/game/input/event/GameKeyEvent.zig").GameKeyEvent;
const Integer = @import("java/lang/Integer.zig").Integer;
const Exception = @import("java/lang/Exception.zig").Exception;

pub const DownKeyEventHandlerBase = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.game.input.event.DownKeyEventHandlerBase";
    base: BasicEventHandler = undefined,
    list: ?*BasicArrayList = null,
    const TOTAL_LISTENERS: ?*String = String.literal(" Total PlayerGameInput Listeners: ");
    const LISTENER_LABEL: ?*String = String.literal(" PlayerGameInput Listener: ");

    fn initFields(this: *Self) void {
        this.list = Inheritance.upcast(?*BasicArrayList, BasicArrayListD.create());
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
    

    pub fn addListener(self: *Self, playerGameInput: ?*PlayerGameInput) void {
        if (!Inheritance.call(self.list.?, "contains", .{ playerGameInput })) {
            _ = Inheritance.call(self.list.?, "add", .{ playerGameInput });
        }
    }
    

    pub fn removeAllListeners(self: *Self) void {
        _ = Inheritance.call(self.list.?, "clear", .{  });
        _ = Inheritance.callSuper(&self.base, "removeAllListeners", .{  });
    }
    

    pub fn removeListenerSingleThreaded(self: *Self, eventListenerInterface: ?*EventListenerInterface) void {
        _ = Inheritance.call(self.list.?, "remove", .{ eventListenerInterface });
        _ = Inheritance.callSuper(&self.base, "removeListenerSingleThreaded", .{ eventListenerInterface });
    }
    

    pub fn removeListener(self: *Self, eventListenerInterface: ?*EventListenerInterface) void {
        // Java synchronized method
        const javaMonitor = Object.monitor(self).enter();
        defer javaMonitor.exit();
        _ = Inheritance.call(self.list.?, "remove", .{ eventListenerInterface });
        _ = Inheritance.callSuper(&self.base, "removeListener", .{ eventListenerInterface });
    }
    

    // throws Exception
    pub fn fireEventI(self: *Self, eventObject: ?*Integer) void {
        {
            var index: i32 = Inheritance.call(self.list.?, "size", .{  });
            while (value_N66578: { index -= 1; break :value_N66578 index; } >= 0) {
            { // try
                const playerGameInput: ?*PlayerGameInput = Inheritance.upcast(?*PlayerGameInput, Inheritance.cast(?*PlayerGameInput, Inheritance.fieldPointer(self.list.?, "objectArray").*[@intCast(index)]));
                _ = Inheritance.call(playerGameInput.?, "onDownKey", .{ eventObject });
            }
            // catch (Exception e):
//                 _ = Inheritance.call(Inheritance.fieldPointer(self, "logUtil").*.?, "put", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "EXCEPTION").*, self, Inheritance.fieldPointer(EventStrings.getInstance().?, "FIRE_EVENT").*, e });
            }
        }
        var index: i32 = 0;
        var eventListenerInterface: ?*EventListenerInterface = null;
        while (index < Inheritance.call(Inheritance.fieldPointer(self, "eventListenerInterfaceList").*.?, "size", .{  })) {
            { // try
                eventListenerInterface = Inheritance.upcast(@TypeOf(eventListenerInterface), Inheritance.cast(?*EventListenerInterface, Inheritance.call(Inheritance.fieldPointer(self, "eventListenerInterfaceList").*.?, "get", .{ index })));
                _ = Inheritance.call(self, "processI", .{ eventObject, eventListenerInterface });
            }
            // catch (Exception e):
//                 _ = Inheritance.call(Inheritance.fieldPointer(self, "logUtil").*.?, "put", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "EXCEPTION").*, self, Inheritance.fieldPointer(EventStrings.getInstance().?, "FIRE_EVENT").*, e });
            index += 1;
        }
    }
    

    // throws Exception
    pub fn fireEventForGameKeyEvent(self: *Self, eventObject: ?*GameKeyEvent) void {
        const size: i32 = Inheritance.call(self.list.?, "size", .{  });
        {
            var index: i32 = size;
            while (value_N67328: { index -= 1; break :value_N67328 index; } >= 0) {
            { // try
                const playerGameInput: ?*PlayerGameInput = Inheritance.upcast(?*PlayerGameInput, Inheritance.cast(?*PlayerGameInput, Inheritance.fieldPointer(self.list.?, "objectArray").*[@intCast(index)]));
                _ = Inheritance.call(playerGameInput.?, "onDownKeyEvent", .{ eventObject });
            }
            // catch (Exception e):
//                 _ = Inheritance.call(Inheritance.fieldPointer(self, "logUtil").*.?, "put", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "EXCEPTION").*, self, Inheritance.fieldPointer(EventStrings.getInstance().?, "FIRE_EVENT").*, e });
            }
        }
        var index: i32 = 0;
        var eventListenerInterface: ?*EventListenerInterface = null;
        while (index < Inheritance.call(Inheritance.fieldPointer(self, "eventListenerInterfaceList").*.?, "size", .{  })) {
            { // try
                eventListenerInterface = Inheritance.upcast(@TypeOf(eventListenerInterface), Inheritance.cast(?*EventListenerInterface, Inheritance.call(Inheritance.fieldPointer(self, "eventListenerInterfaceList").*.?, "get", .{ index })));
                _ = Inheritance.call(self, "processEvent", .{ eventObject, eventListenerInterface });
            }
            // catch (Exception e):
//                 _ = Inheritance.call(Inheritance.fieldPointer(self, "logUtil").*.?, "put", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "EXCEPTION").*, self, Inheritance.fieldPointer(EventStrings.getInstance().?, "FIRE_EVENT").*, e });
            index += 1;
        }
    }
    

    // throws Exception
    pub fn processI(self: *Self, eventObject: ?*Integer, eventListenerInterface: ?*EventListenerInterface) void {
        _ = &self;
        const downKeyEventListenerInterface: ?*DownKeyEventListenerInterface = Inheritance.upcast(?*DownKeyEventListenerInterface, Inheritance.cast(?*DownKeyEventListenerInterface, eventListenerInterface));
        _ = Inheritance.call(downKeyEventListenerInterface.?, "onDownKey", .{ eventObject });
    }
    

    // throws Exception
    pub fn processEvent(self: *Self, eventObject: ?*GameKeyEvent, eventListenerInterface: ?*EventListenerInterface) void {
        _ = &self;
        const downKeyEventListenerInterface: ?*DownKeyEventListenerInterface = Inheritance.upcast(?*DownKeyEventListenerInterface, Inheritance.cast(?*DownKeyEventListenerInterface, eventListenerInterface));
        _ = Inheritance.call(downKeyEventListenerInterface.?, "onDownKeyEvent", .{ eventObject });
    }
    

    pub fn toString(self: *Self) ?*String {
        const stringBuffer: ?*StringMaker = StringMaker.create();
        _ = Inheritance.call(stringBuffer.?, "append", .{ String.valueOf(&self.base) });
        _ = Inheritance.call(stringBuffer.?, "append", .{ DownKeyEventHandlerBase.TOTAL_LISTENERS });
        _ = Inheritance.call(stringBuffer.?, "appendint", .{ Inheritance.call(self.list.?, "size", .{  }) });
        var eventListenerInterface: ?*EventListenerInterface = null;
        {
            var index: i32 = 0;
            while (index < Inheritance.call(self.list.?, "size", .{  })) : (index += 1) {
            { // try
                eventListenerInterface = Inheritance.upcast(@TypeOf(eventListenerInterface), Inheritance.cast(?*EventListenerInterface, Inheritance.call(self.list.?, "get", .{ index })));
                _ = Inheritance.call(stringBuffer.?, "append", .{ DownKeyEventHandlerBase.LISTENER_LABEL });
                _ = Inheritance.call(stringBuffer.?, "append", .{ Object.toString(Object.of(eventListenerInterface)) });
            }
            // catch (Exception e):
//                 _ = Inheritance.call(Inheritance.fieldPointer(self, "logUtil").*.?, "put", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "EXCEPTION").*, self, Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "TOSTRING").*, e });
            }
        }
        return Inheritance.upcast(?*String, Object.toString(Object.of(stringBuffer)));
    }
};

