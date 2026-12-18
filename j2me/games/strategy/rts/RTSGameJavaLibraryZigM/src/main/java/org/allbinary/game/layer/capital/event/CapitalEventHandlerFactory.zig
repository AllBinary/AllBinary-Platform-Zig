// 
// AllBinary Open License Version 1 
// Copyright (c) 2003 AllBinary 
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
// package org.allbinary.game.layer.capital.event

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const Group = @import("org/allbinary/game/identification/Group.zig").Group;
const CapitalEventHandler = @import("org/allbinary/game/layer/capital/event/CapitalEventHandler.zig").CapitalEventHandler;

pub const CapitalEventHandlerFactory = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.game.layer.capital.event.CapitalEventHandlerFactory";
    pub const java_virtual = true;
    jdynamic: ?Object = null,
    var capitalEventHandlerArray: []?*CapitalEventHandler = &.{};

    // Static fields with runtime initializers: call staticInit once at startup
    pub fn staticInit() void {
        capitalEventHandlerArray = array_N65654: { const array_N65654_array = Inheritance.allocateArray(?*CapitalEventHandler, @intCast(10)) catch unreachable; @memset(array_N65654_array, null); break :array_N65654 array_N65654_array; };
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
        staticInitializer();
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
    }
    

    // Java static initializer: call this once at startup
    pub fn staticInitializer() void {
        {
            var index: i32 = @as(i32, @intCast(CapitalEventHandlerFactory.capitalEventHandlerArray.len)) - 1;
            while (index >= 0) : (index -= 1) {
            CapitalEventHandlerFactory.capitalEventHandlerArray[@intCast(index)] = Inheritance.upcast(@TypeOf(CapitalEventHandlerFactory.capitalEventHandlerArray[@intCast(index)]), CapitalEventHandler.create());
            }
        }
    }
    

    pub fn getInstance(groupInterface: ?*Group) ?*CapitalEventHandler {
        Self.jclinit();
        const groupId: i32 = Inheritance.number(i32, Inheritance.call(groupInterface.?, "getGroupId", .{  }));
        return Inheritance.upcast(?*CapitalEventHandler, CapitalEventHandlerFactory.capitalEventHandlerArray[@intCast(groupId)]);
    }
    

    pub fn removeAll() void {
        Self.jclinit();
        {
            var index: i32 = @as(i32, @intCast(CapitalEventHandlerFactory.capitalEventHandlerArray.len)) - 1;
            while (index >= 0) : (index -= 1) {
            _ = Inheritance.call(CapitalEventHandlerFactory.capitalEventHandlerArray[@intCast(index)].?, "removeAllListeners", .{  });
            }
        }
    }
};

