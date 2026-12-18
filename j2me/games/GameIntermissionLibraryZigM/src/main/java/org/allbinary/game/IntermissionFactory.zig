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
const GameState = @import("org/allbinary/game/state/GameState.zig").GameState;
const GameStateFactory = @import("org/allbinary/game/state/GameStateFactory.zig").GameStateFactory;

pub const IntermissionFactory = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.game.IntermissionFactory";
    pub const java_virtual = true;
    jdynamic: ?Object = null,
    START_LEVEL_INTERMISSION_GAME_STATE: ?*GameState = null,
    WAIT_LEVEL_INTERMISSION_GAME_STATE: ?*GameState = null,
    SHOW_RESULTS_LEVEL_INTERMISSION_GAME_STATE: ?*GameState = null,
    SHOW_HIGH_SCORE_LEVEL_INTERMISSION_GAME_STATE: ?*GameState = null,
    var instance: ?*IntermissionFactory = null;

    // Static fields with runtime initializers: call staticInit once at startup
    pub fn staticInit() void {
        instance = IntermissionFactory.create();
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
        this.START_LEVEL_INTERMISSION_GAME_STATE = Inheritance.upcast(?*GameState, Inheritance.call(GameStateFactory.getInstance().?, "createGameState", .{ String.literal("START_LEVEL_INTERMISSION_GAME_STATE") }));
        this.WAIT_LEVEL_INTERMISSION_GAME_STATE = Inheritance.upcast(?*GameState, Inheritance.call(GameStateFactory.getInstance().?, "createGameState", .{ String.literal("WAIT_LEVEL_INTERMISSION_GAME_STATE") }));
        this.SHOW_RESULTS_LEVEL_INTERMISSION_GAME_STATE = Inheritance.upcast(?*GameState, Inheritance.call(GameStateFactory.getInstance().?, "createGameState", .{ String.literal("SHOW_RESULTS_LEVEL_INTERMISSION_GAME_STATE") }));
        this.SHOW_HIGH_SCORE_LEVEL_INTERMISSION_GAME_STATE = Inheritance.upcast(?*GameState, Inheritance.call(GameStateFactory.getInstance().?, "createGameState", .{ String.literal("SHOW_HIGH_SCORE_LEVEL_INTERMISSION_GAME_STATE") }));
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
    

    pub fn getInstance() ?*IntermissionFactory {
        Self.jclinit();
        return Inheritance.upcast(?*IntermissionFactory, Inheritance.upcast(?*IntermissionFactory, IntermissionFactory.instance));
    }
};

