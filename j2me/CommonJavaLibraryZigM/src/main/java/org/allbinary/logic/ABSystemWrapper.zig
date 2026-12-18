// 
// AllBinary Open License Version 1 
// Copyright (c) 2026 AllBinary 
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
// package org.allbinary.logic

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const JsType = @import("jsinterop/annotations/JsType.zig").JsType;
const System = @import("java/lang/System.zig").System;

pub const ABSystemWrapper = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.logic.ABSystemWrapper";
    pub const java_virtual = true;
    jdynamic: ?Object = null,
    var instance: ?*ABSystemWrapper = null;

    // Static fields with runtime initializers: call staticInit once at startup
    pub fn staticInit() void {
        instance = ABSystemWrapper.create();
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
    

    pub fn getInstance() ?*ABSystemWrapper {
        Self.jclinit();
        return Inheritance.upcast(?*ABSystemWrapper, Inheritance.upcast(?*ABSystemWrapper, ABSystemWrapper.instance));
    }
    

    pub fn arraycopy(self: *Self, src: anytype, srcPos: i32, dest: anytype, destPos: i32, length: i32) void {
        _ = &self;
        _ = Inheritance.arraycopy(src, srcPos, dest, destPos, length);
    }
    

    pub fn currentTimeMillis(self: *Self) i64 {
        _ = &self;
        return std.Io.Timestamp.now(std.Io.Threaded.global_single_threaded.io(), .real).toMilliseconds();
    }
};

