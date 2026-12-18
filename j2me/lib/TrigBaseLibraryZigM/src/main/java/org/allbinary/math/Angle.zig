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
// package org.allbinary.math

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const JsType = @import("jsinterop/annotations/JsType.zig").JsType;
const JsMethod = @import("jsinterop/annotations/JsMethod.zig").JsMethod;
const JsConstructor = @import("jsinterop/annotations/JsConstructor.zig").JsConstructor;

pub const Angle = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.math.Angle";
    pub const java_virtual = true;
    jdynamic: ?Object = null,
    value: i16 = 0,

    fn initFields(this: *Self) void {
        _ = this;
        
    }
    

    pub fn create1(angle: i16) *Self {
        const this = allocator.create(Self) catch unreachable;
        this.* = .{};
        Inheritance.setDynamic(this);
        this.jinit1(angle);
        return this;
    }

    pub fn jinit1(this: *Self, angle: i16) void {
        _ = &this;
        this.initFields();
        this.value = angle;
    }
    

    pub fn getValue(self: *Self) i16 {
        return self.value;
    }
};

