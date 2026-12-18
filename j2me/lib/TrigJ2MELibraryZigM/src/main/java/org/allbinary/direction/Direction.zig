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
// package org.allbinary.direction

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const StringMaker = @import("org/allbinary/logic/string/StringMaker.zig").StringMaker;

pub const Direction = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.direction.Direction";
    pub const java_virtual = true;
    jdynamic: ?Object = null,
    name: ?*String = null,
    otherName: ?*String = null,
    value: i32 = 0,
    frameFactor: i32 = 0,
    var directionArray: []?*Direction = &.{};

    // Static fields with runtime initializers: call staticInit once at startup
    pub fn staticInit() void {
        directionArray = array_N65627: { const array_N65627_array = Inheritance.allocateArray(?*Direction, @intCast(13)) catch unreachable; @memset(array_N65627_array, null); break :array_N65627 array_N65627_array; };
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
    

    pub fn create4(name: ?*String, otherName: ?*String, value: i32, frameFactor: i32) *Self {
        Self.jclinit();
        const this = allocator.create(Self) catch unreachable;
        this.* = .{};
        Inheritance.setDynamic(this);
        this.jinit4(name, otherName, value, frameFactor);
        return this;
    }

    pub fn jinit4(this: *Self, name: ?*String, otherName: ?*String, value: i32, frameFactor: i32) void {
        _ = &this;
        this.initFields();
        this.name = name;
        this.otherName = otherName;
        this.value = value;
        this.frameFactor = frameFactor;
        Direction.directionArray[@intCast(value)] = Inheritance.upcast(@TypeOf(Direction.directionArray[@intCast(value)]), this);
    }
    

    pub fn getInstance(direction: i32) ?*Direction {
        Self.jclinit();
        return Inheritance.upcast(?*Direction, Direction.directionArray[@intCast(direction)]);
    }
    

    pub fn getValue(self: *Self) i32 {
        return self.value;
    }
    

    pub fn getFrameFactor(self: *Self) i32 {
        return self.frameFactor;
    }
    

    pub fn getOtherName(self: *Self) ?*String {
        return Inheritance.upcast(?*String, self.otherName);
    }
    

    pub fn getName(self: *Self) ?*String {
        return Inheritance.upcast(?*String, self.name);
    }
    

    pub fn toString(self: *Self) ?*String {
        const stringBuffer: ?*StringMaker = StringMaker.create();
        _ = Inheritance.call(stringBuffer.?, "append", .{ String.literal("Direction: ") });
        _ = Inheritance.call(stringBuffer.?, "append", .{ Inheritance.call(self, "getName", .{  }) });
        _ = Inheritance.call(stringBuffer.?, "append", .{ String.literal(" Or: ") });
        _ = Inheritance.call(stringBuffer.?, "append", .{ Inheritance.call(self, "getOtherName", .{  }) });
        _ = Inheritance.call(stringBuffer.?, "append", .{ String.literal(" Value: ") });
        _ = Inheritance.call(stringBuffer.?, "appendint", .{ self.value });
        return Inheritance.upcast(?*String, Object.toString(Object.of(stringBuffer)));
    }
};

