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
// package org.allbinary.game.layer

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");

pub const LayerPlacementType = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.game.layer.LayerPlacementType";
    pub const java_virtual = true;
    jdynamic: ?Object = null,
    @"type": i32 = 0,

    fn initFields(this: *Self) void {
        _ = this;
        
    }
    

    pub fn create1(@"type": i32) *Self {
        const this = allocator.create(Self) catch unreachable;
        this.* = .{};
        Inheritance.setDynamic(this);
        this.jinit1(@"type");
        return this;
    }

    pub fn jinit1(this: *Self, @"type": i32) void {
        _ = &this;
        this.initFields();
        this.@"type" = @"type";
    }
    

    pub fn getType(self: *Self) i32 {
        return self.@"type";
    }
    

    pub fn setType(self: *Self, @"type": i32) void {
        self.@"type" = @"type";
    }
};

