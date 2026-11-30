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
// package org.allbinary.game.layer.geographic.map

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const BasicArrayList = @import("org/allbinary/util/BasicArrayList.zig").BasicArrayList;
const AllBinaryLayer = @import("org/allbinary/layer/AllBinaryLayer.zig").AllBinaryLayer;
const BasicGeographicMap = @import("org/allbinary/media/graphics/geography/map/BasicGeographicMap.zig").BasicGeographicMap;
const CellPositionsUtil = @import("org/allbinary/media/graphics/geography/map/CellPositionsUtil.zig").CellPositionsUtil;
const GeographicMapCellPosition = @import("org/allbinary/media/graphics/geography/map/GeographicMapCellPosition.zig").GeographicMapCellPosition;
const Exception = @import("java/lang/Exception.zig").Exception;

pub const LayerCoveringCellPositionsUtil = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.game.layer.geographic.map.LayerCoveringCellPositionsUtil";
    cellPositionsUtil: ?*CellPositionsUtil = null,
    var instance: ?*LayerCoveringCellPositionsUtil = null;

    // Static fields with runtime initializers: call staticInit once at startup
    pub fn staticInit() void {
        instance = LayerCoveringCellPositionsUtil.create();
    }

    var jclinit_done: bool = false;
    pub fn jclinit() void {
        if (jclinit_done) return;
        jclinit_done = true;
        staticInit();
    }

    fn initFields(this: *Self) void {
        this.cellPositionsUtil = Inheritance.upcast(?*CellPositionsUtil, CellPositionsUtil.getInstance());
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
    

    pub fn getInstance() ?*LayerCoveringCellPositionsUtil {
        Self.jclinit();
        return Inheritance.upcast(?*LayerCoveringCellPositionsUtil, Inheritance.upcast(?*LayerCoveringCellPositionsUtil, LayerCoveringCellPositionsUtil.instance));
    }
    

    // throws Exception
    pub fn getAllXY(self: *Self, geographicMapInterface: ?*BasicGeographicMap, layerInterface: ?*AllBinaryLayer, x: i32, y: i32, reusableList: ?*BasicArrayList) ?*BasicArrayList {
        const topLeftGeographicMapCellPosition: ?*GeographicMapCellPosition = Inheritance.upcast(?*GeographicMapCellPosition, Inheritance.call(geographicMapInterface.?, "getCellPositionAtXY", .{ x, y }));
        return Inheritance.upcast(?*BasicArrayList, Inheritance.call(self, "getAll", .{ geographicMapInterface, topLeftGeographicMapCellPosition, layerInterface, reusableList }));
    }
    

    // throws Exception
    pub fn getAll(self: *Self, geographicMapInterface: ?*BasicGeographicMap, topLeftGeographicMapCellPosition: ?*GeographicMapCellPosition, layerInterface: ?*AllBinaryLayer, reusableList: ?*BasicArrayList) ?*BasicArrayList {
        _ = reusableList.?.clear();
        var columns: i32 = Inheritance.divide(Inheritance.receiver(layerInterface.?, "getWidth").getWidth(), Inheritance.receiverOf(Inheritance.receiver(geographicMapInterface.?, "getAllBinaryTiledLayer").getAllBinaryTiledLayer().?, "getCellWidth").getCellWidth());
        var rows: i32 = Inheritance.divide(Inheritance.receiver(layerInterface.?, "getHeight").getHeight(), Inheritance.receiverOf(Inheritance.receiver(geographicMapInterface.?, "getAllBinaryTiledLayer").getAllBinaryTiledLayer().?, "getCellHeight").getCellHeight());
        if (columns == 0) {
            columns = 1;
        }
        if (rows == 0) {
            rows = 1;
        }
        return Inheritance.upcast(?*BasicArrayList, Inheritance.call(self.cellPositionsUtil.?, "getAll", .{ geographicMapInterface, topLeftGeographicMapCellPosition, columns, rows, reusableList }));
    }
};

