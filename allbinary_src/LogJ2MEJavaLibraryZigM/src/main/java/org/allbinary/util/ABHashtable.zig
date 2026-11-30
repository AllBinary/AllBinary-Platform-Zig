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
// package org.allbinary.util

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const Hashtable = @import("java/util/Hashtable.zig").Hashtable;

pub const ABHashtable = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.util.ABHashtable";
    base: Hashtable = undefined,
    

    pub fn create1(initialCapacity: i32) *Self {
        const this = allocator.create(Self) catch unreachable;
        this.* = .{};
        Inheritance.setDynamic(this);
        this.jinit1(initialCapacity);
        return this;
    }

    pub fn jinit1(this: *Self, initialCapacity: i32) void {
        _ = &this;
        Inheritance.construct(&this.base, "create1", .{ initialCapacity });
        Inheritance.bindOverrides(this);
    }
    

    pub fn create() *Self {
        const this = allocator.create(Self) catch unreachable;
        this.* = .{};
        Inheritance.setDynamic(this);
        this.jinit();
        return this;
    }

    pub fn jinit(this: *Self) void {
        _ = &this;
        Inheritance.construct(&this.base, "create", .{  });
        Inheritance.bindOverrides(this);
    }
};

