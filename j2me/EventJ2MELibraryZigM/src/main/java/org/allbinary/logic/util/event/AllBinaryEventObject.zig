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
// package org.allbinary.logic.util.event

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const JsType = @import("jsinterop/annotations/JsType.zig").JsType;
const NullUtil = @import("org/allbinary/logic/NullUtil.zig").NullUtil;
const JsMethod = @import("jsinterop/annotations/JsMethod.zig").JsMethod;
const JsConstructor = @import("jsinterop/annotations/JsConstructor.zig").JsConstructor;
const JsProperty = @import("jsinterop/annotations/JsProperty.zig").JsProperty;

pub const AllBinaryEventObject = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.logic.util.event.AllBinaryEventObject";
    pub const java_virtual = true;
    jdynamic: ?Object = null,
    source: ?Object = null,
    pub var NULL_EVENT: ?*AllBinaryEventObject = null;

    // Static fields with runtime initializers: call staticInit once at startup
    pub fn staticInit() void {
        NULL_EVENT = Inheritance.callStatic(AllBinaryEventObject, "create1", .{ Inheritance.fieldPointer(NullUtil.getInstance().?, "NULL_OBJECT").* });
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
        _ = this;
        
    }
    

    pub fn create1(anyType: ?Object) *Self {
        Self.jclinit();
        const this = allocator.create(Self) catch unreachable;
        this.* = .{};
        Inheritance.setDynamic(this);
        this.jinit1(anyType);
        return this;
    }

    pub fn jinit1(this: *Self, anyType: ?Object) void {
        _ = &this;
        this.initFields();
        this.source = anyType;
    }
    

    pub fn getSource(self: *Self) ?Object {
        return Inheritance.upcast(?Object, self.source);
    }
    

    pub fn setSource(self: *Self, source: ?Object) void {
        self.source = source;
    }
};

