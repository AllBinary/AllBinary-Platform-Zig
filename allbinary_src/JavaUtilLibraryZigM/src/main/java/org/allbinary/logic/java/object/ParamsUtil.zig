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
// package org.allbinary.logic.java.anyType

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const StringMaker = @import("org/allbinary/logic/string/StringMaker.zig").StringMaker;
const Class = @import("java/lang/Class.zig").Class;

pub const ParamsUtil = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.logic.java.anyType.ParamsUtil";
    

    pub fn create() *Self {
        const this = allocator.create(Self) catch unreachable;
        this.* = .{};
        Inheritance.setDynamic(this);
        this.jinit();
        return this;
    }

    pub fn jinit(this: *Self) void {
        _ = &this;
    }
    

    pub fn viewParams(params: []?*anyopaque) ?*String {
        if (!Object.isNull(params)) {
            const stringBuffer: ?*StringMaker = StringMaker.create();
            {
                var index: i32 = 0;
                while (index < @as(i32, @intCast(params.len))) : (index += 1) {
                _ = Inheritance.call(stringBuffer.?, "append", .{ String.literal(" ") });
                _ = Inheritance.call(stringBuffer.?, "append", .{ String.fromBytes(@as(*const Object.Class, @ptrCast(@alignCast(params[@intCast(index)].?))).name) });
                }
            }
            return Inheritance.upcast(?*String, Object.toString(Object.of(stringBuffer)));
        } else {
            return String.literal("Params Null");
        }
    }
};

