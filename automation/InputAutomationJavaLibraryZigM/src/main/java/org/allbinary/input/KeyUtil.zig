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
// package org.allbinary.input

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const KeyEvent = @import("java/awt/event/KeyEvent.zig").KeyEvent;

pub const KeyUtil = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.input.KeyUtil";
    

    pub fn create() *Self {
        const this = allocator.create(Self) catch unreachable;
        this.* = .{};
        Inheritance.setDynamic(this);
        this.jinit();
        return this;
    }

    pub fn jinit(this: *Self) void {
        _ = &this;
    }
    

    pub fn isNormallyDisplayed(keyCode: i32) bool {
        switch (keyCode) {
            Inheritance.Declaring(KeyEvent, "VK_SPACE").VK_SPACE, Inheritance.Declaring(KeyEvent, "VK_COMMA").VK_COMMA, Inheritance.Declaring(KeyEvent, "VK_MINUS").VK_MINUS, Inheritance.Declaring(KeyEvent, "VK_PERIOD").VK_PERIOD, Inheritance.Declaring(KeyEvent, "VK_SLASH").VK_SLASH, Inheritance.Declaring(KeyEvent, "VK_0").VK_0, Inheritance.Declaring(KeyEvent, "VK_1").VK_1, Inheritance.Declaring(KeyEvent, "VK_2").VK_2, Inheritance.Declaring(KeyEvent, "VK_3").VK_3, Inheritance.Declaring(KeyEvent, "VK_4").VK_4, Inheritance.Declaring(KeyEvent, "VK_5").VK_5, Inheritance.Declaring(KeyEvent, "VK_6").VK_6, Inheritance.Declaring(KeyEvent, "VK_7").VK_7, Inheritance.Declaring(KeyEvent, "VK_8").VK_8, Inheritance.Declaring(KeyEvent, "VK_9").VK_9, Inheritance.Declaring(KeyEvent, "VK_SEMICOLON").VK_SEMICOLON, Inheritance.Declaring(KeyEvent, "VK_EQUALS").VK_EQUALS, Inheritance.Declaring(KeyEvent, "VK_A").VK_A, Inheritance.Declaring(KeyEvent, "VK_B").VK_B, Inheritance.Declaring(KeyEvent, "VK_C").VK_C, Inheritance.Declaring(KeyEvent, "VK_D").VK_D, Inheritance.Declaring(KeyEvent, "VK_E").VK_E, Inheritance.Declaring(KeyEvent, "VK_F").VK_F, Inheritance.Declaring(KeyEvent, "VK_G").VK_G, Inheritance.Declaring(KeyEvent, "VK_H").VK_H, Inheritance.Declaring(KeyEvent, "VK_I").VK_I, Inheritance.Declaring(KeyEvent, "VK_J").VK_J, Inheritance.Declaring(KeyEvent, "VK_K").VK_K, Inheritance.Declaring(KeyEvent, "VK_L").VK_L, Inheritance.Declaring(KeyEvent, "VK_M").VK_M, Inheritance.Declaring(KeyEvent, "VK_N").VK_N, Inheritance.Declaring(KeyEvent, "VK_O").VK_O, Inheritance.Declaring(KeyEvent, "VK_P").VK_P, Inheritance.Declaring(KeyEvent, "VK_Q").VK_Q, Inheritance.Declaring(KeyEvent, "VK_R").VK_R, Inheritance.Declaring(KeyEvent, "VK_S").VK_S, Inheritance.Declaring(KeyEvent, "VK_T").VK_T, Inheritance.Declaring(KeyEvent, "VK_U").VK_U, Inheritance.Declaring(KeyEvent, "VK_V").VK_V, Inheritance.Declaring(KeyEvent, "VK_W").VK_W, Inheritance.Declaring(KeyEvent, "VK_X").VK_X, Inheritance.Declaring(KeyEvent, "VK_Y").VK_Y, Inheritance.Declaring(KeyEvent, "VK_Z").VK_Z, Inheritance.Declaring(KeyEvent, "VK_OPEN_BRACKET").VK_OPEN_BRACKET, Inheritance.Declaring(KeyEvent, "VK_BACK_SLASH").VK_BACK_SLASH, Inheritance.Declaring(KeyEvent, "VK_CLOSE_BRACKET").VK_CLOSE_BRACKET, Inheritance.Declaring(KeyEvent, "VK_NUMPAD0").VK_NUMPAD0, Inheritance.Declaring(KeyEvent, "VK_NUMPAD1").VK_NUMPAD1, Inheritance.Declaring(KeyEvent, "VK_NUMPAD2").VK_NUMPAD2, Inheritance.Declaring(KeyEvent, "VK_NUMPAD3").VK_NUMPAD3, Inheritance.Declaring(KeyEvent, "VK_NUMPAD4").VK_NUMPAD4, Inheritance.Declaring(KeyEvent, "VK_NUMPAD5").VK_NUMPAD5, Inheritance.Declaring(KeyEvent, "VK_NUMPAD6").VK_NUMPAD6, Inheritance.Declaring(KeyEvent, "VK_NUMPAD7").VK_NUMPAD7, Inheritance.Declaring(KeyEvent, "VK_NUMPAD8").VK_NUMPAD8, Inheritance.Declaring(KeyEvent, "VK_NUMPAD9").VK_NUMPAD9, Inheritance.Declaring(KeyEvent, "VK_MULTIPLY").VK_MULTIPLY, Inheritance.Declaring(KeyEvent, "VK_ADD").VK_ADD, Inheritance.Declaring(KeyEvent, "VK_SEPARATER").VK_SEPARATER, Inheritance.Declaring(KeyEvent, "VK_SUBTRACT").VK_SUBTRACT, Inheritance.Declaring(KeyEvent, "VK_DECIMAL").VK_DECIMAL, Inheritance.Declaring(KeyEvent, "VK_DIVIDE").VK_DIVIDE => {
                return true;
            },
            else => {
                return false;
            },
        }
    }
};

