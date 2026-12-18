// Generated Code Do Not Modify
// package org.allbinary.game.input.analog

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const CustomGPoint = @import("org/allbinary/graphics/CustomGPoint.zig").CustomGPoint;

pub const AnalogLocationInput = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.game.input.analog.AnalogLocationInput";
    pub const java_virtual = true;
    jdynamic: ?Object = null,
    playerId: i32 = 0,
    customGPoint: ?*CustomGPoint = null,
    rz: i32 = 0,
    rightTrigger: i32 = 0,
    leftTrigger: i32 = 0,
    pub var NULL_ANALOG_LOCATION_INPUT: ?*AnalogLocationInput = null;

    // Static fields with runtime initializers: call staticInit once at startup
    pub fn staticInit() void {
        NULL_ANALOG_LOCATION_INPUT = Inheritance.callStatic(AnalogLocationInput, "create1", .{ -1 });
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

    fn initFields(this: *Self) void {
        
        
        this.rz = 0;
        this.rightTrigger = 0;
        this.leftTrigger = 0;
    }
    

    pub fn create1(playerId: i32) *Self {
        Self.jclinit();
        const this = allocator.create(Self) catch unreachable;
        this.* = .{};
        Inheritance.setDynamic(this);
        this.jinit1(playerId);
        return this;
    }

    pub fn jinit1(this: *Self, playerId: i32) void {
        _ = &this;
        this.initFields();
        this.playerId = playerId;
        this.customGPoint = Inheritance.callStatic(CustomGPoint, "create3", .{ 0, 0, 0 });
    }
    

    pub fn getPlayerId(self: *Self) i32 {
        return self.playerId;
    }
    

    pub fn getCustomGPoint(self: *Self) ?*CustomGPoint {
        return Inheritance.upcast(?*CustomGPoint, self.customGPoint);
    }
    

    pub fn getRz(self: *Self) i32 {
        return self.rz;
    }
    

    pub fn setRz(self: *Self, rz: i32) void {
        self.rz = rz;
    }
    

    pub fn getRightTrigger(self: *Self) i32 {
        return self.rightTrigger;
    }
    

    pub fn setRightTrigger(self: *Self, rightTrigger: i32) void {
        self.rightTrigger = rightTrigger;
    }
    

    pub fn getLeftTrigger(self: *Self) i32 {
        return self.leftTrigger;
    }
    

    pub fn setLeftTrigger(self: *Self, leftTrigger: i32) void {
        self.leftTrigger = leftTrigger;
    }
};

