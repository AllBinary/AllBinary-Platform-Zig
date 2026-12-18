// 
// AllBinary Open License Version 1 
// Copyright (c) 2022 AllBinary 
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
// package org.allbinary.game.layer

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const Graphics = @import("javax/microedition/lcdui/Graphics.zig").Graphics;
const GPoint = @import("org/allbinary/graphics/GPoint.zig").GPoint;
const Layer = @import("org/allbinary/layer/Layer.zig").Layer;

pub const LinePathAnimation = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.game.layer.LinePathAnimation";
    pub const java_virtual = true;
    jdynamic: ?Object = null,
    var instance: ?*LinePathAnimation = null;

    // Static fields with runtime initializers: call staticInit once at startup
    pub fn staticInit() void {
        instance = LinePathAnimation.create();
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
    

    pub fn getInstance() ?*LinePathAnimation {
        Self.jclinit();
        return Inheritance.upcast(?*LinePathAnimation, Inheritance.upcast(?*LinePathAnimation, LinePathAnimation.instance));
    }
    

    pub fn paint(self: *Self, graphics: ?*Graphics, point: ?*GPoint, nextPoint: ?*GPoint, tiledLayer: ?*Layer) void {
        _ = tiledLayer;
        _ = &self;
        _ = Inheritance.call(graphics.?, "drawLine", .{ Inheritance.call(nextPoint.?, "getX", .{  }), Inheritance.call(nextPoint.?, "getY", .{  }), Inheritance.call(point.?, "getX", .{  }), Inheritance.call(point.?, "getY", .{  }) });
    }
};

