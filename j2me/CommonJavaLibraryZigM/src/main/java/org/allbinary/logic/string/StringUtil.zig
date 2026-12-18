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
// package org.allbinary.logic.string

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const JsType = @import("jsinterop/annotations/JsType.zig").JsType;
const JsMethod = @import("jsinterop/annotations/JsMethod.zig").JsMethod;
const JsConstructor = @import("jsinterop/annotations/JsConstructor.zig").JsConstructor;
const JsProperty = @import("jsinterop/annotations/JsProperty.zig").JsProperty;

pub const StringUtil = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.logic.string.StringUtil";
    pub const java_virtual = true;
    jdynamic: ?Object = null,
    INIT_STRING: ?*String = null,
    NULL_STRING: ?*String = null,
    EMPTY_STRING: ?*String = null,
    ONE_EMPTY_STRING_ARRAY: []?*String = &.{},
    ONE_EMPTY_STRING_ARRAY_OF_ARRAYS: [][]?*String = &.{},
    stringArray: []?*String = &.{},
    var instance: ?*StringUtil = null;

    // Static fields with runtime initializers: call staticInit once at startup
    pub fn staticInit() void {
        instance = StringUtil.create();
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
        this.INIT_STRING = Inheritance.callStatic(String, "create1", .{ String.literal("") });
        this.NULL_STRING = String.literal("null");
        this.EMPTY_STRING = String.literal("");
        this.ONE_EMPTY_STRING_ARRAY = (allocator.dupe(?*String, &[_]?*String{ Inheritance.upcast(?*String, this.EMPTY_STRING) }) catch unreachable);
        this.ONE_EMPTY_STRING_ARRAY_OF_ARRAYS = array_N66019: { const array_N66019_array = Inheritance.allocateArray([]?*String, @intCast(0)) catch unreachable; for (array_N66019_array) |*array_N66019_row| { array_N66019_row.* = Inheritance.allocateArray(?*String, @intCast(0)) catch unreachable; @memset(array_N66019_row.*, null); } break :array_N66019 array_N66019_array; };
        this.stringArray = array_N66105: { const array_N66105_array = Inheritance.allocateArray(?*String, @intCast(0)) catch unreachable; @memset(array_N66105_array, null); break :array_N66105 array_N66105_array; };
    }
    

    pub fn getInstance() ?*StringUtil {
        Self.jclinit();
        return Inheritance.upcast(?*StringUtil, Inheritance.upcast(?*StringUtil, StringUtil.instance));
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
    

    pub fn getNonNull(self: *Self, string: ?*String) ?*String {
        _ = &self;
        return Inheritance.upcast(?*String, string);
    }
    

    pub fn getArrayInstance(self: *Self) []?*String {
        return self.stringArray;
    }
    

    pub fn count(self: *Self, string: ?*String, aChar: u16) i32 {
        _ = &self;
        var count_: i32 = 0;
        const size: i32 = Inheritance.call(string.?, "length", .{  });
        {
            var index: i32 = 0;
            while (index < size) : (index += 1) {
            if (Inheritance.call(string.?, "charAt", .{ index }) == aChar) {
                count_ += 1;
            }
            }
        }
        return count_;
    }
    

    pub fn toString(self: *Self, anyType: ?Object) ?*String {
        if (!Object.isNull(anyType)) {
            return Inheritance.upcast(?*String, Object.toString(Object.of(anyType)));
        } else {
            return Inheritance.upcast(?*String, self.NULL_STRING);
        }
    }
};

