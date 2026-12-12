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
const StringMaker = @import("org/allbinary/logic/string/StringMaker.zig").StringMaker;
const StringUtil = @import("org/allbinary/logic/string/StringUtil.zig").StringUtil;
const Input = @import("org/allbinary/game/input/Input.zig").Input;

pub const GameKey = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.game.input.GameKey";
    base: Input = undefined,
    pub var NULL_GAME_KEY: ?*GameKey = null;

    // Static fields with runtime initializers: call staticInit once at startup
    pub fn staticInit() void {
        NULL_GAME_KEY = Inheritance.callStatic(GameKey, "create2", .{ -1, Inheritance.fieldPointer(StringUtil.getInstance().?, "NULL_STRING").* });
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
        Inheritance.clinit(Input);
        staticInit();
    }
    

    pub fn create2(key: i32, name: ?*String) *Self {
        Self.jclinit();
        const this = allocator.create(Self) catch unreachable;
        this.* = .{};
        Inheritance.setDynamic(this);
        this.jinit2(key, name);
        return this;
    }

    pub fn jinit2(this: *Self, key: i32, name: ?*String) void {
        _ = &this;
        Inheritance.construct(&this.base, "create2", .{ key, name });
        Inheritance.bindOverrides(this);
    }
    

    pub fn toString(self: *Self) ?*String {
        return Inheritance.upcast(?*String, Object.toString(Object.of(Inheritance.call(Inheritance.call(StringMaker.create(), "append", .{ String.literal("GameKey ") }).?, "append", .{ String.valueOf(&self.base) }))));
    }
};

