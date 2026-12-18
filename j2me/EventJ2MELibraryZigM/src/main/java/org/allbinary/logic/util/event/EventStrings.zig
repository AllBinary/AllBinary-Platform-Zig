// 
// AllBinary Open License Version 1 
// Copyright (c) 2022 AllBinary 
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
// package org.allbinary.logic.util.event

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");

pub const EventStrings = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.logic.util.event.EventStrings";
    pub const java_virtual = true;
    jdynamic: ?Object = null,
    PERFORMANCE_MESSAGE: ?*String = null,
    TOTAL_LISTENERS: ?*String = null,
    LISTENER_LABEL: ?*String = null,
    FIRE_EVENT: ?*String = null,
    var instance: ?*EventStrings = null;

    // Static fields with runtime initializers: call staticInit once at startup
    pub fn staticInit() void {
        instance = EventStrings.create();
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
        this.PERFORMANCE_MESSAGE = String.literal("Use Custom onEvent Methods for needed optimization");
        this.TOTAL_LISTENERS = String.literal("Total Listeners: ");
        this.LISTENER_LABEL = String.literal(" Listener: ");
        this.FIRE_EVENT = String.literal("fireEvent");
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
    

    pub fn getInstance() ?*EventStrings {
        Self.jclinit();
        return Inheritance.upcast(?*EventStrings, Inheritance.upcast(?*EventStrings, EventStrings.instance));
    }
};

