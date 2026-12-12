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
const NullUtil = @import("org/allbinary/logic/NullUtil.zig").NullUtil;
const GameKey = @import("org/allbinary/game/input/GameKey.zig").GameKey;
const GameKeyFactory = @import("org/allbinary/game/input/GameKeyFactory.zig").GameKeyFactory;
const InputFactory = @import("org/allbinary/game/input/InputFactory.zig").InputFactory;

pub const GameKeyMappingFactory = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.game.input.GameKeyMappingFactory";
    pub const java_virtual = true;
    jdynamic: ?Object = null,
    intKeyToGameKey: []?*GameKey = &.{},
    var instance: ?Object = null;

    // Static fields with runtime initializers: call staticInit once at startup
    pub fn staticInit() void {
        instance = Inheritance.upcast(?Object, Inheritance.fieldPointer(NullUtil.getInstance().?, "NULL_OBJECT").*);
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
        this.intKeyToGameKey = array_N65844: { const array_N65844_array = Inheritance.allocateArray(?*GameKey, @intCast(Inheritance.fieldPointer(InputFactory.getInstance().?, "MAX").*)) catch unreachable; @memset(array_N65844_array, null); break :array_N65844 array_N65844_array; };
    }
    

    pub fn getInstance() ?*GameKeyMappingFactory {
        Self.jclinit();
        if (Object.same(GameKeyMappingFactory.instance, Inheritance.fieldPointer(NullUtil.getInstance().?, "NULL_OBJECT").*)) {
            GameKeyMappingFactory.instance = Inheritance.upcast(@TypeOf(GameKeyMappingFactory.instance), GameKeyMappingFactory.create());
        }
        return Inheritance.upcast(?*GameKeyMappingFactory, Inheritance.upcast(?*GameKeyMappingFactory, Inheritance.cast(?*GameKeyMappingFactory, GameKeyMappingFactory.instance)));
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
        const gameKeyFactory: ?*GameKeyFactory = Inheritance.upcast(?*GameKeyFactory, GameKeyFactory.getInstance());
        _ = Inheritance.call(this, "setGameKey", .{ Inheritance.fieldPointer(gameKeyFactory.?, "NONE").* });
        _ = Inheritance.call(this, "setGameKey", .{ Inheritance.fieldPointer(gameKeyFactory.?, "UP").* });
        _ = Inheritance.call(this, "setGameKey", .{ Inheritance.fieldPointer(gameKeyFactory.?, "DOWN").* });
        _ = Inheritance.call(this, "setGameKey", .{ Inheritance.fieldPointer(gameKeyFactory.?, "LEFT").* });
        _ = Inheritance.call(this, "setGameKey", .{ Inheritance.fieldPointer(gameKeyFactory.?, "RIGHT").* });
        _ = Inheritance.call(this, "setGameKey", .{ Inheritance.fieldPointer(gameKeyFactory.?, "KEY_POUND").* });
        _ = Inheritance.call(this, "setGameKey", .{ Inheritance.fieldPointer(gameKeyFactory.?, "KEY_STAR").* });
        _ = Inheritance.call(this, "setGameKey", .{ Inheritance.fieldPointer(gameKeyFactory.?, "KEY_NUM0").* });
        _ = Inheritance.call(this, "setGameKey", .{ Inheritance.fieldPointer(gameKeyFactory.?, "KEY_NUM1").* });
        _ = Inheritance.call(this, "setGameKey", .{ Inheritance.fieldPointer(gameKeyFactory.?, "KEY_NUM2").* });
        _ = Inheritance.call(this, "setGameKey", .{ Inheritance.fieldPointer(gameKeyFactory.?, "KEY_NUM3").* });
        _ = Inheritance.call(this, "setGameKey", .{ Inheritance.fieldPointer(gameKeyFactory.?, "KEY_NUM4").* });
        _ = Inheritance.call(this, "setGameKey", .{ Inheritance.fieldPointer(gameKeyFactory.?, "KEY_NUM5").* });
        _ = Inheritance.call(this, "setGameKey", .{ Inheritance.fieldPointer(gameKeyFactory.?, "KEY_NUM6").* });
        _ = Inheritance.call(this, "setGameKey", .{ Inheritance.fieldPointer(gameKeyFactory.?, "KEY_NUM7").* });
        _ = Inheritance.call(this, "setGameKey", .{ Inheritance.fieldPointer(gameKeyFactory.?, "KEY_NUM8").* });
        _ = Inheritance.call(this, "setGameKey", .{ Inheritance.fieldPointer(gameKeyFactory.?, "KEY_NUM9").* });
        _ = Inheritance.call(this, "setGameKey", .{ Inheritance.fieldPointer(gameKeyFactory.?, "GAME_A").* });
        _ = Inheritance.call(this, "setGameKey", .{ Inheritance.fieldPointer(gameKeyFactory.?, "GAME_B").* });
        _ = Inheritance.call(this, "setGameKey", .{ Inheritance.fieldPointer(gameKeyFactory.?, "GAME_C").* });
        _ = Inheritance.call(this, "setGameKey", .{ Inheritance.fieldPointer(gameKeyFactory.?, "GAME_D").* });
        _ = Inheritance.call(this, "setGameKey", .{ Inheritance.fieldPointer(gameKeyFactory.?, "FIRE").* });
        _ = Inheritance.call(this, "setGameKey", .{ Inheritance.fieldPointer(gameKeyFactory.?, "LEVEL_DOWN").* });
        _ = Inheritance.call(this, "setGameKey", .{ Inheritance.fieldPointer(gameKeyFactory.?, "LEVEL_UP").* });
    }
    

    pub fn getGameKey(self: *Self, key: i32) ?*GameKey {
        return Inheritance.upcast(?*GameKey, self.intKeyToGameKey[@intCast(key)]);
    }
    

    pub fn setGameKey(self: *Self, gameKey: ?*GameKey) void {
        self.intKeyToGameKey[@intCast(Inheritance.call(gameKey.?, "getId", .{  }))] = Inheritance.upcast(@TypeOf(self.intKeyToGameKey[@intCast(Inheritance.call(gameKey.?, "getId", .{  }))]), gameKey);
    }
};

