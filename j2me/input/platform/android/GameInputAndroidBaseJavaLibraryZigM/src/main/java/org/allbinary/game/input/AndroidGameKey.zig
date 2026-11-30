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

pub const AndroidGameKey = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.game.input.AndroidGameKey";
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
        const inputFactory: ?*InputFactory = Inheritance.upcast(?*InputFactory, InputFactory.getInstance());
        Inheritance.fieldPointer(inputFactory.?, "inputIntegerArray").*[@intCast(Inheritance.receiver(this, "getId").getId())] = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(inputFactory.?, "inputIntegerArray").*[@intCast(Inheritance.receiver(this, "getId").getId())]), this);
        Inheritance.bindOverrides(this);
    }
    

    pub fn toString(self: *Self) ?*String {
        return Inheritance.upcast(?*String, String.plus(String.literal("AndroidGameKey: "), String.valueOf(&self.base)));
    }
    

    pub fn getString(keyCode: i32) ?*String {
        const input: ?*Input = Inheritance.upcast(?*Input, Inheritance.call(InputFactory.getInstance().?, "getInstanceById", .{ keyCode }));
        if (!Object.isNull(input)) {
            return Inheritance.upcast(?*String, input.?.getName());
        } else {
            return Inheritance.upcast(?*String, Inheritance.upcast(?*String, Inheritance.fieldPointer(StringUtil.getInstance().?, "EMPTY_STRING").*));
        }
    }
};

