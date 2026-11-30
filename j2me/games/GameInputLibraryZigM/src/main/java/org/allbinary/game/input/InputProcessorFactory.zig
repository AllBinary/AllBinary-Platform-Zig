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
// package org.allbinary.game.input

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const InputProcessor = @import("org/allbinary/game/input/InputProcessor.zig").InputProcessor;

pub const InputProcessorFactory = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.game.input.InputProcessorFactory";
    inputProcessor: ?*InputProcessor = null,
    var instance: ?*InputProcessorFactory = null;

    // Static fields with runtime initializers: call staticInit once at startup
    pub fn staticInit() void {
        instance = InputProcessorFactory.create();
    }

    var jclinit_done: bool = false;
    pub fn jclinit() void {
        if (jclinit_done) return;
        jclinit_done = true;
        staticInit();
    }

    fn initFields(this: *Self) void {
        this.inputProcessor = InputProcessor.create();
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
    

    pub fn getInstance() ?*InputProcessorFactory {
        Self.jclinit();
        return Inheritance.upcast(?*InputProcessorFactory, Inheritance.upcast(?*InputProcessorFactory, InputProcessorFactory.instance));
    }
    

    pub fn getInputProcessor(self: *Self) ?*InputProcessor {
        return Inheritance.upcast(?*InputProcessor, self.inputProcessor);
    }
};

