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
// package org.allbinary.string

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");

pub const CommonStateStrings = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.string.CommonStateStrings";
    pub const java_virtual = true;
    jdynamic: ?Object = null,
    CONTEXT: ?*String = null,
    FINISH: ?*String = null,
    CREATE: ?*String = null,
    START: ?*String = null,
    RESTART: ?*String = null,
    RESUME: ?*String = null,
    PAUSE: ?*String = null,
    STOP: ?*String = null,
    DESTROY: ?*String = null,
    BIND: ?*String = null,
    ON_SAVE_INSTANCE_STATE: ?*String = null,
    ON_START_COMMAND: ?*String = null,
    var instance: ?*CommonStateStrings = null;

    // Static fields with runtime initializers: call staticInit once at startup
    pub fn staticInit() void {
        instance = CommonStateStrings.create();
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
        this.CONTEXT = String.literal("Context: ");
        this.FINISH = String.literal("finish");
        this.CREATE = String.literal("onCreate");
        this.START = String.literal("onStart");
        this.RESTART = String.literal("onRestart");
        this.RESUME = String.literal("onResume");
        this.PAUSE = String.literal("onPause");
        this.STOP = String.literal("onStop");
        this.DESTROY = String.literal("onDestroy");
        this.BIND = String.literal("onBind");
        this.ON_SAVE_INSTANCE_STATE = String.literal("onSaveInstanceState");
        this.ON_START_COMMAND = String.literal("onStartCommand");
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
    

    pub fn getInstance() ?*CommonStateStrings {
        Self.jclinit();
        return Inheritance.upcast(?*CommonStateStrings, Inheritance.upcast(?*CommonStateStrings, CommonStateStrings.instance));
    }
};

