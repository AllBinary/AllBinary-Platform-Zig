// 
// AllBinary Open License Version 1 
// Copyright (c) 2026 AllBinary 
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
const Vector = @import("java/util/Vector.zig").Vector;

pub const VectorUtil = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.logic.VectorUtil";
    pub const java_virtual = true;
    jdynamic: ?Object = null,
    var instance: ?*VectorUtil = null;

    // Static fields with runtime initializers: call staticInit once at startup
    pub fn staticInit() void {
        instance = VectorUtil.create();
    }

    var jclinit_done: bool = false;
    pub fn jclinit() void {
        if (jclinit_done) return;
        jclinit_done = true;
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
    

    pub fn getInstance() ?*VectorUtil {
        Self.jclinit();
        return Inheritance.upcast(?*VectorUtil, Inheritance.upcast(?*VectorUtil, VectorUtil.instance));
    }
    

    pub fn getSize(self: *Self, anyType: ?Object) i32 {
        _ = &self;
        const vector: ?*Vector = Inheritance.upcast(?*Vector, Inheritance.cast(?*Vector, anyType));
        return Inheritance.call(vector.?, "size", .{  });
    }
    

    pub fn elementAt(self: *Self, anyType: ?Object, index: i32) ?Object {
        _ = &self;
        const vector: ?*Vector = Inheritance.upcast(?*Vector, Inheritance.cast(?*Vector, anyType));
        return Inheritance.upcast(?Object, Inheritance.upcast(?Object, Inheritance.call(vector.?, "elementAt", .{ index })));
    }
};

