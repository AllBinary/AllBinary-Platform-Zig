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
const Stack = @import("java/util/Stack.zig").Stack;
const JsType = @import("jsinterop/annotations/JsType.zig").JsType;

pub const ABStack = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.util.ABStack";
    base: Stack = undefined,

    pub fn create() *Self {
        const this = allocator.create(Self) catch unreachable;
        this.* = .{};
        Inheritance.setDynamic(this);
        this.jinit();
        return this;
    }

    pub fn jinit(this: *Self) void {
        _ = &this;
        Inheritance.construct(&this.base, "create", .{});
        Inheritance.bindOverrides(this);
    }
    

    pub fn push(self: *Self, item: ?Object) ?Object {
        return Inheritance.upcast(?Object, Inheritance.upcast(?Object, Inheritance.callSuper(&self.base, "push", .{ item })));
    }
    

    pub fn pop(self: *Self) ?Object {
        return Inheritance.upcast(?Object, Inheritance.upcast(?Object, Inheritance.receiver(&self.base, "pop").pop()));
    }
    

    pub fn peek(self: *Self) ?Object {
        return Inheritance.upcast(?Object, Inheritance.upcast(?Object, Inheritance.receiver(&self.base, "peek").peek()));
    }
    

    pub fn empty(self: *Self) bool {
        return Inheritance.receiver(&self.base, "empty").empty();
    }
    

    pub fn search(self: *Self, obj: ?Object) i32 {
        return Inheritance.callSuper(&self.base, "search", .{ obj });
    }
    

    pub fn removeElement(self: *Self, obj: ?Object) bool {
        return Inheritance.callSuper(&self.base, "removeElement", .{ obj });
    }
};

