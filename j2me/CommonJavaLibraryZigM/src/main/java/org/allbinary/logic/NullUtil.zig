// 
// AllBinary Open License Version 1 
// Copyright (c) 2025 AllBinary 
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
// package org.allbinary.logic

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const JsType = @import("jsinterop/annotations/JsType.zig").JsType;
const Class = @import("java/lang/Class.zig").Class;

//ActualPlatform
pub const NullUtil = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.logic.NullUtil";
    pub const java_virtual = true;
    jdynamic: ?Object = null,
    NULL_OBJECT: ?Object = null,
    NULL_CLASS: ?*anyopaque = null,
    NULL_OBJECT_ARRAY: []?Object = &.{},
    NULL_CHAR_ARRAY: []u16 = &.{},
    NULL_BYTE_ARRAY: []i8 = &.{},
    NULL_SHORT_ARRAY_ARRAY: [][]i16 = &.{},
    NULL_INT_ARRAY: []i32 = &.{},
    NULL_INT_ARRAY_ARRAY: [][]i32 = &.{},
    NULL_INT_ARRAY_ARRAY_ARRAY: [][][]i32 = &.{},
    NULL_FLOAT_ARRAY: []f32 = &.{},
    var instance: ?*NullUtil = null;

    // Static fields with runtime initializers: call staticInit once at startup
    pub fn staticInit() void {
        instance = NullUtil.create();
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
        this.NULL_OBJECT = Object.create();
        this.NULL_CLASS = Inheritance.upcast(?*anyopaque, @as(?*anyopaque, @ptrCast(@constCast(Object.of(this.NULL_OBJECT).?.class))));
        this.NULL_OBJECT_ARRAY = array_N65840: { const array_N65840_array = Inheritance.allocateArray(?Object, @intCast(0)) catch unreachable; @memset(array_N65840_array, null); break :array_N65840 array_N65840_array; };
        this.NULL_CHAR_ARRAY = array_N65906: { const array_N65906_array = Inheritance.allocateArray(u16, @intCast(0)) catch unreachable; @memset(array_N65906_array, 0); break :array_N65906 array_N65906_array; };
        this.NULL_BYTE_ARRAY = array_N65964: { const array_N65964_array = Inheritance.allocateArray(i8, @intCast(0)) catch unreachable; @memset(array_N65964_array, 0); break :array_N65964 array_N65964_array; };
        this.NULL_SHORT_ARRAY_ARRAY = array_N66022: { const array_N66022_array = Inheritance.allocateArray([]i16, @intCast(0)) catch unreachable; for (array_N66022_array) |*array_N66022_row| { array_N66022_row.* = Inheritance.allocateArray(i16, @intCast(0)) catch unreachable; @memset(array_N66022_row.*, 0); } break :array_N66022 array_N66022_array; };
        this.NULL_INT_ARRAY = array_N66093: { const array_N66093_array = Inheritance.allocateArray(i32, @intCast(0)) catch unreachable; @memset(array_N66093_array, 0); break :array_N66093 array_N66093_array; };
        this.NULL_INT_ARRAY_ARRAY = array_N66151: { const array_N66151_array = Inheritance.allocateArray([]i32, @intCast(0)) catch unreachable; for (array_N66151_array) |*array_N66151_row| { array_N66151_row.* = Inheritance.allocateArray(i32, @intCast(0)) catch unreachable; @memset(array_N66151_row.*, 0); } break :array_N66151 array_N66151_array; };
        this.NULL_INT_ARRAY_ARRAY_ARRAY = array_N66222: { const array_N66222_array = Inheritance.allocateArray([][]i32, @intCast(0)) catch unreachable; for (array_N66222_array) |*array_N66222_row| { array_N66222_row.* = Inheritance.allocateArray([]i32, @intCast(0)) catch unreachable; for (array_N66222_row.*) |*array_N66222_cell| { array_N66222_cell.* = allocator.alloc(i32, @intCast(0)) catch unreachable; @memset(array_N66222_cell.*, 0); } } break :array_N66222 array_N66222_array; };
        this.NULL_FLOAT_ARRAY = array_N66306: { const array_N66306_array = Inheritance.allocateArray(f32, @intCast(0)) catch unreachable; @memset(array_N66306_array, 0.0); break :array_N66306 array_N66306_array; };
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
    

    pub fn getInstance() ?*NullUtil {
        Self.jclinit();
        return Inheritance.upcast(?*NullUtil, Inheritance.upcast(?*NullUtil, NullUtil.instance));
    }
};

