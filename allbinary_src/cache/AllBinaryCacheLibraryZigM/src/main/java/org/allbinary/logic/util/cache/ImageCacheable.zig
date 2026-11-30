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
// package org.allbinary.logic.util.cache

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const StringUtil = @import("org/allbinary/logic/string/StringUtil.zig").StringUtil;

pub const ImageCacheable = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.logic.util.cache.ImageCacheable";
    name: ?*String = null,

    fn initFields(this: *Self) void {
        this.name = Inheritance.upcast(?*String, Inheritance.fieldPointer(StringUtil.getInstance().?, "EMPTY_STRING").*);
    }
    

    pub fn create2(name: ?*String, anyType: ?Object) *Self {
        const this = allocator.create(Self) catch unreachable;
        this.* = .{};
        Inheritance.setDynamic(this);
        this.jinit2(name, anyType);
        return this;
    }

    pub fn jinit2(this: *Self, name: ?*String, anyType: ?Object) void {
        _ = &this;
        _ = name;
        _ = anyType;
        this.initFields();
    }
    

    pub fn getKey(self: *Self) ?Object {
        return Inheritance.upcast(?Object, Inheritance.upcast(?Object, self.name));
    }
    

    pub fn toString(self: *Self) ?*String {
        return Inheritance.upcast(?*String, self.name);
    }
};

