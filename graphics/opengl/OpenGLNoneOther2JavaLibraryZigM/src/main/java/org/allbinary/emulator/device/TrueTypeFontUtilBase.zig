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
// package org.allbinary.emulator.device

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");

pub const TrueTypeFontUtilBase = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.emulator.device.TrueTypeFontUtilBase";
    pub const java_virtual = true;
    jdynamic: ?Object = null,
    

    pub fn create1(scale: i32) *Self {
        const this = allocator.create(Self) catch unreachable;
        this.* = .{};
        Inheritance.setDynamic(this);
        this.jinit1(scale);
        return this;
    }

    pub fn jinit1(this: *Self, scale: i32) void {
        _ = &this;
        _ = scale;
    }
    

    pub fn getAsTextureSize(self: *Self, textureSize: i32) i32 {
        _ = textureSize;
        _ = &self;
        return -1;
    }
    

    pub fn getCellSize(self: *Self, cellSize: i32) i32 {
        _ = cellSize;
        _ = &self;
        return -1;
    }
};

