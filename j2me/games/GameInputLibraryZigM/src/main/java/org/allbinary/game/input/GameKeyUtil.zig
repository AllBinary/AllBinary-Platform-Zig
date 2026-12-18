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

pub const GameKeyUtil = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.game.input.GameKeyUtil";
    pub const java_virtual = true;
    jdynamic: ?Object = null,
    var instance: ?*GameKeyUtil = null;

    // Static fields with runtime initializers: call staticInit once at startup
    pub fn staticInit() void {
        instance = GameKeyUtil.create();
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
    }
    

    pub fn isDirectionKey(self: *Self, key: i32) bool {
        _ = &self;
        if (key == (jclinit_N65697: { Inheritance.clinit(Canvas); break :jclinit_N65697 Inheritance.Declaring(Canvas, "UP").UP; }) or key == (jclinit_N65726: { Inheritance.clinit(Canvas); break :jclinit_N65726 Inheritance.Declaring(Canvas, "DOWN").DOWN; }) or key == (jclinit_N65756: { Inheritance.clinit(Canvas); break :jclinit_N65756 Inheritance.Declaring(Canvas, "LEFT").LEFT; }) or key == (jclinit_N65786: { Inheritance.clinit(Canvas); break :jclinit_N65786 Inheritance.Declaring(Canvas, "RIGHT").RIGHT; })) {
            return true;
        } else {
            return false;
        }
    }
    

    pub fn getInstance() ?*GameKeyUtil {
        Self.jclinit();
        return Inheritance.upcast(?*GameKeyUtil, Inheritance.upcast(?*GameKeyUtil, GameKeyUtil.instance));
    }
};

