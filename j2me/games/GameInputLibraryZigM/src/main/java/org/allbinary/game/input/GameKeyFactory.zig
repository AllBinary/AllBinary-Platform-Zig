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
const Canvas = @import("javax/microedition/lcdui/Canvas.zig").Canvas;
const NullUtil = @import("org/allbinary/logic/NullUtil.zig").NullUtil;
const CommonPhoneStrings = @import("org/allbinary/string/CommonPhoneStrings.zig").CommonPhoneStrings;
const GameKey = @import("org/allbinary/game/input/GameKey.zig").GameKey;
const InputFactory = @import("org/allbinary/game/input/InputFactory.zig").InputFactory;

pub const GameKeyFactory = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.game.input.GameKeyFactory";
    pub const java_virtual = true;
    jdynamic: ?Object = null,
    NONE: ?*GameKey = null,
    UP: ?*GameKey = null,
    DOWN: ?*GameKey = null,
    LEFT: ?*GameKey = null,
    RIGHT: ?*GameKey = null,
    KEY_POUND: ?*GameKey = null,
    KEY_STAR: ?*GameKey = null,
    KEY_NUM0: ?*GameKey = null,
    KEY_NUM1: ?*GameKey = null,
    KEY_NUM2: ?*GameKey = null,
    KEY_NUM3: ?*GameKey = null,
    KEY_NUM4: ?*GameKey = null,
    KEY_NUM5: ?*GameKey = null,
    KEY_NUM6: ?*GameKey = null,
    KEY_NUM7: ?*GameKey = null,
    KEY_NUM8: ?*GameKey = null,
    KEY_NUM9: ?*GameKey = null,
    GAME_A: ?*GameKey = null,
    GAME_B: ?*GameKey = null,
    GAME_C: ?*GameKey = null,
    GAME_D: ?*GameKey = null,
    FIRE: ?*GameKey = null,
    LEVEL_DOWN: ?*GameKey = null,
    LEVEL_UP: ?*GameKey = null,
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
        this.NONE = Inheritance.callStatic(GameKey, "create2", .{ Inheritance.arithmetic(.subtract, Inheritance.fieldPointer(InputFactory.getInstance().?, "MAX").*, 1), String.literal("None") });
        this.UP = Inheritance.callStatic(GameKey, "create2", .{ (jclinit_N65993: { Inheritance.clinit(Canvas); break :jclinit_N65993 Inheritance.Declaring(Canvas, "UP").UP; }), CommonPhoneStrings.getInstance().?.UP });
        this.DOWN = Inheritance.callStatic(GameKey, "create2", .{ (jclinit_N66082: { Inheritance.clinit(Canvas); break :jclinit_N66082 Inheritance.Declaring(Canvas, "DOWN").DOWN; }), CommonPhoneStrings.getInstance().?.DOWN });
        this.LEFT = Inheritance.callStatic(GameKey, "create2", .{ (jclinit_N66171: { Inheritance.clinit(Canvas); break :jclinit_N66171 Inheritance.Declaring(Canvas, "LEFT").LEFT; }), CommonPhoneStrings.getInstance().?.LEFT });
        this.RIGHT = Inheritance.callStatic(GameKey, "create2", .{ (jclinit_N66260: { Inheritance.clinit(Canvas); break :jclinit_N66260 Inheritance.Declaring(Canvas, "RIGHT").RIGHT; }), CommonPhoneStrings.getInstance().?.RIGHT });
        this.KEY_POUND = Inheritance.callStatic(GameKey, "create2", .{ (jclinit_N66349: { Inheritance.clinit(Canvas); break :jclinit_N66349 Inheritance.Declaring(Canvas, "KEY_POUND").KEY_POUND; }), String.literal("POUND") });
        this.KEY_STAR = Inheritance.callStatic(GameKey, "create2", .{ (jclinit_N66418: { Inheritance.clinit(Canvas); break :jclinit_N66418 Inheritance.Declaring(Canvas, "KEY_STAR").KEY_STAR; }), String.literal("STAR") });
        this.KEY_NUM0 = Inheritance.callStatic(GameKey, "create2", .{ (jclinit_N66487: { Inheritance.clinit(Canvas); break :jclinit_N66487 Inheritance.Declaring(Canvas, "KEY_NUM0").KEY_NUM0; }), Inheritance.fieldPointer(CommonPhoneStrings.getInstance().?, "ZERO").* });
        this.KEY_NUM1 = Inheritance.callStatic(GameKey, "create2", .{ (jclinit_N66576: { Inheritance.clinit(Canvas); break :jclinit_N66576 Inheritance.Declaring(Canvas, "KEY_NUM1").KEY_NUM1; }), Inheritance.fieldPointer(CommonPhoneStrings.getInstance().?, "ONE").* });
        this.KEY_NUM2 = Inheritance.callStatic(GameKey, "create2", .{ (jclinit_N66665: { Inheritance.clinit(Canvas); break :jclinit_N66665 Inheritance.Declaring(Canvas, "KEY_NUM2").KEY_NUM2; }), Inheritance.fieldPointer(CommonPhoneStrings.getInstance().?, "TWO").* });
        this.KEY_NUM3 = Inheritance.callStatic(GameKey, "create2", .{ (jclinit_N66754: { Inheritance.clinit(Canvas); break :jclinit_N66754 Inheritance.Declaring(Canvas, "KEY_NUM3").KEY_NUM3; }), Inheritance.fieldPointer(CommonPhoneStrings.getInstance().?, "THREE").* });
        this.KEY_NUM4 = Inheritance.callStatic(GameKey, "create2", .{ (jclinit_N66843: { Inheritance.clinit(Canvas); break :jclinit_N66843 Inheritance.Declaring(Canvas, "KEY_NUM4").KEY_NUM4; }), Inheritance.fieldPointer(CommonPhoneStrings.getInstance().?, "FOUR").* });
        this.KEY_NUM5 = Inheritance.callStatic(GameKey, "create2", .{ (jclinit_N66932: { Inheritance.clinit(Canvas); break :jclinit_N66932 Inheritance.Declaring(Canvas, "KEY_NUM5").KEY_NUM5; }), Inheritance.fieldPointer(CommonPhoneStrings.getInstance().?, "FIVE").* });
        this.KEY_NUM6 = Inheritance.callStatic(GameKey, "create2", .{ (jclinit_N67021: { Inheritance.clinit(Canvas); break :jclinit_N67021 Inheritance.Declaring(Canvas, "KEY_NUM6").KEY_NUM6; }), Inheritance.fieldPointer(CommonPhoneStrings.getInstance().?, "SIX").* });
        this.KEY_NUM7 = Inheritance.callStatic(GameKey, "create2", .{ (jclinit_N67110: { Inheritance.clinit(Canvas); break :jclinit_N67110 Inheritance.Declaring(Canvas, "KEY_NUM7").KEY_NUM7; }), Inheritance.fieldPointer(CommonPhoneStrings.getInstance().?, "SEVEN").* });
        this.KEY_NUM8 = Inheritance.callStatic(GameKey, "create2", .{ (jclinit_N67199: { Inheritance.clinit(Canvas); break :jclinit_N67199 Inheritance.Declaring(Canvas, "KEY_NUM8").KEY_NUM8; }), Inheritance.fieldPointer(CommonPhoneStrings.getInstance().?, "EIGHT").* });
        this.KEY_NUM9 = Inheritance.callStatic(GameKey, "create2", .{ (jclinit_N67288: { Inheritance.clinit(Canvas); break :jclinit_N67288 Inheritance.Declaring(Canvas, "KEY_NUM9").KEY_NUM9; }), Inheritance.fieldPointer(CommonPhoneStrings.getInstance().?, "NINE").* });
        this.GAME_A = Inheritance.callStatic(GameKey, "create2", .{ (jclinit_N67377: { Inheritance.clinit(Canvas); break :jclinit_N67377 Inheritance.Declaring(Canvas, "GAME_A").GAME_A; }), String.literal("Game A") });
        this.GAME_B = Inheritance.callStatic(GameKey, "create2", .{ (jclinit_N67446: { Inheritance.clinit(Canvas); break :jclinit_N67446 Inheritance.Declaring(Canvas, "GAME_B").GAME_B; }), String.literal("Game B") });
        this.GAME_C = Inheritance.callStatic(GameKey, "create2", .{ (jclinit_N67515: { Inheritance.clinit(Canvas); break :jclinit_N67515 Inheritance.Declaring(Canvas, "GAME_C").GAME_C; }), String.literal("Game C") });
        this.GAME_D = Inheritance.callStatic(GameKey, "create2", .{ (jclinit_N67584: { Inheritance.clinit(Canvas); break :jclinit_N67584 Inheritance.Declaring(Canvas, "GAME_D").GAME_D; }), String.literal("Game D") });
        this.FIRE = Inheritance.callStatic(GameKey, "create2", .{ (jclinit_N67653: { Inheritance.clinit(Canvas); break :jclinit_N67653 Inheritance.Declaring(Canvas, "FIRE").FIRE; }), CommonPhoneStrings.getInstance().?.FIRE });
        this.LEVEL_DOWN = Inheritance.callStatic(GameKey, "create2", .{ (jclinit_N67746: { Inheritance.clinit(Canvas); break :jclinit_N67746 Inheritance.Declaring(Canvas, "KEY_NUM9").KEY_NUM9; }) + 1, String.literal("Cheat Level Up") });
        this.LEVEL_UP = Inheritance.callStatic(GameKey, "create2", .{ (jclinit_N67820: { Inheritance.clinit(Canvas); break :jclinit_N67820 Inheritance.Declaring(Canvas, "KEY_NUM9").KEY_NUM9; }) + 2, String.literal("Cheat Level Down") });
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
    

    pub fn getInstance() ?*GameKeyFactory {
        Self.jclinit();
        if (Object.same(GameKeyFactory.instance, Inheritance.fieldPointer(NullUtil.getInstance().?, "NULL_OBJECT").*)) {
            GameKeyFactory.instance = Inheritance.upcast(@TypeOf(GameKeyFactory.instance), GameKeyFactory.create());
        }
        return Inheritance.upcast(?*GameKeyFactory, Inheritance.upcast(?*GameKeyFactory, Inheritance.cast(?*GameKeyFactory, GameKeyFactory.instance)));
    }
};

