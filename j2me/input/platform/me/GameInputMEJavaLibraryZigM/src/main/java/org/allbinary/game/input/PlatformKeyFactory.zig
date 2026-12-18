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
const NullUtil = @import("org/allbinary/logic/NullUtil.zig").NullUtil;
const Input = @import("org/allbinary/game/input/Input.zig").Input;
const J2MEGameKey = @import("org/allbinary/game/input/J2MEGameKey.zig").J2MEGameKey;
const J2MEKeyFactory = @import("org/allbinary/game/input/J2MEKeyFactory.zig").J2MEKeyFactory;

pub const PlatformKeyFactory = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.game.input.PlatformKeyFactory";
    pub const java_virtual = true;
    jdynamic: ?Object = null,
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
    }
    

    pub fn getInstance() ?*PlatformKeyFactory {
        Self.jclinit();
        if (Object.same(PlatformKeyFactory.instance, Inheritance.fieldPointer(NullUtil.getInstance().?, "NULL_OBJECT").*)) {
            PlatformKeyFactory.instance = Inheritance.upcast(@TypeOf(PlatformKeyFactory.instance), PlatformKeyFactory.create());
        }
        return Inheritance.upcast(?*PlatformKeyFactory, Inheritance.upcast(?*PlatformKeyFactory, Inheritance.cast(?*PlatformKeyFactory, PlatformKeyFactory.instance)));
    }
    

    pub fn getString(self: *Self, keyCode: i32) ?*String {
        _ = &self;
        return Inheritance.upcast(?*String, Inheritance.callStatic(J2MEGameKey, "getString", .{ keyCode }));
    }
    

    pub fn isSubmission(self: *Self, input: ?*Input) bool {
        _ = &self;
        return Inheritance.call(J2MEKeyFactory.getInstance().?, "isSubmission", .{ input });
    }
    

    pub fn isDelete(self: *Self, input: ?*Input) bool {
        _ = &self;
        return Inheritance.call(J2MEKeyFactory.getInstance().?, "isDelete", .{ input });
    }
    

    pub fn isBackSpace(self: *Self, input: ?*Input) bool {
        _ = &self;
        return Inheritance.call(J2MEKeyFactory.getInstance().?, "isBackSpace", .{ input });
    }
    

    pub fn isLeft(self: *Self, input: ?*Input) bool {
        _ = &self;
        return Inheritance.call(J2MEKeyFactory.getInstance().?, "isLeft", .{ input });
    }
    

    pub fn isRight(self: *Self, input: ?*Input) bool {
        _ = &self;
        return Inheritance.call(J2MEKeyFactory.getInstance().?, "isRight", .{ input });
    }
    

    pub fn isUp(self: *Self, input: ?*Input) bool {
        _ = &self;
        return Inheritance.call(J2MEKeyFactory.getInstance().?, "isUp", .{ input });
    }
    

    pub fn isDown(self: *Self, input: ?*Input) bool {
        _ = &self;
        return Inheritance.call(J2MEKeyFactory.getInstance().?, "isDown", .{ input });
    }
    

    pub fn isEnter(self: *Self, input: ?*Input) bool {
        _ = &self;
        return Inheritance.call(J2MEKeyFactory.getInstance().?, "isEnter", .{ input });
    }
};

