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
// package org.allbinary.util

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const Enumeration = @import("java/util/Enumeration.zig").Enumeration;
const JsType = @import("jsinterop/annotations/JsType.zig").JsType;
const ABHashtable = @import("org/allbinary/util/ABHashtable.zig").ABHashtable;
const BasicArrayList = @import("org/allbinary/util/BasicArrayList.zig").BasicArrayList;
const BasicArrayListS = @import("org/allbinary/util/BasicArrayListS.zig").BasicArrayListS;
const EnumerationUtil = @import("org/allbinary/util/EnumerationUtil.zig").EnumerationUtil;

pub const HashtableUtil = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.util.HashtableUtil";
    pub const java_virtual = true;
    jdynamic: ?Object = null,
    enumerationUtil: ?*EnumerationUtil = null,
    var instance: ?*HashtableUtil = null;

    // Static fields with runtime initializers: call staticInit once at startup
    pub fn staticInit() void {
        instance = HashtableUtil.create();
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
        this.enumerationUtil = Inheritance.upcast(?*EnumerationUtil, EnumerationUtil.getInstance());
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
    

    pub fn getInstance() ?*HashtableUtil {
        Self.jclinit();
        return Inheritance.upcast(?*HashtableUtil, Inheritance.upcast(?*HashtableUtil, HashtableUtil.instance));
    }
    

    pub fn putAll(self: *Self, fromHashtable: ?*ABHashtable, hashtable: ?*ABHashtable) void {
        const enumeration: ?*Enumeration = Inheritance.upcast(?*Enumeration, Inheritance.call(fromHashtable.?, "keys", .{  }));
        var keyCanBeNull: ?Object = null;
        var valueCanBeNull: ?Object = null;
        while (Inheritance.call(self.enumerationUtil.?, "hasMoreElements", .{ enumeration })) {
            keyCanBeNull = Inheritance.upcast(@TypeOf(keyCanBeNull), Inheritance.call(self.enumerationUtil.?, "nextElement", .{ enumeration }));
            valueCanBeNull = Inheritance.upcast(@TypeOf(valueCanBeNull), Inheritance.call(hashtable.?, "get", .{ keyCanBeNull }));
            if (Object.isNull(valueCanBeNull)) {
            } else {
                _ = Inheritance.call(hashtable.?, "put", .{ keyCanBeNull, valueCanBeNull });
            }
        }
    }
    

    pub fn getKeysAsArray(self: *Self, hashtable: ?*ABHashtable) []?Object {
        const objectArray: []?Object = array_N66221: { const array_N66221_array = Inheritance.allocateArray(?Object, @intCast(Inheritance.call(hashtable.?, "size", .{  }))) catch unreachable; @memset(array_N66221_array, null); break :array_N66221 array_N66221_array; };
        var index: i32 = 0;
        const enumeration: ?*Enumeration = Inheritance.upcast(?*Enumeration, Inheritance.call(hashtable.?, "keys", .{  }));
        while (Inheritance.call(self.enumerationUtil.?, "hasMoreElements", .{ enumeration })) {
            objectArray[@intCast(value_N66376: { const value_N66376_value = index; index += 1; break :value_N66376 value_N66376_value; })] = Inheritance.upcast(@TypeOf(objectArray[@intCast(value_N66376: { const value_N66376_value = index; index += 1; break :value_N66376 value_N66376_value; })]), Inheritance.call(self.enumerationUtil.?, "nextElement", .{ enumeration }));
        }
        return objectArray;
    }
    

    pub fn getKeysAsList(self: *Self, hashtable: ?*ABHashtable) ?*BasicArrayList {
        const list: ?*BasicArrayList = Inheritance.upcast(?*BasicArrayList, Inheritance.callStatic(BasicArrayListS, "create1", .{ Inheritance.call(hashtable.?, "size", .{  }) }));
        const enumeration: ?*Enumeration = Inheritance.upcast(?*Enumeration, Inheritance.call(hashtable.?, "keys", .{  }));
        while (Inheritance.call(self.enumerationUtil.?, "hasMoreElements", .{ enumeration })) {
            _ = Inheritance.call(list.?, "add", .{ Inheritance.call(self.enumerationUtil.?, "nextElement", .{ enumeration }) });
        }
        return Inheritance.upcast(?*BasicArrayList, list);
    }
};

