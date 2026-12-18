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
const TouchScreenType = @import("org/allbinary/input/motion/button/TouchScreenType.zig").TouchScreenType;
const TouchScreenTypesFactory = @import("org/allbinary/input/motion/button/TouchScreenTypesFactory.zig").TouchScreenTypesFactory;

pub const TouchScreenFactory = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.input.motion.button.TouchScreenFactory";
    pub const java_virtual = true;
    jdynamic: ?Object = null,
    multiTouch: bool = false,
    touch: bool = false,
    touchScreenType: ?*TouchScreenType = null,
    var SINGLETON: ?*TouchScreenFactory = null;

    // Static fields with runtime initializers: call staticInit once at startup
    pub fn staticInit() void {
        SINGLETON = TouchScreenFactory.create();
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
        this.multiTouch = false;
        this.touch = false;
        this.touchScreenType = Inheritance.upcast(?*TouchScreenType, Inheritance.fieldPointer(TouchScreenTypesFactory.getInstance().?, "NOTOUCH").*);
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
    

    pub fn getInstance() ?*TouchScreenFactory {
        Self.jclinit();
        return Inheritance.upcast(?*TouchScreenFactory, Inheritance.upcast(?*TouchScreenFactory, TouchScreenFactory.SINGLETON));
    }
    

    pub fn isMultiTouch(self: *Self) bool {
        return self.multiTouch;
    }
    

    pub fn setTouch(self: *Self, touch: bool) void {
        _ = touch;
        _ = &self;
    }
    

    pub fn isTouch(self: *Self) bool {
        return self.touch;
    }
    

    pub fn getTouchScreenType(self: *Self) ?*TouchScreenType {
        return Inheritance.upcast(?*TouchScreenType, self.touchScreenType);
    }
};

