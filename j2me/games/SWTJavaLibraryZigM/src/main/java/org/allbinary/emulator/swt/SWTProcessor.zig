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
// package org.allbinary.emulator.swt

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const NullRunnable = @import("org/allbinary/thread/NullRunnable.zig").NullRunnable;
const Display = @import("org/eclipse/swt/widgets/Display.zig").Display;
const Runnable = @import("java/lang/Runnable.zig").Runnable;

pub const SWTProcessor = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.emulator.swt.SWTProcessor";
    pub const java_virtual = true;
    jdynamic: ?Object = null,
    runnable: ?*Runnable = null,
    var instance: ?*SWTProcessor = null;

    // Static fields with runtime initializers: call staticInit once at startup
    pub fn staticInit() void {
        instance = SWTProcessor.create();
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
        this.runnable = Inheritance.upcast(?*Runnable, NullRunnable.getInstance());
    }
    

    pub fn getInstance() ?*SWTProcessor {
        Self.jclinit();
        return Inheritance.upcast(?*SWTProcessor, Inheritance.upcast(?*SWTProcessor, SWTProcessor.instance));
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
    

    pub fn process(self: *Self, display: ?*Display) void {
        _ = &self;
        _ = Inheritance.call(display.?, "sleep", .{  });
    }
};

