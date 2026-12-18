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
// package org.allbinary.game.combat.destroy

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const CommonStrings = @import("org/allbinary/string/CommonStrings.zig").CommonStrings;
const DestroyableInterface = @import("org/allbinary/game/combat/destroy/DestroyableInterface.zig").DestroyableInterface;
const Exception = @import("java/lang/Exception.zig").Exception;

pub const DestroyableBaseBehavior = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.game.combat.destroy.DestroyableBaseBehavior";
    pub const java_virtual = true;
    pub const java_interfaces = .{ DestroyableInterface };
    jdynamic: ?Object = null,
    // Implements DestroyableInterface
    var instance: ?*DestroyableBaseBehavior = null;

    // Static fields with runtime initializers: call staticInit once at startup
    pub fn staticInit() void {
        instance = DestroyableBaseBehavior.create();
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
    

    pub fn getInstance() ?*DestroyableBaseBehavior {
        Self.jclinit();
        return Inheritance.upcast(?*DestroyableBaseBehavior, Inheritance.upcast(?*DestroyableBaseBehavior, DestroyableBaseBehavior.instance));
    }
    

    pub fn getName(self: *Self) ?*String {
        return Inheritance.upcast(?*String, String.fromBytes(@as(*const Object.Class, @ptrCast(@alignCast(@as(?*anyopaque, @ptrCast(@constCast(Object.of(self).?.class))).?))).name));
    }
    

    // throws Exception
    pub fn isDestroyed(self: *Self) bool {
        _ = &self;
        std.debug.panic("{any}", .{exception: { _ = .{ Inheritance.fieldPointer(CommonStrings.getInstance().?, "NOT_IMPLEMENTED").* }; break :exception error.Exception; }});
    }
    

    pub fn setDestroyed(self: *Self, destroyed: bool) void {
        _ = destroyed;
        _ = &self;
    }
};

