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
// package org.allbinary.canvas

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const BaseGameStatistics = @import("org/allbinary/canvas/BaseGameStatistics.zig").BaseGameStatistics;
const RuntimeException = @import("java/lang/RuntimeException.zig").RuntimeException;

//NoPlatform
pub const GameStatisticsFactory = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.canvas.GameStatisticsFactory";
    base: BaseGameStatistics = undefined,
    var instance: ?*GameStatisticsFactory = null;

    // Static fields with runtime initializers: call staticInit once at startup
    pub fn staticInit() void {
        instance = GameStatisticsFactory.create();
    }

    var jclinit_done: bool = false;
    pub fn jclinit() void {
        if (jclinit_done) return;
        jclinit_done = true;
        Inheritance.clinit(BaseGameStatistics);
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
        Inheritance.construct(&this.base, "create", .{});
        Inheritance.bindOverrides(this);
    }
    

    pub fn getInstance() ?*GameStatisticsFactory {
        Self.jclinit();
        return Inheritance.upcast(?*GameStatisticsFactory, Inheritance.upcast(?*GameStatisticsFactory, GameStatisticsFactory.instance));
    }
    

    pub fn add(self: *Self, string: ?*String) void {
        _ = string;
        _ = &self;
    }
    

    pub fn toString(self: *Self) ?*String {
        _ = &self;
        std.debug.panic("{any}", .{error.RuntimeException});
    }
};

