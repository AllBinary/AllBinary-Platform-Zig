// Generated Code Do Not Modify
// package org.allbinary.game.input

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const Canvas = @import("javax/microedition/lcdui/Canvas.zig").Canvas;
// const KeyEvent = @import("android/view/KeyEvent.zig").KeyEvent;

pub const AndroidNumberKeyToJ2MECanvasNumberKey = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.game.input.AndroidNumberKeyToJ2MECanvasNumberKey";
    var androidtoJavaMicroEditionKeyMap: []i32 = &.{};

    // Static fields with runtime initializers: call staticInit once at startup
    pub fn staticInit() void {
        androidtoJavaMicroEditionKeyMap = array_N65651: { const array_N65651_array = allocator.alloc(i32, @intCast(17)) catch unreachable; @memset(array_N65651_array, 0); break :array_N65651 array_N65651_array; };
    }

    var jclinit_done: bool = false;
    pub fn jclinit() void {
        if (jclinit_done) return;
        jclinit_done = true;
        staticInit();
    }
    

    pub fn init() void {
        Self.jclinit();
        AndroidNumberKeyToJ2MECanvasNumberKey.androidtoJavaMicroEditionKeyMap[@intCast(Inheritance.Declaring(KeyEvent, "KEYCODE_0").KEYCODE_0)] = Inheritance.upcast(@TypeOf(AndroidNumberKeyToJ2MECanvasNumberKey.androidtoJavaMicroEditionKeyMap[@intCast(Inheritance.Declaring(KeyEvent, "KEYCODE_0").KEYCODE_0)]), (jclinit_N65737: { Inheritance.clinit(Canvas); break :jclinit_N65737 Inheritance.Declaring(Canvas, "KEY_NUM0").KEY_NUM0; }));
        AndroidNumberKeyToJ2MECanvasNumberKey.androidtoJavaMicroEditionKeyMap[@intCast(Inheritance.Declaring(KeyEvent, "KEYCODE_1").KEYCODE_1)] = Inheritance.upcast(@TypeOf(AndroidNumberKeyToJ2MECanvasNumberKey.androidtoJavaMicroEditionKeyMap[@intCast(Inheritance.Declaring(KeyEvent, "KEYCODE_1").KEYCODE_1)]), (jclinit_N65798: { Inheritance.clinit(Canvas); break :jclinit_N65798 Inheritance.Declaring(Canvas, "KEY_NUM1").KEY_NUM1; }));
        AndroidNumberKeyToJ2MECanvasNumberKey.androidtoJavaMicroEditionKeyMap[@intCast(Inheritance.Declaring(KeyEvent, "KEYCODE_2").KEYCODE_2)] = Inheritance.upcast(@TypeOf(AndroidNumberKeyToJ2MECanvasNumberKey.androidtoJavaMicroEditionKeyMap[@intCast(Inheritance.Declaring(KeyEvent, "KEYCODE_2").KEYCODE_2)]), (jclinit_N65859: { Inheritance.clinit(Canvas); break :jclinit_N65859 Inheritance.Declaring(Canvas, "KEY_NUM2").KEY_NUM2; }));
        AndroidNumberKeyToJ2MECanvasNumberKey.androidtoJavaMicroEditionKeyMap[@intCast(Inheritance.Declaring(KeyEvent, "KEYCODE_3").KEYCODE_3)] = Inheritance.upcast(@TypeOf(AndroidNumberKeyToJ2MECanvasNumberKey.androidtoJavaMicroEditionKeyMap[@intCast(Inheritance.Declaring(KeyEvent, "KEYCODE_3").KEYCODE_3)]), (jclinit_N65920: { Inheritance.clinit(Canvas); break :jclinit_N65920 Inheritance.Declaring(Canvas, "KEY_NUM3").KEY_NUM3; }));
        AndroidNumberKeyToJ2MECanvasNumberKey.androidtoJavaMicroEditionKeyMap[@intCast(Inheritance.Declaring(KeyEvent, "KEYCODE_4").KEYCODE_4)] = Inheritance.upcast(@TypeOf(AndroidNumberKeyToJ2MECanvasNumberKey.androidtoJavaMicroEditionKeyMap[@intCast(Inheritance.Declaring(KeyEvent, "KEYCODE_4").KEYCODE_4)]), (jclinit_N65981: { Inheritance.clinit(Canvas); break :jclinit_N65981 Inheritance.Declaring(Canvas, "KEY_NUM4").KEY_NUM4; }));
        AndroidNumberKeyToJ2MECanvasNumberKey.androidtoJavaMicroEditionKeyMap[@intCast(Inheritance.Declaring(KeyEvent, "KEYCODE_5").KEYCODE_5)] = Inheritance.upcast(@TypeOf(AndroidNumberKeyToJ2MECanvasNumberKey.androidtoJavaMicroEditionKeyMap[@intCast(Inheritance.Declaring(KeyEvent, "KEYCODE_5").KEYCODE_5)]), (jclinit_N66042: { Inheritance.clinit(Canvas); break :jclinit_N66042 Inheritance.Declaring(Canvas, "KEY_NUM5").KEY_NUM5; }));
        AndroidNumberKeyToJ2MECanvasNumberKey.androidtoJavaMicroEditionKeyMap[@intCast(Inheritance.Declaring(KeyEvent, "KEYCODE_6").KEYCODE_6)] = Inheritance.upcast(@TypeOf(AndroidNumberKeyToJ2MECanvasNumberKey.androidtoJavaMicroEditionKeyMap[@intCast(Inheritance.Declaring(KeyEvent, "KEYCODE_6").KEYCODE_6)]), (jclinit_N66103: { Inheritance.clinit(Canvas); break :jclinit_N66103 Inheritance.Declaring(Canvas, "KEY_NUM6").KEY_NUM6; }));
        AndroidNumberKeyToJ2MECanvasNumberKey.androidtoJavaMicroEditionKeyMap[@intCast(Inheritance.Declaring(KeyEvent, "KEYCODE_7").KEYCODE_7)] = Inheritance.upcast(@TypeOf(AndroidNumberKeyToJ2MECanvasNumberKey.androidtoJavaMicroEditionKeyMap[@intCast(Inheritance.Declaring(KeyEvent, "KEYCODE_7").KEYCODE_7)]), (jclinit_N66164: { Inheritance.clinit(Canvas); break :jclinit_N66164 Inheritance.Declaring(Canvas, "KEY_NUM7").KEY_NUM7; }));
        AndroidNumberKeyToJ2MECanvasNumberKey.androidtoJavaMicroEditionKeyMap[@intCast(Inheritance.Declaring(KeyEvent, "KEYCODE_8").KEYCODE_8)] = Inheritance.upcast(@TypeOf(AndroidNumberKeyToJ2MECanvasNumberKey.androidtoJavaMicroEditionKeyMap[@intCast(Inheritance.Declaring(KeyEvent, "KEYCODE_8").KEYCODE_8)]), (jclinit_N66225: { Inheritance.clinit(Canvas); break :jclinit_N66225 Inheritance.Declaring(Canvas, "KEY_NUM8").KEY_NUM8; }));
        AndroidNumberKeyToJ2MECanvasNumberKey.androidtoJavaMicroEditionKeyMap[@intCast(Inheritance.Declaring(KeyEvent, "KEYCODE_9").KEYCODE_9)] = Inheritance.upcast(@TypeOf(AndroidNumberKeyToJ2MECanvasNumberKey.androidtoJavaMicroEditionKeyMap[@intCast(Inheritance.Declaring(KeyEvent, "KEYCODE_9").KEYCODE_9)]), (jclinit_N66286: { Inheritance.clinit(Canvas); break :jclinit_N66286 Inheritance.Declaring(Canvas, "KEY_NUM9").KEY_NUM9; }));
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
    

    pub fn getKey(key: i32) i32 {
        Self.jclinit();
        if (key < @as(i32, @intCast(AndroidNumberKeyToJ2MECanvasNumberKey.androidtoJavaMicroEditionKeyMap.len))) {
            const value: i32 = AndroidNumberKeyToJ2MECanvasNumberKey.androidtoJavaMicroEditionKeyMap[@intCast(key)];
            if (value != 0) {
                return value;
            }
        }
        return key;
    }
};

