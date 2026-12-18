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
// package org.allbinary

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const Displayable = @import("javax/microedition/lcdui/Displayable.zig").Displayable;
const Form = @import("javax/microedition/lcdui/Form.zig").Form;
const InvalidRecordIDException = @import("javax/microedition/rms/InvalidRecordIDException.zig").InvalidRecordIDException;
const RecordStore = @import("javax/microedition/rms/RecordStore.zig").RecordStore;
const RecordStoreException = @import("javax/microedition/rms/RecordStoreException.zig").RecordStoreException;
const RecordStoreNotOpenException = @import("javax/microedition/rms/RecordStoreNotOpenException.zig").RecordStoreNotOpenException;
const NullUtil = @import("org/allbinary/logic/NullUtil.zig").NullUtil;
const System = @import("java/lang/System.zig").System;
const Float = @import("java/lang/Float.zig").Float;
const Double = @import("java/lang/Double.zig").Double;
const ClassLoader = @import("java/lang/ClassLoader.zig").ClassLoader;

//J2SE
pub const TsUtil = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.TsUtil";
    pub const java_virtual = true;
    jdynamic: ?Object = null,
    var instance: ?*TsUtil = null;

    // Static fields with runtime initializers: call staticInit once at startup
    pub fn staticInit() void {
        instance = TsUtil.create();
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
    

    pub fn getInstance() ?*TsUtil {
        Self.jclinit();
        return Inheritance.upcast(?*TsUtil, Inheritance.upcast(?*TsUtil, TsUtil.instance));
    }
    

    pub fn longBitsToDouble(self: *Self, bits: i64) f64 {
        _ = &self;
        return @as(f64, @bitCast(@as(i64, bits)));
    }
    

    pub fn intBitsToFloat(self: *Self, bits: i32) f32 {
        _ = &self;
        return @as(f32, @bitCast(@as(i32, bits)));
    }
    

    pub fn hashCode(self: *Self, anyType: ?Object) i32 {
        _ = &self;
        return Object.hashCode(Object.of(anyType));
    }
    

    // throws InterruptedException
    pub fn waitFor(self: *Self, any: ?Object, timeoutMillis: i64) void {
        _ = &self;
        const anyType: ?Object = Inheritance.upcast(?Object, Inheritance.cast(?Object, any));
        _ = Object.monitor(anyType).wait(timeoutMillis);
    }
    

    // throws RecordStoreNotOpenException, InvalidRecordIDException, RecordStoreException
    pub fn getRecord(self: *Self, anyType: ?Object, recordId: i32) []i8 {
        const recordStore: ?*RecordStore = Inheritance.upcast(?*RecordStore, Inheritance.cast(?*RecordStore, anyType));
        var data: []i8 = &.{};
        {
            const monitor_N66337 = Object.monitor(self).enter();
            defer monitor_N66337.exit();
            data = Inheritance.upcast(@TypeOf(data), array_N66360: { const array_N66360_array = Inheritance.allocateArray(i8, @intCast(Inheritance.call(recordStore.?, "getRecordSize", .{ recordId }))) catch unreachable; @memset(array_N66360_array, 0); break :array_N66360 array_N66360_array; });
            _ = Inheritance.call(recordStore.?, "getRecord", .{ recordId, data, 0 });
        }
        return (if (@as(i32, @intCast(data.len)) < 1) Inheritance.fieldPointer(NullUtil.getInstance().?, "NULL_BYTE_ARRAY").* else data);
    }
    

    pub fn compareTo(self: *Self, a: ?*String, b: ?*String) i32 {
        _ = &self;
        return Inheritance.call(a.?, "compareTo", .{ b });
    }
    

    pub fn equalIgnoreCase(self: *Self, a: ?*String, b: ?*String) bool {
        _ = &self;
        return Inheritance.call(a.?, "equalsIgnoreCase", .{ b });
    }
    

    pub fn equalsNotstring(self: *Self, anyType: ?Object, object2: ?Object) bool {
        _ = &self;
        return Object.equals(Object.of(anyType), object2);
    }
    

    pub fn getClassClassLoader(self: *Self, anyType: ?Object) ?*ClassLoader {
        _ = &self;
        return Inheritance.upcast(?*ClassLoader, @import("java/lang/ClassLoader.zig").ClassLoader.of(@as(?*anyopaque, @ptrCast(@constCast(Object.of(anyType).?.class)))));
    }
    

    pub fn toNumberFromChar(self: *Self, value: u16) i32 {
        _ = &self;
        return Inheritance.number(i32, value);
    }
    

    pub fn toNumber(self: *Self, value: i32) i32 {
        _ = &self;
        return value;
    }
    

    pub fn getByteArray(self: *Self, string: ?*String) []i8 {
        _ = &self;
        return Inheritance.call(string.?, "getBytes", .{  });
    }
    

    pub fn isItemListener(self: *Self, owner: ?*Displayable) bool {
        _ = &self;
        if (Object.instanceOf(Object.of(owner), Form)) {
            return true;
        } else {
            return false;
        }
    }
    

    pub fn gc(self: *Self) void {
        _ = &self;
        _ = {};
    }
};

