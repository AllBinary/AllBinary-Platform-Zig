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
// package org.allbinary.game.input

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const StringUtil = @import("org/allbinary/logic/string/StringUtil.zig").StringUtil;
const Input = @import("org/allbinary/game/input/Input.zig").Input;
const InputFactory = @import("org/allbinary/game/input/InputFactory.zig").InputFactory;

pub const PCGameKey = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.game.input.PCGameKey";
    base: Input = undefined,
    

    pub fn create2(keyCode: i32, name: ?*String) *Self {
        const this = allocator.create(Self) catch unreachable;
        this.* = .{};
        Inheritance.setDynamic(this);
        this.jinit2(keyCode, name);
        return this;
    }

    pub fn jinit2(this: *Self, keyCode: i32, name: ?*String) void {
        _ = &this;
        Inheritance.construct(&this.base, "create2", .{ keyCode, name });
        const id: i32 = Inheritance.call(this, "getId", .{  });
        if (id >= 0) {
            _ = Inheritance.call(InputFactory.getInstance().?, "add", .{ id, this });
        }
        Inheritance.bindOverrides(this);
    }
    

    pub fn toString(self: *Self) ?*String {
        return Inheritance.upcast(?*String, String.plus(String.literal("PCGameKey: "), String.valueOf(&self.base)));
    }
    

    pub fn getString(keyCode: i32) ?*String {
        const input: ?*Input = Inheritance.upcast(?*Input, Inheritance.call(InputFactory.getInstance().?, "getInstanceById", .{ keyCode }));
        if (!Object.isNull(input)) {
            return Inheritance.upcast(?*String, Inheritance.call(input.?, "getName", .{  }));
        } else {
            return Inheritance.upcast(?*String, Inheritance.upcast(?*String, Inheritance.fieldPointer(StringUtil.getInstance().?, "EMPTY_STRING").*));
        }
    }
};

