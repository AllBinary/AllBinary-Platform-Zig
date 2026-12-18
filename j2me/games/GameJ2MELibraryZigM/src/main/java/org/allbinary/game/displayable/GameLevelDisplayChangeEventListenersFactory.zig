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
// package org.allbinary.game.displayable

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const DisplayChangeEventHandler = @import("org/allbinary/graphics/displayable/event/DisplayChangeEventHandler.zig").DisplayChangeEventHandler;
const DisplayChangeEventListener = @import("org/allbinary/graphics/displayable/event/DisplayChangeEventListener.zig").DisplayChangeEventListener;
const BasicEventHandler = @import("org/allbinary/logic/util/event/handler/BasicEventHandler.zig").BasicEventHandler;
const BasicArrayList = @import("org/allbinary/util/BasicArrayList.zig").BasicArrayList;
const BasicArrayListD = @import("org/allbinary/util/BasicArrayListD.zig").BasicArrayListD;

pub const GameLevelDisplayChangeEventListenersFactory = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.game.displayable.GameLevelDisplayChangeEventListenersFactory";
    pub const java_virtual = true;
    jdynamic: ?Object = null,
    list: ?*BasicArrayList = null,
    var instance: ?*GameLevelDisplayChangeEventListenersFactory = null;

    // Static fields with runtime initializers: call staticInit once at startup
    pub fn staticInit() void {
        instance = GameLevelDisplayChangeEventListenersFactory.create();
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
        this.list = Inheritance.upcast(?*BasicArrayList, BasicArrayListD.create());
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
    

    pub fn getInstance() ?*GameLevelDisplayChangeEventListenersFactory {
        Self.jclinit();
        return Inheritance.upcast(?*GameLevelDisplayChangeEventListenersFactory, Inheritance.upcast(?*GameLevelDisplayChangeEventListenersFactory, GameLevelDisplayChangeEventListenersFactory.instance));
    }
    

    pub fn add(self: *Self, displayChangeEventListener: ?*DisplayChangeEventListener) void {
        _ = Inheritance.call(self.list.?, "add", .{ displayChangeEventListener });
        _ = Inheritance.call(DisplayChangeEventHandler.getInstance().?, "addListenerInterface", .{ displayChangeEventListener });
    }
    

    pub fn clear(self: *Self) void {
        const displayChangeEventHandler: ?*BasicEventHandler = Inheritance.upcast(?*BasicEventHandler, DisplayChangeEventHandler.getInstance());
        var displayChangeEventListener: ?*DisplayChangeEventListener = null;
        {
            var index: i32 = Inheritance.call(self.list.?, "size", .{  });
            while (value_N66206: { index -= 1; break :value_N66206 index; } >= 0) {
            displayChangeEventListener = Inheritance.upcast(@TypeOf(displayChangeEventListener), Inheritance.cast(?*DisplayChangeEventListener, Inheritance.fieldPointer(self.list.?, "objectArray").*[@intCast(index)]));
            _ = Inheritance.call(displayChangeEventHandler.?, "removeListener", .{ displayChangeEventListener });
            }
        }
        _ = Inheritance.call(self.list.?, "clear", .{  });
    }
};

