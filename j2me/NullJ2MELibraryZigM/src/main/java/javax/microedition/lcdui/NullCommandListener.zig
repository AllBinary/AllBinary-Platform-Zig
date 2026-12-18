// Generated Code Do Not Modify
// package javax.microedition.lcdui

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const Command = @import("javax/microedition/lcdui/Command.zig").Command;
const CommandListener = @import("javax/microedition/lcdui/CommandListener.zig").CommandListener;
const Displayable = @import("javax/microedition/lcdui/Displayable.zig").Displayable;

pub const NullCommandListener = struct {
    const Self = @This();
    pub const java_name = "javax.microedition.lcdui.NullCommandListener";
    pub const java_virtual = true;
    pub const java_interfaces = .{ CommandListener };
    jdynamic: ?Object = null,
    // Implements CommandListener
    pub var NULL_COMMAND_LISTENER: ?*NullCommandListener = null;

    // Static fields with runtime initializers: call staticInit once at startup
    pub fn staticInit() void {
        NULL_COMMAND_LISTENER = NullCommandListener.create();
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
    

    pub fn commandAction(self: *Self, c: ?*Command, d: ?*Displayable) void {
        _ = c;
        _ = d;
        _ = &self;
    }
};

