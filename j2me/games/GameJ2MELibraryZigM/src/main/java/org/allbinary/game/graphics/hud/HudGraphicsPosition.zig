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
// package org.allbinary.game.graphics.hud

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const GPoint = @import("org/allbinary/graphics/GPoint.zig").GPoint;
const PointFactory = @import("org/allbinary/graphics/PointFactory.zig").PointFactory;

pub const HudGraphicsPosition = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.game.graphics.hud.HudGraphicsPosition";
    pub const java_virtual = true;
    jdynamic: ?Object = null,
    anchor: i32 = 0,
    point: ?*GPoint = null,
    pub var NULL_HUD_GRAPHICS_POSITION: ?*HudGraphicsPosition = null;

    // Static fields with runtime initializers: call staticInit once at startup
    pub fn staticInit() void {
        NULL_HUD_GRAPHICS_POSITION = Inheritance.callStatic(HudGraphicsPosition, "create2", .{ Inheritance.fieldPointer(PointFactory.getInstance().?, "ZERO_ZERO").*, 9 });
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
        this.anchor = 0;
        this.point = Inheritance.upcast(?*GPoint, Inheritance.fieldPointer(PointFactory.getInstance().?, "ZERO_ZERO").*);
    }
    

    pub fn create2(point: ?*GPoint, anchor: i32) *Self {
        Self.jclinit();
        const this = allocator.create(Self) catch unreachable;
        this.* = .{};
        Inheritance.setDynamic(this);
        this.jinit2(point, anchor);
        return this;
    }

    pub fn jinit2(this: *Self, point: ?*GPoint, anchor: i32) void {
        _ = &this;
        this.initFields();
        _ = Inheritance.call(this, "setAnchor", .{ anchor });
        _ = Inheritance.call(this, "setPoint", .{ point });
    }
    

    pub fn getAnchor(self: *Self) i32 {
        return self.anchor;
    }
    

    pub fn setAnchor(self: *Self, anchor: i32) void {
        self.anchor = anchor;
    }
    

    pub fn getPoint(self: *Self) ?*GPoint {
        return Inheritance.upcast(?*GPoint, self.point);
    }
    

    pub fn setPoint(self: *Self, point: ?*GPoint) void {
        self.point = point;
    }
};

