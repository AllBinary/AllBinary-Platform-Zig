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
// package org.allbinary.media.graphics.geography.map

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const AllBinaryGameCanvas = @import("org/allbinary/game/displayable/canvas/AllBinaryGameCanvas.zig").AllBinaryGameCanvas;
const BasicColor = @import("org/allbinary/graphics/color/BasicColor.zig").BasicColor;
const BasicColorFactory = @import("org/allbinary/graphics/color/BasicColorFactory.zig").BasicColorFactory;
const BasicGeographicMap = @import("org/allbinary/media/graphics/geography/map/BasicGeographicMap.zig").BasicGeographicMap;
const GeographicMapCompositeInterface = @import("org/allbinary/media/graphics/geography/map/GeographicMapCompositeInterface.zig").GeographicMapCompositeInterface;

pub const ColorFromEventUtil = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.media.graphics.geography.map.ColorFromEventUtil";
    pub const java_virtual = true;
    jdynamic: ?Object = null,
    YELLOW: ?*BasicColor = null,
    COLOR_INT: i32 = 0,
    var instance: ?*ColorFromEventUtil = null;

    // Static fields with runtime initializers: call staticInit once at startup
    pub fn staticInit() void {
        instance = ColorFromEventUtil.create();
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
        this.YELLOW = Inheritance.upcast(?*BasicColor, BasicColorFactory.getInstance().?.YELLOW);
        this.COLOR_INT = Inheritance.call(this.YELLOW.?, "intValue", .{  });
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
    

    pub fn getInstance() ?*ColorFromEventUtil {
        Self.jclinit();
        return Inheritance.upcast(?*ColorFromEventUtil, Inheritance.upcast(?*ColorFromEventUtil, ColorFromEventUtil.instance));
    }
    

    pub fn getForegroundColor(self: *Self, gameCanvasInterface: ?*AllBinaryGameCanvas) ?*BasicColor {
        var color: ?*BasicColor = self.YELLOW;
        const geographicMapCompositeInterface: ?*GeographicMapCompositeInterface = Inheritance.upcast(?*GeographicMapCompositeInterface, Inheritance.cast(?*GeographicMapCompositeInterface, Inheritance.call(gameCanvasInterface.?, "getLayerManager", .{  })));
        const geographicMapInterface: ?*BasicGeographicMap = Inheritance.upcast(?*BasicGeographicMap, Inheritance.call(geographicMapCompositeInterface.?, "getGeographicMapInterface", .{  })[@intCast(0)]);
        if (!Object.isNull(geographicMapInterface)) {
            const foregroundBasicColor: ?*BasicColor = Inheritance.upcast(?*BasicColor, Inheritance.call(geographicMapInterface.?, "getForegroundBasicColor", .{  }));
            color = foregroundBasicColor;
        }
        return Inheritance.upcast(?*BasicColor, color);
    }
};

