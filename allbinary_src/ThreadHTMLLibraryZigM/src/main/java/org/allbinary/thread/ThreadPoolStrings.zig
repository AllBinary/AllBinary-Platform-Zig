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
// package org.allbinary.thread

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");

pub const ThreadPoolStrings = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.thread.ThreadPoolStrings";
    ADD_TASK: ?*String = null,
    START_TASK: ?*String = null,
    COMPLETE_TASK: ?*String = null,
    var instance: ?*ThreadPoolStrings = null;

    // Static fields with runtime initializers: call staticInit once at startup
    pub fn staticInit() void {
        instance = ThreadPoolStrings.create();
    }

    var jclinit_done: bool = false;
    pub fn jclinit() void {
        if (jclinit_done) return;
        jclinit_done = true;
        staticInit();
    }

    fn initFields(this: *Self) void {
        this.ADD_TASK = String.literal("addTask");
        this.START_TASK = String.literal("Started Task: ");
        this.COMPLETE_TASK = String.literal("Completed Task: ");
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
    

    pub fn getInstance() ?*ThreadPoolStrings {
        Self.jclinit();
        return Inheritance.upcast(?*ThreadPoolStrings, Inheritance.upcast(?*ThreadPoolStrings, ThreadPoolStrings.instance));
    }
};

