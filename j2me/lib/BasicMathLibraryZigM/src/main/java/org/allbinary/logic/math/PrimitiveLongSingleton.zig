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
const Exception = @import("java/lang/Exception.zig").Exception;

pub const PrimitiveLongSingleton = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.logic.math.PrimitiveLongSingleton";
    pub const java_virtual = true;
    jdynamic: ?Object = null,
    UNK: []u16 = &.{},
    NUMBER_ARRAY: []i8 = &.{},
    NUMBER_CHAR_ARRAY: []u16 = &.{},
    NUMBER_CHAR_ARRAYS: [][]u16 = &.{},
    ZERO: []u16 = &.{},
    var instance: ?*PrimitiveLongSingleton = null;

    // Static fields with runtime initializers: call staticInit once at startup
    pub fn staticInit() void {
        instance = PrimitiveLongSingleton.create();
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
        this.UNK = (allocator.dupe(u16, &[_]u16{ 'U', 'n', 'k' }) catch unreachable);
        this.NUMBER_ARRAY = (allocator.dupe(i8, &[_]i8{ 0, 1, 2, 3, 4, 5, 6, 7, 8, 9 }) catch unreachable);
        this.NUMBER_CHAR_ARRAY = (allocator.dupe(u16, &[_]u16{ '0', '1', '2', '3', '4', '5', '6', '7', '8', '9' }) catch unreachable);
        this.NUMBER_CHAR_ARRAYS = (allocator.dupe([]u16, &[_][]u16{ (allocator.dupe(u16, &[_]u16{ '0' }) catch unreachable), (allocator.dupe(u16, &[_]u16{ '1' }) catch unreachable), (allocator.dupe(u16, &[_]u16{ '2' }) catch unreachable), (allocator.dupe(u16, &[_]u16{ '3' }) catch unreachable), (allocator.dupe(u16, &[_]u16{ '4' }) catch unreachable), (allocator.dupe(u16, &[_]u16{ '5' }) catch unreachable), (allocator.dupe(u16, &[_]u16{ '6' }) catch unreachable), (allocator.dupe(u16, &[_]u16{ '7' }) catch unreachable), (allocator.dupe(u16, &[_]u16{ '8' }) catch unreachable), (allocator.dupe(u16, &[_]u16{ '9' }) catch unreachable) }) catch unreachable);
        this.ZERO = (allocator.dupe(u16, &[_]u16{ this.NUMBER_CHAR_ARRAY[@intCast(0)] }) catch unreachable);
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
        this.initFields();
    }
    

    pub fn getInstance() ?*PrimitiveLongSingleton {
        Self.jclinit();
        return Inheritance.upcast(?*PrimitiveLongSingleton, Inheritance.upcast(?*PrimitiveLongSingleton, PrimitiveLongSingleton.instance));
    }
    

    // throws Exception
    pub fn getNumberFromChar(self: *Self, numberAsChar: u16) i8 {
        const size: i32 = @as(i32, @intCast(self.NUMBER_CHAR_ARRAY.len));
        {
            var index: i32 = 0;
            while (index < size) : (index += 1) {
            if (self.NUMBER_CHAR_ARRAY[@intCast(index)] == numberAsChar) {
                return self.NUMBER_ARRAY[@intCast(index)];
            }
            }
        }
        std.debug.panic("{any}", .{exception: { _ = .{ Object.toString(Object.of(Inheritance.call(Inheritance.call(StringMaker.create(), "append", .{ String.literal("numberAsChar was not in array: ") }).?, "appendchar", .{ numberAsChar }))) }; break :exception error.Exception; }});
    }
};

