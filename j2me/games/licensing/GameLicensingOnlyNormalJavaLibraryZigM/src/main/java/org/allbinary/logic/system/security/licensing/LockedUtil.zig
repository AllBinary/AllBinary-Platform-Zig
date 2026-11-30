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
// package org.allbinary.logic.system.security.licensing

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const LockableFeature = @import("org/allbinary/logic/system/security/licensing/LockableFeature.zig").LockableFeature;
const LockedUtilInterface = @import("org/allbinary/logic/system/security/licensing/LockedUtilInterface.zig").LockedUtilInterface;

pub const LockedUtil = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.logic.system.security.licensing.LockedUtil";
    pub const java_interfaces = .{ LockedUtilInterface };
    // Implements LockedUtilInterface
    var instance: ?*LockedUtil = null;

    // Static fields with runtime initializers: call staticInit once at startup
    pub fn staticInit() void {
        instance = LockedUtil.create();
    }

    var jclinit_done: bool = false;
    pub fn jclinit() void {
        if (jclinit_done) return;
        jclinit_done = true;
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
    

    pub fn getInstance() ?*LockedUtil {
        Self.jclinit();
        return Inheritance.upcast(?*LockedUtil, Inheritance.upcast(?*LockedUtil, LockedUtil.instance));
    }
    

    pub fn isLocked(self: *Self) bool {
        _ = &self;
        return false;
    }
    

    pub fn isLockedFeature(self: *Self, lockableFeatrue: ?*LockableFeature) bool {
        _ = lockableFeatrue;
        _ = &self;
        return false;
    }
};

