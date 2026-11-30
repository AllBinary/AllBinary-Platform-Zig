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
const Enumeration = @import("java/util/Enumeration.zig").Enumeration;
const Hashtable = @import("java/util/Hashtable.zig").Hashtable;
const JsType = @import("jsinterop/annotations/JsType.zig").JsType;

pub const ABHashtable = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.util.ABHashtable";
    base: Hashtable = undefined,
    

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
    

    pub fn size(self: *Self) i32 {
        return Inheritance.receiver(&self.base, "size").size();
    }
    

    pub fn isEmpty(self: *Self) bool {
        return Inheritance.receiver(&self.base, "isEmpty").isEmpty();
    }
    

    pub fn elements(self: *Self) ?*Enumeration {
        return Inheritance.upcast(?*Enumeration, Inheritance.receiver(&self.base, "elements").elements());
    }
    

    pub fn contains(self: *Self, value: ?Object) bool {
        return Inheritance.callSuper(&self.base, "contains", .{ value });
    }
    

    pub fn containsValue(self: *Self, value: ?Object) bool {
        return Inheritance.callSuper(&self.base, "containsValue", .{ value });
    }
    

    pub fn containsKey(self: *Self, key: ?Object) bool {
        return Inheritance.callSuper(&self.base, "containsKey", .{ key });
    }
    

    pub fn get(self: *Self, key: ?Object) ?Object {
        return Inheritance.upcast(?Object, Inheritance.upcast(?Object, Inheritance.callSuper(&self.base, "get", .{ key })));
    }
    

    pub fn clear(self: *Self) void {
        _ = Inheritance.receiver(&self.base, "clear").clear();
    }
    

    pub fn clone(self: *Self) ?Object {
        return Inheritance.upcast(?Object, Inheritance.upcast(?Object, Inheritance.receiver(&self.base, "clone").clone()));
    }
    

    pub fn toString(self: *Self) ?*String {
        return Inheritance.upcast(?*String, String.valueOf(&self.base));
    }
    

    pub fn equals(self: *Self, obj: ?Object) bool {
        return Object.equals(Object.of(&self.base), obj);
    }
    

    pub fn hashCode(self: *Self) i32 {
        return Object.hashCode(Object.of(&self.base));
    }
};

