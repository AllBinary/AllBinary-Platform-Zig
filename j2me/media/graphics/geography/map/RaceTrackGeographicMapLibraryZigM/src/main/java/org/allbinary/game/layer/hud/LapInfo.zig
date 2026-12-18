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
// package org.allbinary.game.layer.hud

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const StringMaker = @import("org/allbinary/logic/string/StringMaker.zig").StringMaker;

pub const LapInfo = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.game.layer.hud.LapInfo";
    pub const java_virtual = true;
    jdynamic: ?Object = null,
    numberOfLaps: i32 = 0,
    totalLaps: i32 = 0,
    pub var NULL_LAP_INFO: ?*LapInfo = null;

    // Static fields with runtime initializers: call staticInit once at startup
    pub fn staticInit() void {
        NULL_LAP_INFO = Inheritance.callStatic(LapInfo, "create1", .{ -1 });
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
        _ = this;
        
        
    }
    

    pub fn create1(totalLaps: i32) *Self {
        Self.jclinit();
        const this = allocator.create(Self) catch unreachable;
        this.* = .{};
        Inheritance.setDynamic(this);
        this.jinit1(totalLaps);
        return this;
    }

    pub fn jinit1(this: *Self, totalLaps: i32) void {
        _ = &this;
        this.initFields();
        this.totalLaps = totalLaps;
        this.numberOfLaps = 1;
    }
    

    pub fn add(self: *Self) void {
        self.numberOfLaps += 1;
    }
    

    pub fn getCurrentLap(self: *Self) i32 {
        return self.numberOfLaps;
    }
    

    pub fn getTotalLaps(self: *Self) i32 {
        return self.totalLaps;
    }
    

    pub fn isDone(self: *Self) bool {
        if (self.numberOfLaps >= self.totalLaps) {
            return true;
        }
        return false;
    }
    

    pub fn toString(self: *Self) ?*String {
        const stringBuffer: ?*StringMaker = StringMaker.create();
        _ = Inheritance.call(stringBuffer.?, "append", .{ String.literal("isDone: ") });
        _ = Inheritance.call(stringBuffer.?, "appendboolean", .{ Inheritance.call(self, "isDone", .{  }) });
        _ = Inheritance.call(stringBuffer.?, "append", .{ String.literal(" CurrentLap: ") });
        _ = Inheritance.call(stringBuffer.?, "appendint", .{ Inheritance.call(self, "getCurrentLap", .{  }) });
        _ = Inheritance.call(stringBuffer.?, "append", .{ String.literal(" Total Laps: ") });
        _ = Inheritance.call(stringBuffer.?, "appendint", .{ Inheritance.call(self, "getTotalLaps", .{  }) });
        return Inheritance.upcast(?*String, Object.toString(Object.of(stringBuffer)));
    }
};

