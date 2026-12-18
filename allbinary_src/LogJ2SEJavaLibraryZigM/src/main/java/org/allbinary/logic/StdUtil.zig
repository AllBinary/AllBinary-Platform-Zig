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
const ABHashMap = @import("org/allbinary/util/ABHashMap.zig").ABHashMap;
const ABHashtable = @import("org/allbinary/util/ABHashtable.zig").ABHashtable;
const ABStack = @import("org/allbinary/util/ABStack.zig").ABStack;
const ABVector = @import("org/allbinary/util/ABVector.zig").ABVector;

//ActualPlatform
pub const StdUtil = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.logic.StdUtil";
    pub const java_virtual = true;
    jdynamic: ?Object = null,
    EMPTY_VECTOR: ?*ABVector = null,
    NULL_TABLE: ?*ABHashtable = null,
    NULL_MAP: ?*ABHashMap = null,
    var instance: ?*StdUtil = null;

    // Static fields with runtime initializers: call staticInit once at startup
    pub fn staticInit() void {
        instance = StdUtil.create();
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
        this.EMPTY_VECTOR = Inheritance.upcast(?*ABVector, Inheritance.call(this, "createVector", .{  }));
        this.NULL_TABLE = Inheritance.upcast(?*ABHashtable, Inheritance.call(this, "createHashtable", .{  }));
        this.NULL_MAP = Inheritance.upcast(?*ABHashMap, Inheritance.call(this, "createHashMap", .{  }));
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
    

    pub fn getInstance() ?*StdUtil {
        Self.jclinit();
        return Inheritance.upcast(?*StdUtil, Inheritance.upcast(?*StdUtil, StdUtil.instance));
    }
    

    pub fn createStack(self: *Self) ?*ABStack {
        _ = &self;
        return ABStack.create();
    }
    

    pub fn createVector(self: *Self) ?*ABVector {
        _ = &self;
        return ABVector.create();
    }
    

    pub fn createHashtable(self: *Self) ?*ABHashtable {
        _ = &self;
        return ABHashtable.create();
    }
    

    pub fn createHashMap(self: *Self) ?*ABHashMap {
        _ = &self;
        return ABHashMap.create();
    }
};

