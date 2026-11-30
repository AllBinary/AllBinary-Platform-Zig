// Generated Code Do Not Modify
// package org.allbinary.game.input

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
// const KeyEvent = @import("android/view/KeyEvent.zig").KeyEvent;
const NullUtil = @import("org/allbinary/logic/NullUtil.zig").NullUtil;
const AndroidAPI9KeyFactory = @import("org/allbinary/game/input/AndroidAPI9KeyFactory.zig").AndroidAPI9KeyFactory;
const AndroidGameKey = @import("org/allbinary/game/input/AndroidGameKey.zig").AndroidGameKey;

pub const AndroidAPI12KeyFactory = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.game.input.AndroidAPI12KeyFactory";
    base: AndroidAPI9KeyFactory = undefined,
    var instance12: ?Object = null;

    // Static fields with runtime initializers: call staticInit once at startup
    pub fn staticInit() void {
        instance12 = Inheritance.upcast(?Object, Inheritance.fieldPointer(NullUtil.getInstance().?, "NULL_OBJECT").*);
    }

    var jclinit_done: bool = false;
    pub fn jclinit() void {
        if (jclinit_done) return;
        jclinit_done = true;
        Inheritance.clinit(AndroidAPI9KeyFactory);
        staticInit();
    }
    

    pub fn getAPI12Instance() ?*AndroidAPI12KeyFactory {
        Self.jclinit();
        if (Object.same(AndroidAPI12KeyFactory.instance12, Inheritance.fieldPointer(NullUtil.getInstance().?, "NULL_OBJECT").*)) {
            AndroidAPI12KeyFactory.instance12 = Inheritance.upcast(@TypeOf(AndroidAPI12KeyFactory.instance12), AndroidAPI12KeyFactory.create());
        }
        return Inheritance.upcast(?*AndroidAPI12KeyFactory, Inheritance.upcast(?*AndroidAPI12KeyFactory, Inheritance.cast(?*AndroidAPI12KeyFactory, AndroidAPI12KeyFactory.instance12)));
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
        Inheritance.construct(&this.base, "create", .{});
        Inheritance.fieldPointer(this, "KEYCODE_BUTTON_1").* = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(this, "KEYCODE_BUTTON_1").*), Inheritance.callStatic(AndroidGameKey, "create2", .{ (jclinit_N65895: { Inheritance.clinit(KeyEvent); break :jclinit_N65895 Inheritance.Declaring(KeyEvent, "KEYCODE_BUTTON_1").KEYCODE_BUTTON_1; }), String.literal("BUTTON 1") }));
        Inheritance.fieldPointer(this, "KEYCODE_BUTTON_10").* = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(this, "KEYCODE_BUTTON_10").*), Inheritance.callStatic(AndroidGameKey, "create2", .{ (jclinit_N65954: { Inheritance.clinit(KeyEvent); break :jclinit_N65954 Inheritance.Declaring(KeyEvent, "KEYCODE_BUTTON_10").KEYCODE_BUTTON_10; }), String.literal("BUTTON 10") }));
        Inheritance.fieldPointer(this, "KEYCODE_BUTTON_11").* = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(this, "KEYCODE_BUTTON_11").*), Inheritance.callStatic(AndroidGameKey, "create2", .{ (jclinit_N66009: { Inheritance.clinit(KeyEvent); break :jclinit_N66009 Inheritance.Declaring(KeyEvent, "KEYCODE_BUTTON_11").KEYCODE_BUTTON_11; }), String.literal("BUTTON 11") }));
        Inheritance.fieldPointer(this, "KEYCODE_BUTTON_12").* = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(this, "KEYCODE_BUTTON_12").*), Inheritance.callStatic(AndroidGameKey, "create2", .{ (jclinit_N66064: { Inheritance.clinit(KeyEvent); break :jclinit_N66064 Inheritance.Declaring(KeyEvent, "KEYCODE_BUTTON_12").KEYCODE_BUTTON_12; }), String.literal("BUTTON 12") }));
        Inheritance.fieldPointer(this, "KEYCODE_BUTTON_13").* = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(this, "KEYCODE_BUTTON_13").*), Inheritance.callStatic(AndroidGameKey, "create2", .{ (jclinit_N66119: { Inheritance.clinit(KeyEvent); break :jclinit_N66119 Inheritance.Declaring(KeyEvent, "KEYCODE_BUTTON_13").KEYCODE_BUTTON_13; }), String.literal("BUTTON 13") }));
        Inheritance.fieldPointer(this, "KEYCODE_BUTTON_14").* = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(this, "KEYCODE_BUTTON_14").*), Inheritance.callStatic(AndroidGameKey, "create2", .{ (jclinit_N66174: { Inheritance.clinit(KeyEvent); break :jclinit_N66174 Inheritance.Declaring(KeyEvent, "KEYCODE_BUTTON_14").KEYCODE_BUTTON_14; }), String.literal("BUTTON 14") }));
        Inheritance.fieldPointer(this, "KEYCODE_BUTTON_15").* = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(this, "KEYCODE_BUTTON_15").*), Inheritance.callStatic(AndroidGameKey, "create2", .{ (jclinit_N66229: { Inheritance.clinit(KeyEvent); break :jclinit_N66229 Inheritance.Declaring(KeyEvent, "KEYCODE_BUTTON_15").KEYCODE_BUTTON_15; }), String.literal("BUTTON 15") }));
        Inheritance.fieldPointer(this, "KEYCODE_BUTTON_16").* = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(this, "KEYCODE_BUTTON_16").*), Inheritance.callStatic(AndroidGameKey, "create2", .{ (jclinit_N66284: { Inheritance.clinit(KeyEvent); break :jclinit_N66284 Inheritance.Declaring(KeyEvent, "KEYCODE_BUTTON_16").KEYCODE_BUTTON_16; }), String.literal("BUTTON 16") }));
        Inheritance.fieldPointer(this, "KEYCODE_BUTTON_2").* = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(this, "KEYCODE_BUTTON_2").*), Inheritance.callStatic(AndroidGameKey, "create2", .{ (jclinit_N66339: { Inheritance.clinit(KeyEvent); break :jclinit_N66339 Inheritance.Declaring(KeyEvent, "KEYCODE_BUTTON_2").KEYCODE_BUTTON_2; }), String.literal("BUTTON 2") }));
        Inheritance.fieldPointer(this, "KEYCODE_BUTTON_3").* = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(this, "KEYCODE_BUTTON_3").*), Inheritance.callStatic(AndroidGameKey, "create2", .{ (jclinit_N66394: { Inheritance.clinit(KeyEvent); break :jclinit_N66394 Inheritance.Declaring(KeyEvent, "KEYCODE_BUTTON_3").KEYCODE_BUTTON_3; }), String.literal("BUTTON 3") }));
        Inheritance.fieldPointer(this, "KEYCODE_BUTTON_4").* = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(this, "KEYCODE_BUTTON_4").*), Inheritance.callStatic(AndroidGameKey, "create2", .{ (jclinit_N66449: { Inheritance.clinit(KeyEvent); break :jclinit_N66449 Inheritance.Declaring(KeyEvent, "KEYCODE_BUTTON_4").KEYCODE_BUTTON_4; }), String.literal("BUTTON 4") }));
        Inheritance.fieldPointer(this, "KEYCODE_BUTTON_5").* = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(this, "KEYCODE_BUTTON_5").*), Inheritance.callStatic(AndroidGameKey, "create2", .{ (jclinit_N66504: { Inheritance.clinit(KeyEvent); break :jclinit_N66504 Inheritance.Declaring(KeyEvent, "KEYCODE_BUTTON_5").KEYCODE_BUTTON_5; }), String.literal("BUTTON 5") }));
        Inheritance.fieldPointer(this, "KEYCODE_BUTTON_6").* = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(this, "KEYCODE_BUTTON_6").*), Inheritance.callStatic(AndroidGameKey, "create2", .{ (jclinit_N66559: { Inheritance.clinit(KeyEvent); break :jclinit_N66559 Inheritance.Declaring(KeyEvent, "KEYCODE_BUTTON_6").KEYCODE_BUTTON_6; }), String.literal("BUTTON 6") }));
        Inheritance.fieldPointer(this, "KEYCODE_BUTTON_7").* = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(this, "KEYCODE_BUTTON_7").*), Inheritance.callStatic(AndroidGameKey, "create2", .{ (jclinit_N66614: { Inheritance.clinit(KeyEvent); break :jclinit_N66614 Inheritance.Declaring(KeyEvent, "KEYCODE_BUTTON_7").KEYCODE_BUTTON_7; }), String.literal("BUTTON 7") }));
        Inheritance.fieldPointer(this, "KEYCODE_BUTTON_8").* = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(this, "KEYCODE_BUTTON_8").*), Inheritance.callStatic(AndroidGameKey, "create2", .{ (jclinit_N66669: { Inheritance.clinit(KeyEvent); break :jclinit_N66669 Inheritance.Declaring(KeyEvent, "KEYCODE_BUTTON_8").KEYCODE_BUTTON_8; }), String.literal("BUTTON 8") }));
        Inheritance.fieldPointer(this, "KEYCODE_BUTTON_9").* = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(this, "KEYCODE_BUTTON_9").*), Inheritance.callStatic(AndroidGameKey, "create2", .{ (jclinit_N66724: { Inheritance.clinit(KeyEvent); break :jclinit_N66724 Inheritance.Declaring(KeyEvent, "KEYCODE_BUTTON_9").KEYCODE_BUTTON_9; }), String.literal("BUTTON 9") }));
        Inheritance.bindOverrides(this);
    }
};

