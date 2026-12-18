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
// package org.allbinary.logic.string

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const TsUtil = @import("org/allbinary/TsUtil.zig").TsUtil;
const StringUtil = @import("org/allbinary/logic/string/StringUtil.zig").StringUtil;

pub const StringValidationUtil = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.logic.string.StringValidationUtil";
    pub const java_virtual = true;
    jdynamic: ?Object = null,
    stringUtil: ?*StringUtil = null,
    tsUtil: ?*TsUtil = null,
    var instance: ?*StringValidationUtil = null;

    // Static fields with runtime initializers: call staticInit once at startup
    pub fn staticInit() void {
        instance = StringValidationUtil.create();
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

    fn initFields(this: *Self) void {
        this.stringUtil = Inheritance.upcast(?*StringUtil, StringUtil.getInstance());
        this.tsUtil = Inheritance.upcast(?*TsUtil, TsUtil.getInstance());
    }
    

    pub fn getInstance() ?*StringValidationUtil {
        Self.jclinit();
        return Inheritance.upcast(?*StringValidationUtil, Inheritance.upcast(?*StringValidationUtil, StringValidationUtil.instance));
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
        this.initFields();
    }
    

    pub fn containsSpaces(self: *Self, value: ?*String) bool {
        _ = &self;
        if (Inheritance.arithmetic(.greater_equal, Inheritance.call(value.?, "indexOf", .{ ' ' }), 0)) {
            return true;
        }
        return false;
    }
    

    pub fn isNumber(self: *Self, value: ?*String) bool {
        var numberOfDecimalPoints: i32 = 0;
        {
            var index: i32 = 0;
            while (index < Inheritance.call(value.?, "length", .{  })) : (index += 1) {
            const digit: u16 = Inheritance.call(value.?, "charAt", .{ index });
            if (!Inheritance.call(self, "isNumberFromChar", .{ digit }) and digit != '.') {
                return false;
            }
            if (digit == '.') {
                numberOfDecimalPoints += 1;
                if (numberOfDecimalPoints > 1) {
                    return false;
                }
            }
            }
        }
        return true;
    }
    

    pub fn isNumberFromChar(self: *Self, digit: u16) bool {
        _ = &self;
        if (digit != '0' and digit != '1' and digit != '2' and digit != '3' and digit != '4' and digit != '5' and digit != '6' and digit != '7' and digit != '8' and digit != '9') {
            return false;
        }
        return true;
    }
    

    pub fn isValidRequired(self: *Self, value: ?*String, min: i32, max: i32) bool {
        _ = &self;
        if (Inheritance.call(value.?, "length", .{  }) < min or Inheritance.call(value.?, "length", .{  }) > max) {
            return false;
        }
        return true;
    }
    

    pub fn isValidRequiredNumber(self: *Self, value: ?*String, min: i32, max: i32) bool {
        if (Inheritance.call(self, "isEmpty", .{ value }) or Inheritance.call(value.?, "length", .{  }) < min or Inheritance.call(value.?, "length", .{  }) > max) {
            return false;
        }
        if (!Inheritance.call(self, "isNumber", .{ value })) {
            return false;
        }
        return true;
    }
    

    pub fn isValidNotRequired(self: *Self, value: ?*String, min: i32, max: i32) bool {
        _ = &self;
        if (Inheritance.call(value.?, "length", .{  }) > 0) {
            if (Inheritance.call(value.?, "length", .{  }) < min or Inheritance.call(value.?, "length", .{  }) > max) {
                return false;
            }
        }
        return true;
    }
    

    pub fn isValidNotRequiredNumber(self: *Self, value: ?*String, min: i32, max: i32) bool {
        if (Inheritance.call(value.?, "length", .{  }) > 0) {
            if (Inheritance.call(self.tsUtil.?, "compareTo", .{ value, Inheritance.fieldPointer(self.stringUtil.?, "NULL_STRING").* }) == 0 or Inheritance.call(value.?, "length", .{  }) < min or Inheritance.call(value.?, "length", .{  }) > max) {
                return false;
            }
            if (!Inheritance.call(self, "isNumber", .{ value })) {
                return false;
            }
        }
        return true;
    }
    

    pub fn isEmpty(self: *Self, string: ?*String) bool {
        if (Inheritance.call(self.tsUtil.?, "compareTo", .{ string, Inheritance.fieldPointer(self.stringUtil.?, "NULL_STRING").* }) != 0 and Inheritance.call(self.tsUtil.?, "compareTo", .{ string, Inheritance.fieldPointer(self.stringUtil.?, "EMPTY_STRING").* }) != 0) {
            return false;
        } else {
            return true;
        }
    }
};

