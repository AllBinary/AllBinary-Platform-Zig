// Generated Code Do Not Modify
// package org.allbinary.game.configuration.feature

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const Canvas = @import("javax/microedition/lcdui/Canvas.zig").Canvas;
const GameCommandsFactory = @import("org/allbinary/game/commands/GameCommandsFactory.zig").GameCommandsFactory;

pub const MultiPlayerGameFeatureFactory = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.game.configuration.feature.MultiPlayerGameFeatureFactory";
    pub const java_virtual = true;
    jdynamic: ?Object = null,
    var instance: ?*MultiPlayerGameFeatureFactory = null;

    // Static fields with runtime initializers: call staticInit once at startup
    pub fn staticInit() void {
        instance = MultiPlayerGameFeatureFactory.create();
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
    

    pub fn getInstance() ?*MultiPlayerGameFeatureFactory {
        Self.jclinit();
        return Inheritance.upcast(?*MultiPlayerGameFeatureFactory, Inheritance.upcast(?*MultiPlayerGameFeatureFactory, MultiPlayerGameFeatureFactory.instance));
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
    

    pub fn addCommands(self: *Self, anyType: ?Object) void {
        _ = &self;
        const gameCommandsFactory: ?*GameCommandsFactory = Inheritance.upcast(?*GameCommandsFactory, GameCommandsFactory.getInstance());
        const canvas: ?*Canvas = Inheritance.upcast(?*Canvas, Inheritance.cast(?*Canvas, anyType));
        _ = Inheritance.call(canvas.?, "addCommand", .{ Inheritance.fieldPointer(gameCommandsFactory.?, "QUIT_COMMAND").* });
    }
};

