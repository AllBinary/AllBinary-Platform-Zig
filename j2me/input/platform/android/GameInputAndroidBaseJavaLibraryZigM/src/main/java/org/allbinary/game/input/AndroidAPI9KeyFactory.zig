// Generated Code Do Not Modify
// package org.allbinary.game.input

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
// const KeyEvent = @import("android/view/KeyEvent.zig").KeyEvent;
const NullUtil = @import("org/allbinary/logic/NullUtil.zig").NullUtil;
const AndroidGameKey = @import("org/allbinary/game/input/AndroidGameKey.zig").AndroidGameKey;
const AndroidKeyFactory = @import("org/allbinary/game/input/AndroidKeyFactory.zig").AndroidKeyFactory;

pub const AndroidAPI9KeyFactory = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.game.input.AndroidAPI9KeyFactory";
    base: AndroidKeyFactory = undefined,
    var instance: ?Object = null;

    // Static fields with runtime initializers: call staticInit once at startup
    pub fn staticInit() void {
        instance = Inheritance.upcast(?Object, Inheritance.fieldPointer(NullUtil.getInstance().?, "NULL_OBJECT").*);
    }

    var jclinit_done: bool = false;
    pub fn jclinit() void {
        if (jclinit_done) return;
        jclinit_done = true;
        Inheritance.clinit(AndroidKeyFactory);
        staticInit();
    }
    

    pub fn getInstance() ?*AndroidAPI9KeyFactory {
        Self.jclinit();
        if (Object.same(AndroidAPI9KeyFactory.instance, Inheritance.fieldPointer(NullUtil.getInstance().?, "NULL_OBJECT").*)) {
            AndroidAPI9KeyFactory.instance = Inheritance.upcast(@TypeOf(AndroidAPI9KeyFactory.instance), AndroidAPI9KeyFactory.create());
        }
        return Inheritance.upcast(?*AndroidAPI9KeyFactory, Inheritance.upcast(?*AndroidAPI9KeyFactory, Inheritance.cast(?*AndroidAPI9KeyFactory, AndroidAPI9KeyFactory.instance)));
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
        Inheritance.fieldPointer(this, "KEYCODE_BUTTON_L1").* = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(this, "KEYCODE_BUTTON_L1").*), Inheritance.callStatic(AndroidGameKey, "create2", .{ (jclinit_N65895: { Inheritance.clinit(KeyEvent); break :jclinit_N65895 Inheritance.Declaring(KeyEvent, "KEYCODE_BUTTON_L1").KEYCODE_BUTTON_L1; }), String.literal("BUTTON L1") }));
        Inheritance.fieldPointer(this, "KEYCODE_BUTTON_R1").* = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(this, "KEYCODE_BUTTON_R1").*), Inheritance.callStatic(AndroidGameKey, "create2", .{ (jclinit_N65954: { Inheritance.clinit(KeyEvent); break :jclinit_N65954 Inheritance.Declaring(KeyEvent, "KEYCODE_BUTTON_R1").KEYCODE_BUTTON_R1; }), String.literal("BUTTON R1") }));
        Inheritance.fieldPointer(this, "KEYCODE_BUTTON_THUMBR").* = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(this, "KEYCODE_BUTTON_THUMBR").*), Inheritance.callStatic(AndroidGameKey, "create2", .{ (jclinit_N66009: { Inheritance.clinit(KeyEvent); break :jclinit_N66009 Inheritance.Declaring(KeyEvent, "KEYCODE_BUTTON_THUMBR").KEYCODE_BUTTON_THUMBR; }), String.literal("BUTTON THUMBR") }));
        Inheritance.fieldPointer(this, "KEYCODE_BUTTON_THUMBL").* = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(this, "KEYCODE_BUTTON_THUMBL").*), Inheritance.callStatic(AndroidGameKey, "create2", .{ (jclinit_N66064: { Inheritance.clinit(KeyEvent); break :jclinit_N66064 Inheritance.Declaring(KeyEvent, "KEYCODE_BUTTON_THUMBL").KEYCODE_BUTTON_THUMBL; }), String.literal("BUTTON THUMBL") }));
        Inheritance.fieldPointer(this, "KEYCODE_BUTTON_START").* = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(this, "KEYCODE_BUTTON_START").*), Inheritance.callStatic(AndroidGameKey, "create2", .{ (jclinit_N66119: { Inheritance.clinit(KeyEvent); break :jclinit_N66119 Inheritance.Declaring(KeyEvent, "KEYCODE_BUTTON_START").KEYCODE_BUTTON_START; }), String.literal("BUTTON START") }));
        Inheritance.fieldPointer(this, "KEYCODE_BUTTON_MODE").* = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(this, "KEYCODE_BUTTON_MODE").*), Inheritance.callStatic(AndroidGameKey, "create2", .{ (jclinit_N66174: { Inheritance.clinit(KeyEvent); break :jclinit_N66174 Inheritance.Declaring(KeyEvent, "KEYCODE_BUTTON_MODE").KEYCODE_BUTTON_MODE; }), String.literal("BUTTON MODE") }));
        Inheritance.fieldPointer(this, "KEYCODE_BUTTON_B").* = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(this, "KEYCODE_BUTTON_B").*), Inheritance.callStatic(AndroidGameKey, "create2", .{ (jclinit_N66229: { Inheritance.clinit(KeyEvent); break :jclinit_N66229 Inheritance.Declaring(KeyEvent, "KEYCODE_BUTTON_B").KEYCODE_BUTTON_B; }), String.literal("BUTTON B") }));
        Inheritance.fieldPointer(this, "KEYCODE_BUTTON_A").* = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(this, "KEYCODE_BUTTON_A").*), Inheritance.callStatic(AndroidGameKey, "create2", .{ (jclinit_N66284: { Inheritance.clinit(KeyEvent); break :jclinit_N66284 Inheritance.Declaring(KeyEvent, "KEYCODE_BUTTON_A").KEYCODE_BUTTON_A; }), String.literal("BUTTON A") }));
        Inheritance.fieldPointer(this, "KEYCODE_BUTTON_X").* = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(this, "KEYCODE_BUTTON_X").*), Inheritance.callStatic(AndroidGameKey, "create2", .{ (jclinit_N66339: { Inheritance.clinit(KeyEvent); break :jclinit_N66339 Inheritance.Declaring(KeyEvent, "KEYCODE_BUTTON_X").KEYCODE_BUTTON_X; }), String.literal("BUTTON X") }));
        Inheritance.fieldPointer(this, "KEYCODE_BUTTON_Y").* = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(this, "KEYCODE_BUTTON_Y").*), Inheritance.callStatic(AndroidGameKey, "create2", .{ (jclinit_N66394: { Inheritance.clinit(KeyEvent); break :jclinit_N66394 Inheritance.Declaring(KeyEvent, "KEYCODE_BUTTON_Y").KEYCODE_BUTTON_Y; }), String.literal("BUTTON Y") }));
        Inheritance.fieldPointer(this, "KEYCODE_BUTTON_L2").* = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(this, "KEYCODE_BUTTON_L2").*), Inheritance.callStatic(AndroidGameKey, "create2", .{ (jclinit_N66449: { Inheritance.clinit(KeyEvent); break :jclinit_N66449 Inheritance.Declaring(KeyEvent, "KEYCODE_BUTTON_L2").KEYCODE_BUTTON_L2; }), String.literal("BUTTON L2") }));
        Inheritance.fieldPointer(this, "KEYCODE_BUTTON_R2").* = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(this, "KEYCODE_BUTTON_R2").*), Inheritance.callStatic(AndroidGameKey, "create2", .{ (jclinit_N66504: { Inheritance.clinit(KeyEvent); break :jclinit_N66504 Inheritance.Declaring(KeyEvent, "KEYCODE_BUTTON_R2").KEYCODE_BUTTON_R2; }), String.literal("BUTTON R2") }));
        Inheritance.fieldPointer(this, "KEYCODE_BUTTON_SELECT").* = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(this, "KEYCODE_BUTTON_SELECT").*), Inheritance.callStatic(AndroidGameKey, "create2", .{ (jclinit_N66559: { Inheritance.clinit(KeyEvent); break :jclinit_N66559 Inheritance.Declaring(KeyEvent, "KEYCODE_BUTTON_SELECT").KEYCODE_BUTTON_SELECT; }), String.literal("BUTTON SELECT") }));
        Inheritance.fieldPointer(this, "KEYCODE_BUTTON_C").* = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(this, "KEYCODE_BUTTON_C").*), Inheritance.callStatic(AndroidGameKey, "create2", .{ (jclinit_N66614: { Inheritance.clinit(KeyEvent); break :jclinit_N66614 Inheritance.Declaring(KeyEvent, "KEYCODE_BUTTON_C").KEYCODE_BUTTON_C; }), String.literal("BUTTON C") }));
        Inheritance.fieldPointer(this, "KEYCODE_BUTTON_Z").* = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(this, "KEYCODE_BUTTON_Z").*), Inheritance.callStatic(AndroidGameKey, "create2", .{ (jclinit_N66669: { Inheritance.clinit(KeyEvent); break :jclinit_N66669 Inheritance.Declaring(KeyEvent, "KEYCODE_BUTTON_Z").KEYCODE_BUTTON_Z; }), String.literal("BUTTON Z") }));
        Inheritance.bindOverrides(this);
    }
};

