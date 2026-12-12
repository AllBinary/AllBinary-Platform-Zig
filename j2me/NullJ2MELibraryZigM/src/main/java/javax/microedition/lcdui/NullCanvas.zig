// Generated Code Do Not Modify
// package javax.microedition.lcdui

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const Stack = @import("java/util/Stack.zig").Stack;
const Canvas = @import("javax/microedition/lcdui/Canvas.zig").Canvas;
const Command = @import("javax/microedition/lcdui/Command.zig").Command;
const CommandListener = @import("javax/microedition/lcdui/CommandListener.zig").CommandListener;
const Graphics = @import("javax/microedition/lcdui/Graphics.zig").Graphics;
const Exception = @import("java/lang/Exception.zig").Exception;
const RuntimeException = @import("java/lang/RuntimeException.zig").RuntimeException;

pub const NullCanvas = struct {
    const Self = @This();
    pub const java_name = "javax.microedition.lcdui.NullCanvas";
    base: Canvas = undefined,
    pub var NULL_CANVAS: ?*NullCanvas = null;

    // Static fields with runtime initializers: call staticInit once at startup
    pub fn staticInit() void {
        NULL_CANVAS = NullCanvas.create();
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
        Inheritance.bindOverrides(this);
    }
    

    pub fn setFullScreenMode(self: *Self, mode: bool) void {
        _ = mode;
        _ = &self;
    }
    

    pub fn sizeChanged(self: *Self, w: i32, h: i32) void {
        _ = w;
        _ = h;
        _ = &self;
    }
    

    pub fn getCommandStack(self: *Self) ?*Stack {
        _ = &self;
        std.debug.panic("{any}", .{error.RuntimeException});
    }
    

    pub fn isCommand(self: *Self, command: ?*Command) bool {
        _ = command;
        _ = &self;
        std.debug.panic("{any}", .{error.RuntimeException});
    }
    

    pub fn addCommand(self: *Self, command: ?*Command) void {
        _ = command;
        _ = &self;
    }
    

    pub fn removeCommand(self: *Self, command: ?*Command) void {
        _ = command;
        _ = &self;
    }
    

    pub fn removeAllCommands(self: *Self) void {
        _ = &self;
    }
    

    pub fn setCommandListener(self: *Self, l: ?*CommandListener) void {
        _ = l;
        _ = &self;
    }
    

    pub fn getCustomCommandListener(self: *Self) ?*CommandListener {
        _ = &self;
        std.debug.panic("{any}", .{error.RuntimeException});
    }
    

    pub fn isPaused(self: *Self) bool {
        _ = &self;
        std.debug.panic("{any}", .{error.RuntimeException});
    }
    

    pub fn removePauseCommand(self: *Self) void {
        _ = &self;
    }
    

    pub fn pause(self: *Self) void {
        _ = &self;
    }
    

    pub fn unPause(self: *Self) void {
        _ = &self;
    }
    

    // throws Exception
    pub fn process(self: *Self) void {
        _ = &self;
    }
    

    pub fn paint(self: *Self, graphics: ?*Graphics) void {
        _ = graphics;
        _ = &self;
    }
    

    pub fn destroy(self: *Self) void {
        _ = &self;
    }
    

    pub fn setPaused(self: *Self, isPaused_: bool) void {
        _ = isPaused_;
        _ = &self;
        std.debug.panic("{any}", .{error.RuntimeException});
    }
    

    pub fn pointerDragged(self: *Self, x: i32, y: i32) void {
        _ = x;
        _ = y;
        _ = &self;
    }
    

    pub fn pointerPressed(self: *Self, x: i32, y: i32) void {
        _ = x;
        _ = y;
        _ = &self;
    }
    

    pub fn pointerReleased(self: *Self, x: i32, y: i32) void {
        _ = x;
        _ = y;
        _ = &self;
    }
};

