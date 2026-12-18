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
// package org.allbinary.graphics

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const ScreenEmptyListener = @import("org/allbinary/graphics/ScreenEmptyListener.zig").ScreenEmptyListener;
const ScreenListenerInterface = @import("org/allbinary/graphics/ScreenListenerInterface.zig").ScreenListenerInterface;

pub const ScreenListenerHandler = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.graphics.ScreenListenerHandler";
    pub const java_virtual = true;
    jdynamic: ?Object = null,
    screenListenerInterface: ?*ScreenListenerInterface = null,
    var instance: ?*ScreenListenerHandler = null;

    // Static fields with runtime initializers: call staticInit once at startup
    pub fn staticInit() void {
        instance = ScreenListenerHandler.create();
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
        this.screenListenerInterface = Inheritance.upcast(?*ScreenListenerInterface, ScreenEmptyListener.create());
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
    

    pub fn getInstance() ?*ScreenListenerHandler {
        Self.jclinit();
        return Inheritance.upcast(?*ScreenListenerHandler, Inheritance.upcast(?*ScreenListenerHandler, ScreenListenerHandler.instance));
    }
    

    pub fn setListener(self: *Self, screenListenerInterface: ?*ScreenListenerInterface) void {
        self.screenListenerInterface = screenListenerInterface;
    }
    

    pub fn fireWithState(self: *Self, isFullScreen: bool) void {
        _ = Inheritance.call(self.screenListenerInterface.?, "onFullScreen", .{ isFullScreen });
    }
    

    pub fn fire(self: *Self) void {
        _ = Inheritance.call(self.screenListenerInterface.?, "onFullScreenDisplay", .{  });
    }
};

