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
// package org.allbinary.input.motion.gesture

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const Input = @import("org/allbinary/game/input/Input.zig").Input;
const InputFactory = @import("org/allbinary/game/input/InputFactory.zig").InputFactory;

pub const MotionGestureInput = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.input.motion.gesture.MotionGestureInput";
    base: Input = undefined,
    

    pub fn create2(id: i32, name: ?*String) *Self {
        const this = allocator.create(Self) catch unreachable;
        this.* = .{};
        Inheritance.setDynamic(this);
        this.jinit2(id, name);
        return this;
    }

    pub fn jinit2(this: *Self, id: i32, name: ?*String) void {
        _ = &this;
        Inheritance.construct(&this.base, "create2", .{ id, name });
        const inputFactory: ?*InputFactory = Inheritance.upcast(?*InputFactory, InputFactory.getInstance());
        _ = Inheritance.call(inputFactory.?, "add", .{ Inheritance.receiver(this, "getId").getId(), this });
        Inheritance.bindOverrides(this);
    }
};

