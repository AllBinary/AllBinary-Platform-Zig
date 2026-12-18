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
    pub const java_virtual = true;
    jdynamic: ?Object = null,
    cellPositionsUtil: ?*CellPositionsUtil = null,
    var instance: ?*LayerCoveringCellPositionsUtil = null;

    // Static fields with runtime initializers: call staticInit once at startup
    pub fn staticInit() void {
        instance = LayerCoveringCellPositionsUtil.create();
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
        _ = Inheritance.call(reusableList.?, "clear", .{  });
        var columns: i32 = Inheritance.divide(Inheritance.call(layerInterface.?, "getWidth", .{  }), Inheritance.call(Inheritance.call(geographicMapInterface.?, "getAllBinaryTiledLayer", .{  }).?, "getCellWidth", .{  }));
        var rows: i32 = Inheritance.divide(Inheritance.call(layerInterface.?, "getHeight", .{  }), Inheritance.call(Inheritance.call(geographicMapInterface.?, "getAllBinaryTiledLayer", .{  }).?, "getCellHeight", .{  }));
        if (columns == 0) {
            columns = 1;
        }
        if (rows == 0) {
            rows = 1;
        }
        return Inheritance.upcast(?*BasicArrayList, Inheritance.call(self.cellPositionsUtil.?, "getAll", .{ geographicMapInterface, topLeftGeographicMapCellPosition, columns, rows, reusableList }));
    }
};

