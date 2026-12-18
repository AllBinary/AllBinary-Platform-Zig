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
// package org.allbinary.game

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const StringUtil = @import("org/allbinary/logic/string/StringUtil.zig").StringUtil;
const GameType = @import("org/allbinary/game/GameType.zig").GameType;

pub const GameTypeFactory = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.game.GameTypeFactory";
    pub const java_virtual = true;
    jdynamic: ?Object = null,
    NULL_GAME_TYPE_ARRAY: []?*GameType = &.{},
    NONE: ?*GameType = null,
    SINGLE_PLAYER: ?*GameType = null,
    MULTI_PLAYER: ?*GameType = null,
    BOT: ?*GameType = null,
    var instance: ?*GameTypeFactory = null;

    // Static fields with runtime initializers: call staticInit once at startup
    pub fn staticInit() void {
        instance = GameTypeFactory.create();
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
        this.NULL_GAME_TYPE_ARRAY = array_N65727: { const array_N65727_array = Inheritance.allocateArray(?*GameType, @intCast(0)) catch unreachable; @memset(array_N65727_array, null); break :array_N65727 array_N65727_array; };
        this.NONE = Inheritance.callStatic(GameType, "create1", .{ Inheritance.fieldPointer(StringUtil.getInstance().?, "NULL_STRING").* });
        this.SINGLE_PLAYER = Inheritance.callStatic(GameType, "create1", .{ String.literal("Single Player") });
        this.MULTI_PLAYER = Inheritance.callStatic(GameType, "create1", .{ String.literal("Multi Player") });
        this.BOT = Inheritance.callStatic(GameType, "create1", .{ String.literal("Artificial Player") });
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
    

    pub fn getInstance() ?*GameTypeFactory {
        Self.jclinit();
        return Inheritance.upcast(?*GameTypeFactory, Inheritance.upcast(?*GameTypeFactory, GameTypeFactory.instance));
    }
};

