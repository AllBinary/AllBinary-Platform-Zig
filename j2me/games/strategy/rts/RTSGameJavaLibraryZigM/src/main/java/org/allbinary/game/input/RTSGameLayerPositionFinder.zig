// 
// AllBinary Open License Version 1 
// Copyright (c) 2003 AllBinary 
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
const AllBinaryLayer = @import("org/allbinary/layer/AllBinaryLayer.zig").AllBinaryLayer;
const GeographicMapCellPosition = @import("org/allbinary/media/graphics/geography/map/GeographicMapCellPosition.zig").GeographicMapCellPosition;
const DropCellPositionHistory = @import("org/allbinary/media/graphics/geography/map/drop/DropCellPositionHistory.zig").DropCellPositionHistory;
const LayerPositionFinderInterface = @import("org/allbinary/game/input/LayerPositionFinderInterface.zig").LayerPositionFinderInterface;

pub const RTSGameLayerPositionFinder = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.game.input.RTSGameLayerPositionFinder";
    pub const java_virtual = true;
    pub const java_interfaces = .{ LayerPositionFinderInterface };
    jdynamic: ?Object = null,
    // Implements LayerPositionFinderInterface
    var instance: ?*RTSGameLayerPositionFinder = null;

    // Static fields with runtime initializers: call staticInit once at startup
    pub fn staticInit() void {
        instance = RTSGameLayerPositionFinder.create();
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
    

    pub fn getInstance() ?*RTSGameLayerPositionFinder {
        Self.jclinit();
        return Inheritance.upcast(?*RTSGameLayerPositionFinder, Inheritance.upcast(?*RTSGameLayerPositionFinder, RTSGameLayerPositionFinder.instance));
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
    

    pub fn getLayerInterface(self: *Self, geographicMapCellPosition: ?*GeographicMapCellPosition) ?*AllBinaryLayer {
        _ = &self;
        return Inheritance.upcast(?*AllBinaryLayer, Inheritance.call(DropCellPositionHistory.getInstance().?, "getLayerInterface", .{ geographicMapCellPosition }));
    }
};

