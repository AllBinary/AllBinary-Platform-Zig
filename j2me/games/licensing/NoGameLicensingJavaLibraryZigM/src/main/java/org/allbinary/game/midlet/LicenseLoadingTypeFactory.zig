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
// package org.allbinary.game.midlet

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const LicenseLoadingType = @import("org/allbinary/game/midlet/LicenseLoadingType.zig").LicenseLoadingType;

pub const LicenseLoadingTypeFactory = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.game.midlet.LicenseLoadingTypeFactory";
    pub const java_virtual = true;
    jdynamic: ?Object = null,
    INITIAL_LOADING: ?*LicenseLoadingType = null,
    GAME_START: ?*LicenseLoadingType = null,
    LOGIN: ?*LicenseLoadingType = null,
    OTHER: ?*LicenseLoadingType = null,
    var instance: ?*LicenseLoadingTypeFactory = null;

    // Static fields with runtime initializers: call staticInit once at startup
    pub fn staticInit() void {
        instance = LicenseLoadingTypeFactory.create();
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
        this.INITIAL_LOADING = Inheritance.callStatic(LicenseLoadingType, "create1", .{ String.literal("Initial Loading") });
        this.GAME_START = Inheritance.callStatic(LicenseLoadingType, "create1", .{ String.literal("Game Start") });
        this.LOGIN = Inheritance.callStatic(LicenseLoadingType, "create1", .{ String.literal("Login") });
        this.OTHER = Inheritance.callStatic(LicenseLoadingType, "create1", .{ String.literal("Other/Usually The First Non Demo Level") });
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
    

    pub fn getIntance() ?*LicenseLoadingTypeFactory {
        Self.jclinit();
        return Inheritance.upcast(?*LicenseLoadingTypeFactory, Inheritance.upcast(?*LicenseLoadingTypeFactory, LicenseLoadingTypeFactory.instance));
    }
};

