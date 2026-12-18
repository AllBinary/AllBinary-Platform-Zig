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
// package org.allbinary.game.resource

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");

pub const ResourceLoadingLevel = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.game.resource.ResourceLoadingLevel";
    pub const java_virtual = true;
    jdynamic: ?Object = null,
    name: ?*String = null,
    level: i32 = 0,

    fn initFields(this: *Self) void {
        _ = this;
        
        
    }
    

    pub fn create2(name: ?*String, level: i32) *Self {
        const this = allocator.create(Self) catch unreachable;
        this.* = .{};
        Inheritance.setDynamic(this);
        this.jinit2(name, level);
        return this;
    }

    pub fn jinit2(this: *Self, name: ?*String, level: i32) void {
        _ = &this;
        this.initFields();
        this.name = name;
        this.level = level;
    }
    

    pub fn getLevel(self: *Self) i32 {
        return self.level;
    }
    

    pub fn getName(self: *Self) ?*String {
        return Inheritance.upcast(?*String, self.name);
    }
};

