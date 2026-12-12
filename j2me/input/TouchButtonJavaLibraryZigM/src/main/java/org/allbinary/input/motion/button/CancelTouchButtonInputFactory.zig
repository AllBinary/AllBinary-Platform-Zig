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
// package org.allbinary.input.motion.button

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const InputFactory = @import("org/allbinary/game/input/InputFactory.zig").InputFactory;
const NullUtil = @import("org/allbinary/logic/NullUtil.zig").NullUtil;
const BasicTouchInputFactory = @import("org/allbinary/input/motion/button/BasicTouchInputFactory.zig").BasicTouchInputFactory;
const TouchButtonInput = @import("org/allbinary/input/motion/button/TouchButtonInput.zig").TouchButtonInput;

pub const CancelTouchButtonInputFactory = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.input.motion.button.CancelTouchButtonInputFactory";
    cancelInputArray: []?*TouchButtonInput = &.{},
    var instance: ?Object = null;

    // Static fields with runtime initializers: call staticInit once at startup
    pub fn staticInit() void {
        instance = Inheritance.upcast(?Object, Inheritance.fieldPointer(NullUtil.getInstance().?, "NULL_OBJECT").*);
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
        this.cancelInputArray = array_N65879: { const array_N65879_array = allocator.alloc(?*TouchButtonInput, @intCast(Inheritance.fieldPointer(InputFactory.getInstance().?, "MAX").*)) catch unreachable; @memset(array_N65879_array, null); break :array_N65879 array_N65879_array; };
    }
    

    pub fn getInstance() ?*CancelTouchButtonInputFactory {
        Self.jclinit();
        if (Object.same(CancelTouchButtonInputFactory.instance, Inheritance.fieldPointer(NullUtil.getInstance().?, "NULL_OBJECT").*)) {
            CancelTouchButtonInputFactory.instance = Inheritance.upcast(@TypeOf(CancelTouchButtonInputFactory.instance), CancelTouchButtonInputFactory.create());
        }
        return Inheritance.upcast(?*CancelTouchButtonInputFactory, Inheritance.upcast(?*CancelTouchButtonInputFactory, Inheritance.cast(?*CancelTouchButtonInputFactory, CancelTouchButtonInputFactory.instance)));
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
        const basicTouchInputFactory: ?*BasicTouchInputFactory = Inheritance.upcast(?*BasicTouchInputFactory, BasicTouchInputFactory.getInstance());
        {
            var index: i32 = @as(i32, @intCast(this.cancelInputArray.len)) - 1;
            while (index >= 0) : (index -= 1) {
            this.cancelInputArray[@intCast(index)] = Inheritance.upcast(@TypeOf(this.cancelInputArray[@intCast(index)]), Inheritance.fieldPointer(basicTouchInputFactory.?, "NONE").*);
            }
        }
        this.cancelInputArray[@intCast(Inheritance.receiverOf(Inheritance.fieldPointer(basicTouchInputFactory.?, "UP").*.?, "getSourceId").getSourceId())] = Inheritance.upcast(@TypeOf(this.cancelInputArray[@intCast(Inheritance.receiverOf(Inheritance.fieldPointer(basicTouchInputFactory.?, "UP").*.?, "getSourceId").getSourceId())]), Inheritance.fieldPointer(basicTouchInputFactory.?, "DOWN").*);
        this.cancelInputArray[@intCast(Inheritance.receiverOf(Inheritance.fieldPointer(basicTouchInputFactory.?, "DOWN").*.?, "getSourceId").getSourceId())] = Inheritance.upcast(@TypeOf(this.cancelInputArray[@intCast(Inheritance.receiverOf(Inheritance.fieldPointer(basicTouchInputFactory.?, "DOWN").*.?, "getSourceId").getSourceId())]), Inheritance.fieldPointer(basicTouchInputFactory.?, "UP").*);
        this.cancelInputArray[@intCast(Inheritance.receiverOf(Inheritance.fieldPointer(basicTouchInputFactory.?, "LEFT").*.?, "getSourceId").getSourceId())] = Inheritance.upcast(@TypeOf(this.cancelInputArray[@intCast(Inheritance.receiverOf(Inheritance.fieldPointer(basicTouchInputFactory.?, "LEFT").*.?, "getSourceId").getSourceId())]), Inheritance.fieldPointer(basicTouchInputFactory.?, "RIGHT").*);
        this.cancelInputArray[@intCast(Inheritance.receiverOf(Inheritance.fieldPointer(basicTouchInputFactory.?, "RIGHT").*.?, "getSourceId").getSourceId())] = Inheritance.upcast(@TypeOf(this.cancelInputArray[@intCast(Inheritance.receiverOf(Inheritance.fieldPointer(basicTouchInputFactory.?, "RIGHT").*.?, "getSourceId").getSourceId())]), Inheritance.fieldPointer(basicTouchInputFactory.?, "LEFT").*);
    }
    

    pub fn getCancel(self: *Self, touchButtonInput: ?*TouchButtonInput) ?*TouchButtonInput {
        return Inheritance.upcast(?*TouchButtonInput, self.cancelInputArray[@intCast(Inheritance.receiver(touchButtonInput.?, "getSourceId").getSourceId())]);
    }
};

