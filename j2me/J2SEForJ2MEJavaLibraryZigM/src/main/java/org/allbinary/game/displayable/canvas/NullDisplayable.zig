// Generated Code Do Not Modify
// package org.allbinary.game.displayable.canvas

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const Canvas = @import("javax/microedition/lcdui/Canvas.zig").Canvas;
const Graphics = @import("javax/microedition/lcdui/Graphics.zig").Graphics;
const BaseGameStatistics = @import("org/allbinary/canvas/BaseGameStatistics.zig").BaseGameStatistics;
const GameStatisticsFactory = @import("org/allbinary/canvas/GameStatisticsFactory.zig").GameStatisticsFactory;

//J2SEForJ2ME
pub const NullDisplayable = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.game.displayable.canvas.NullDisplayable";
    base: Canvas = undefined,
    baseGameStatistics: ?*BaseGameStatistics = null,
    var SINGLETON: ?*NullDisplayable = null;

    // Static fields with runtime initializers: call staticInit once at startup
    pub fn staticInit() void {
        SINGLETON = NullDisplayable.create();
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
        Inheritance.clinit(Canvas);
        staticInit();
    }

    fn initFields(this: *Self) void {
        this.baseGameStatistics = Inheritance.upcast(?*BaseGameStatistics, GameStatisticsFactory.getInstance());
    }
    

    pub fn getInstance() ?*NullDisplayable {
        Self.jclinit();
        return Inheritance.upcast(?*NullDisplayable, Inheritance.upcast(?*NullDisplayable, NullDisplayable.SINGLETON));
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
        this.initFields();
        Inheritance.bindOverrides(this);
    }
    

    pub fn paint(self: *Self, graphics: ?*Graphics) void {
        _ = graphics;
        _ = Inheritance.call(self.baseGameStatistics.?, "nextRefresh", .{  });
    }
};

