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
// package org.allbinary.ag.game.vector

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");

pub const HealthVectorData = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.ag.game.vector.HealthVectorData";
    pub const java_virtual = true;
    jdynamic: ?Object = null,
    pub var points: [][][]i32 = &.{};

    // Static fields with runtime initializers: call staticInit once at startup
    pub fn staticInit() void {
        points = (allocator.dupe([][]i32, &[_][][]i32{ (allocator.dupe([]i32, &[_][]i32{ (allocator.dupe(i32, &[_]i32{ 2, 1 }) catch unreachable), (allocator.dupe(i32, &[_]i32{ 3, 2 }) catch unreachable), (allocator.dupe(i32, &[_]i32{ 3, 2 }) catch unreachable), (allocator.dupe(i32, &[_]i32{ 4, 1 }) catch unreachable), (allocator.dupe(i32, &[_]i32{ 4, 1 }) catch unreachable), (allocator.dupe(i32, &[_]i32{ 5, 1 }) catch unreachable), (allocator.dupe(i32, &[_]i32{ 5, 1 }) catch unreachable), (allocator.dupe(i32, &[_]i32{ 6, 2 }) catch unreachable), (allocator.dupe(i32, &[_]i32{ 6, 2 }) catch unreachable), (allocator.dupe(i32, &[_]i32{ 6, 3 }) catch unreachable), (allocator.dupe(i32, &[_]i32{ 6, 3 }) catch unreachable), (allocator.dupe(i32, &[_]i32{ 3, 6 }) catch unreachable), (allocator.dupe(i32, &[_]i32{ 3, 6 }) catch unreachable), (allocator.dupe(i32, &[_]i32{ 0, 3 }) catch unreachable), (allocator.dupe(i32, &[_]i32{ 0, 3 }) catch unreachable), (allocator.dupe(i32, &[_]i32{ 0, 2 }) catch unreachable), (allocator.dupe(i32, &[_]i32{ 0, 2 }) catch unreachable), (allocator.dupe(i32, &[_]i32{ 1, 1 }) catch unreachable), (allocator.dupe(i32, &[_]i32{ 1, 1 }) catch unreachable), (allocator.dupe(i32, &[_]i32{ 2, 1 }) catch unreachable), (allocator.dupe(i32, &[_]i32{ 1000, 1000 }) catch unreachable) }) catch unreachable) }) catch unreachable);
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
};

