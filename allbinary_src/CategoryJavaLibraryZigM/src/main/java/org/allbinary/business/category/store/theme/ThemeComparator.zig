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
// package org.allbinary.business.category.store.theme

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const Comparator = @import("java/util/Comparator.zig").Comparator;

pub const ThemeComparator = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.business.category.store.theme.ThemeComparator";
    // Implements Comparator
    

    pub fn create() *Self {
        const this = allocator.create(Self) catch unreachable;
        this.* = .{};
        Inheritance.setDynamic(this);
        this.jinit();
        return this;
    }

    pub fn jinit(this: *Self) void {
        _ = &this;
    }
    

    pub fn compare(self: *Self, anyType: ?Object, object2: ?Object) i32 {
        _ = &self;
        const string: ?*String = Inheritance.upcast(?*String, Inheritance.cast(?*String, anyType));
        const string2: ?*String = Inheritance.upcast(?*String, Inheritance.cast(?*String, object2));
        return Inheritance.call(string.?, "compareTo", .{ string2 });
    }
};

