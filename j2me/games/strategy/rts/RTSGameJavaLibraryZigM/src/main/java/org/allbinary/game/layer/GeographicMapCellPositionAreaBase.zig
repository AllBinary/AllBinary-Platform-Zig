// 
// AllBinary Open License Version 1 
// Copyright (c) 2025 AllBinary 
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
const BasicGeographicMap = @import("org/allbinary/media/graphics/geography/map/BasicGeographicMap.zig").BasicGeographicMap;
const GeographicMapCellPosition = @import("org/allbinary/media/graphics/geography/map/GeographicMapCellPosition.zig").GeographicMapCellPosition;
const BasicArrayList = @import("org/allbinary/util/BasicArrayList.zig").BasicArrayList;
const GeographicMapCellPositionAreaInterface = @import("org/allbinary/game/layer/GeographicMapCellPositionAreaInterface.zig").GeographicMapCellPositionAreaInterface;
const Exception = @import("java/lang/Exception.zig").Exception;
const RuntimeException = @import("java/lang/RuntimeException.zig").RuntimeException;

pub const GeographicMapCellPositionAreaBase = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.game.layer.GeographicMapCellPositionAreaBase";
    pub const java_virtual = true;
    pub const java_interfaces = .{ GeographicMapCellPositionAreaInterface };
    jdynamic: ?Object = null,
    // Implements GeographicMapCellPositionAreaInterface
    pub var NULL_GEOGRPAHIC_MAP_POSITION_AREA_BASE: ?*GeographicMapCellPositionAreaBase = null;

    // Static fields with runtime initializers: call staticInit once at startup
    pub fn staticInit() void {
        NULL_GEOGRPAHIC_MAP_POSITION_AREA_BASE = GeographicMapCellPositionAreaBase.create();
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
    

    pub fn getNextSurroundingGeographicMapCellPosition(self: *Self) ?*GeographicMapCellPosition {
        _ = &self;
        std.debug.panic("{any}", .{error.RuntimeException});
    }
    

    pub fn getOccupyingGeographicMapCellPositionList(self: *Self) ?*BasicArrayList {
        _ = &self;
        std.debug.panic("{any}", .{error.RuntimeException});
    }
    

    pub fn getSurroundingGeographicMapCellPositionList(self: *Self) ?*BasicArrayList {
        _ = &self;
        std.debug.panic("{any}", .{error.RuntimeException});
    }
    

    // throws Exception
    pub fn update(self: *Self, geographicMapInterface: ?*BasicGeographicMap) void {
        _ = geographicMapInterface;
        _ = &self;
        std.debug.panic("{any}", .{error.RuntimeException});
    }
};

