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
// package dynamic

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const System = @import("java/lang/System.zig").System;

pub const NativeLibraryHelper = struct {
    const Self = @This();
    pub const java_name = "dynamic.NativeLibraryHelper";
    library: ?*String = null,

    fn initFields(this: *Self) void {
        _ = this;
        
    }
    

    pub fn create1(library: ?*String) *Self {
        const this = allocator.create(Self) catch unreachable;
        this.* = .{};
        Inheritance.setDynamic(this);
        this.jinit1(library);
        return this;
    }

    pub fn jinit1(this: *Self, library: ?*String) void {
        _ = &this;
        this.initFields();
        this.library = library;
    }
    

    pub fn load(self: *Self) void {
        _ = Inheritance.callStatic(System, "loadLibrary", .{ self.library });
    }
};

