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
// package org.allbinary.logic.math

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const StringMaker = @import("org/allbinary/logic/string/StringMaker.zig").StringMaker;
const BasicDecimal = @import("org/allbinary/logic/math/BasicDecimal.zig").BasicDecimal;

pub const Orientation = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.logic.math.Orientation";
    pub const java_virtual = true;
    jdynamic: ?Object = null,
    yaw: ?*BasicDecimal = null,
    pitch: ?*BasicDecimal = null,
    roll: ?*BasicDecimal = null,
    pub var NONE: ?*Orientation = null;
    var SINGLETON: ?*Orientation = null;

    // Static fields with runtime initializers: call staticInit once at startup
    pub fn staticInit() void {
        NONE = Inheritance.callStatic(Orientation, "create3", .{ 0, 0, 0 });
        SINGLETON = Inheritance.callStatic(Orientation, "create3", .{ 0, 0, 0 });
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
        this.yaw = Inheritance.callStatic(BasicDecimal, "create1", .{ 0 });
        this.pitch = Inheritance.callStatic(BasicDecimal, "create1", .{ 0 });
        this.roll = Inheritance.callStatic(BasicDecimal, "create1", .{ 0 });
    }
    

    pub fn getInstance(yaw: i32, pitch: i32, roll: i32) ?*Orientation {
        Self.jclinit();
        _ = Inheritance.call(Orientation.SINGLETON.?.yaw.?, "setint", .{ yaw });
        _ = Inheritance.call(Orientation.SINGLETON.?.pitch.?, "setint", .{ pitch });
        _ = Inheritance.call(Orientation.SINGLETON.?.roll.?, "setint", .{ roll });
        return Inheritance.upcast(?*Orientation, Inheritance.upcast(?*Orientation, Orientation.SINGLETON));
    }
    

    pub fn create3(yaw: i32, pitch: i32, roll: i32) *Self {
        Self.jclinit();
        const this = allocator.create(Self) catch unreachable;
        this.* = .{};
        Inheritance.setDynamic(this);
        this.jinit3(yaw, pitch, roll);
        return this;
    }

    pub fn jinit3(this: *Self, yaw: i32, pitch: i32, roll: i32) void {
        _ = &this;
        this.initFields();
        _ = Inheritance.call(this.yaw.?, "setint", .{ yaw });
        _ = Inheritance.call(this.pitch.?, "setint", .{ pitch });
        _ = Inheritance.call(this.roll.?, "setint", .{ roll });
    }
    

    pub fn toString(self: *Self) ?*String {
        const stringBuffer: ?*StringMaker = StringMaker.create();
        _ = Inheritance.call(stringBuffer.?, "append", .{ String.literal("Y: ") });
        _ = Inheritance.call(stringBuffer.?, "append", .{ Object.toString(Object.of(self.yaw)) });
        _ = Inheritance.call(stringBuffer.?, "append", .{ String.literal(" P: ") });
        _ = Inheritance.call(stringBuffer.?, "append", .{ Object.toString(Object.of(self.pitch)) });
        _ = Inheritance.call(stringBuffer.?, "append", .{ String.literal(" R: ") });
        _ = Inheritance.call(stringBuffer.?, "append", .{ Object.toString(Object.of(self.roll)) });
        return Inheritance.upcast(?*String, Object.toString(Object.of(stringBuffer)));
    }
};

