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
// package org.allbinary.game.configuration.feature

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const Feature = @import("org/allbinary/game/configuration/feature/Feature.zig").Feature;

pub const MainFeatureFactory = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.game.configuration.feature.MainFeatureFactory";
    pub const java_virtual = true;
    jdynamic: ?Object = null,
    FULL_SCREEN: ?*Feature = null,
    TITLE_BAR: ?*Feature = null,
    STATIC: ?*Feature = null,
    LOAD_ONDEMAND: ?*Feature = null,
    LOAD_ALL: ?*Feature = null,
    var instance: ?*MainFeatureFactory = null;

    // Static fields with runtime initializers: call staticInit once at startup
    pub fn staticInit() void {
        instance = MainFeatureFactory.create();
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
        this.FULL_SCREEN = Inheritance.callStatic(Feature, "create1", .{ String.literal("Full Screen") });
        this.TITLE_BAR = Inheritance.callStatic(Feature, "create1", .{ String.literal("Title Bar") });
        this.STATIC = Inheritance.callStatic(Feature, "create1", .{ String.literal("Static Dependent Feature") });
        this.LOAD_ONDEMAND = Inheritance.callStatic(Feature, "create1", .{ String.literal("Load OnDemand") });
        this.LOAD_ALL = Inheritance.callStatic(Feature, "create1", .{ String.literal("Load All") });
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
    

    pub fn getInstance() ?*MainFeatureFactory {
        Self.jclinit();
        return Inheritance.upcast(?*MainFeatureFactory, Inheritance.upcast(?*MainFeatureFactory, MainFeatureFactory.instance));
    }
};

