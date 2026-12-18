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
// package org.allbinary.graphics.color

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const Graphics = @import("javax/microedition/lcdui/Graphics.zig").Graphics;
const BasicColor = @import("org/allbinary/graphics/color/BasicColor.zig").BasicColor;

pub const BasicColorSetUtil = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.graphics.color.BasicColorSetUtil";
    pub const java_numeric_methods = .{ .{ "setBasicColorP3", "setBasicColorP3" }, };
    pub const java_virtual = true;
    jdynamic: ?Object = null,
    var instance: ?*BasicColorSetUtil = null;

    // Static fields with runtime initializers: call staticInit once at startup
    pub fn staticInit() void {
        instance = BasicColorSetUtil.create();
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
    

    pub fn getInstance() ?*BasicColorSetUtil {
        Self.jclinit();
        return Inheritance.upcast(?*BasicColorSetUtil, Inheritance.upcast(?*BasicColorSetUtil, BasicColorSetUtil.instance));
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
    

    pub fn setBasicColorP(self: *Self, graphics: ?*Graphics, basicColor: ?*BasicColor) void {
        _ = &self;
        _ = Inheritance.call(graphics.?, "setColor", .{ Inheritance.call(basicColor.?, "intValue", .{  }) });
    }
    

    pub fn setBasicColorP3(self: *Self, graphics: ?*Graphics, basicColor: ?*BasicColor, value: i32) void {
        _ = basicColor;
        _ = &self;
        _ = Inheritance.call(graphics.?, "setColor", .{ value });
    }
};

