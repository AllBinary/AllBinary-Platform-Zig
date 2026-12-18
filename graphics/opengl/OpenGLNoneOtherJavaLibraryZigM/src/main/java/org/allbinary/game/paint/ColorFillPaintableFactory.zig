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
// package org.allbinary.game.paint

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const BasicColor = @import("org/allbinary/graphics/color/BasicColor.zig").BasicColor;
const GenericOperatingSystem = @import("org/allbinary/logic/system/os/GenericOperatingSystem.zig").GenericOperatingSystem;
const OperatingSystemFactory = @import("org/allbinary/logic/system/os/OperatingSystemFactory.zig").OperatingSystemFactory;
const ColorFillBasePaintable = @import("org/allbinary/game/paint/ColorFillBasePaintable.zig").ColorFillBasePaintable;
const ColorFillPaintable = @import("org/allbinary/game/paint/ColorFillPaintable.zig").ColorFillPaintable;
const OverScanColorFillPaintable = @import("org/allbinary/game/paint/OverScanColorFillPaintable.zig").OverScanColorFillPaintable;

pub const ColorFillPaintableFactory = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.game.paint.ColorFillPaintableFactory";
    pub const java_virtual = true;
    jdynamic: ?Object = null,
    var instance: ?*ColorFillPaintableFactory = null;

    // Static fields with runtime initializers: call staticInit once at startup
    pub fn staticInit() void {
        instance = ColorFillPaintableFactory.create();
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
    

    pub fn getInstance() ?*ColorFillPaintableFactory {
        Self.jclinit();
        return Inheritance.upcast(?*ColorFillPaintableFactory, Inheritance.upcast(?*ColorFillPaintableFactory, ColorFillPaintableFactory.instance));
    }
    

    pub fn getInstance2(self: *Self, basicColor: ?*BasicColor, forThreedCanvas: bool) ?*ColorFillBasePaintable {
        _ = forThreedCanvas;
        _ = &self;
        const operatingSystem: ?*GenericOperatingSystem = Inheritance.upcast(?*GenericOperatingSystem, Inheritance.call(OperatingSystemFactory.getInstance().?, "getOperatingSystemInstance", .{  }));
        if (Inheritance.call(operatingSystem.?, "isOverScan", .{  })) {
            return Inheritance.upcast(?*ColorFillBasePaintable, Inheritance.callStatic(OverScanColorFillPaintable, "create1", .{ basicColor }));
        } else {
            return Inheritance.upcast(?*ColorFillBasePaintable, Inheritance.callStatic(ColorFillPaintable, "create1", .{ basicColor }));
        }
    }
};

